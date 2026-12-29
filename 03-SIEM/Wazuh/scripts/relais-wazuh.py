import asyncio
import ipaddress

LISTEN = "192.168.241.1"
TARGET = "127.0.0.1"
PORT_MAP = {1514: 11514, 1515: 11515}
ALLOWED = ipaddress.ip_network("192.168.241.0/24")


async def close_writer(writer: asyncio.StreamWriter) -> None:
    if not writer.is_closing():
        writer.close()
    try:
        await writer.wait_closed()
    except OSError:
        pass


async def pipe(reader: asyncio.StreamReader, writer: asyncio.StreamWriter) -> None:
    try:
        while data := await reader.read(65536):
            writer.write(data)
            await writer.drain()
    except OSError:
        pass


def handler(port: int):
    target_port = PORT_MAP[port]

    async def handle(
        reader: asyncio.StreamReader, writer: asyncio.StreamWriter
    ) -> None:
        src = writer.get_extra_info("peername")[0]
        if ipaddress.ip_address(src) not in ALLOWED:
            await close_writer(writer)
            return
        try:
            upstream_reader, upstream_writer = await asyncio.open_connection(
                TARGET, target_port
            )
        except OSError as exc:
            print("Wazuh injoignable:", exc)
            await close_writer(writer)
            return

        print(src, "->", port)
        tasks = {
            asyncio.create_task(pipe(reader, upstream_writer)),
            asyncio.create_task(pipe(upstream_reader, writer)),
        }
        try:
            _, pending = await asyncio.wait(tasks, return_when=asyncio.FIRST_COMPLETED)
            for task in pending:
                task.cancel()
            await asyncio.gather(*pending, return_exceptions=True)
        finally:
            await asyncio.gather(
                close_writer(writer),
                close_writer(upstream_writer),
            )

    return handle


async def main() -> None:
    servers = [
        await asyncio.start_server(handler(port), LISTEN, port)
        for port in PORT_MAP
    ]
    print("Relais actif sur", LISTEN, tuple(PORT_MAP))
    await asyncio.gather(*(server.serve_forever() for server in servers))


if __name__ == "__main__":
    asyncio.run(main())
