<#
.SYNOPSIS
    Peuple l'annuaire Active Directory du SOC lab (domaine soclab.lan).

.DESCRIPTION
    Crée la structure d'OU, les groupes, des utilisateurs de test, un compte
    administrateur et un compte de service avec SPN (cible de scénarios
    Kerberoasting en Phase 4).

    Le script est relançable : les objets déjà présents sont ignorés, et un
    compte resté désactivé (mot de passe refusé) reçoit un nouveau mot de passe.
    Il fonctionne quelle que soit la langue de Windows (le groupe Domain Admins
    est retrouvé par son SID, pas par son nom).

    A exécuter sur DC-01 dans une console PowerShell en administrateur.
    Les mots de passe sont demandés à l'exécution : ils ne sont jamais écrits
    dans le script ni dans le repo.
#>

Import-Module ActiveDirectory

$domainDN  = (Get-ADDomain).DistinguishedName   # ex. DC=soclab,DC=lan
$domainDNS = (Get-ADDomain).DNSRoot             # ex. soclab.lan
$rootOU    = "OU=SOCLAB,$domainDN"

# --- Politique de mots de passe du domaine ----------------------------------
$policy = Get-ADDefaultDomainPasswordPolicy
Write-Host ("Politique du domaine : longueur minimale = {0}, complexité = {1}" -f `
    $policy.MinPasswordLength, $policy.ComplexityEnabled) -ForegroundColor Cyan
Write-Host "Choisis des mots de passe d'au moins 8 caractères avec majuscule, minuscule, chiffre et symbole.`n"

# --- Mots de passe (saisis à l'exécution) ----------------------------------
$userPwd = Read-Host "Mot de passe des utilisateurs de test" -AsSecureString
$admPwd  = Read-Host "Mot de passe du compte admin adm.sow" -AsSecureString
$svcPwd  = Read-Host "Mot de passe du compte de service svc-sql" -AsSecureString

# --- Fonctions --------------------------------------------------------------
function New-LabOU {
    param([string]$Name, [string]$Path)
    $exists = Get-ADOrganizationalUnit -Filter "Name -eq '$Name'" -SearchBase $Path `
        -SearchScope OneLevel -ErrorAction SilentlyContinue
    if (-not $exists) {
        New-ADOrganizationalUnit -Name $Name -Path $Path -ProtectedFromAccidentalDeletion $true
        Write-Host "[+] OU créée : $Name" -ForegroundColor Green
    } else {
        Write-Host "[=] OU existante : $Name"
    }
}

function Set-LabPassword {
    param([string]$Sam, [securestring]$Pwd)
    try {
        Set-ADAccountPassword -Identity $Sam -Reset -NewPassword $Pwd -ErrorAction Stop
        Enable-ADAccount -Identity $Sam -ErrorAction Stop
        Write-Host "[+] Mot de passe défini et compte activé : $Sam" -ForegroundColor Green
        return $true
    } catch {
        Write-Host "[!] Mot de passe refusé pour $Sam (politique du domaine) : compte laissé désactivé" -ForegroundColor Red
        return $false
    }
}

function New-LabUser {
    param(
        [string]$Sam, [string]$Name, [string]$Path, [securestring]$Pwd,
        [string]$Given, [string]$Sur, [string]$Dept, [string]$Title,
        [string]$Description, [string[]]$Spn, [switch]$NeverExpires
    )
    $existing = Get-ADUser -Filter "SamAccountName -eq '$Sam'" -Properties Enabled -ErrorAction SilentlyContinue
    if (-not $existing) {
        $p = @{
            Name = $Name; SamAccountName = $Sam
            UserPrincipalName = "$Sam@$domainDNS"; Path = $Path; Enabled = $false
        }
        if ($Given)       { $p.GivenName = $Given }
        if ($Sur)         { $p.Surname = $Sur }
        if ($Dept)        { $p.Department = $Dept }
        if ($Title)       { $p.Title = $Title }
        if ($Description) { $p.Description = $Description }
        if ($Spn)         { $p.OtherAttributes = @{ servicePrincipalName = $Spn } }
        if ($NeverExpires){ $p.PasswordNeverExpires = $true }
        try {
            New-ADUser @p -ErrorAction Stop
            Write-Host "[+] Compte créé : $Sam" -ForegroundColor Green
        } catch {
            Write-Host "[!] Création de $Sam impossible : $($_.Exception.Message)" -ForegroundColor Red
            return $false
        }
    } elseif ($existing.Enabled) {
        Write-Host "[=] Compte existant et actif : $Sam"
        return $true
    } else {
        Write-Host "[~] Compte existant mais désactivé : $Sam (nouvelle tentative de mot de passe)"
    }
    return (Set-LabPassword -Sam $Sam -Pwd $Pwd)
}

# --- Unités d'organisation --------------------------------------------------
New-LabOU -Name "SOCLAB" -Path $domainDN
foreach ($ou in "Users", "Workstations", "Servers", "Admins", "ServiceAccounts", "Groups") {
    New-LabOU -Name $ou -Path $rootOU
}

# --- Groupes ----------------------------------------------------------------
foreach ($g in "GG-IT", "GG-RH", "GG-Finance") {
    if (-not (Get-ADGroup -Filter "Name -eq '$g'" -ErrorAction SilentlyContinue)) {
        New-ADGroup -Name $g -GroupScope Global -GroupCategory Security -Path "OU=Groups,$rootOU"
        Write-Host "[+] Groupe créé : $g" -ForegroundColor Green
    } else {
        Write-Host "[=] Groupe existant : $g"
    }
}

# --- Utilisateurs de test ---------------------------------------------------
$users = @(
    @{ Given = "Awa";       Sur = "Diop";   Dept = "IT";      Title = "Technicienne support" },
    @{ Given = "Moussa";    Sur = "Ndiaye"; Dept = "IT";      Title = "Administrateur systèmes" },
    @{ Given = "Fatou";     Sur = "Sow";    Dept = "RH";      Title = "Responsable RH" },
    @{ Given = "Cheikh";    Sur = "Fall";   Dept = "RH";      Title = "Assistant RH" },
    @{ Given = "Aminata";   Sur = "Ba";     Dept = "Finance"; Title = "Comptable" },
    @{ Given = "Ibrahima";  Sur = "Sarr";   Dept = "Finance"; Title = "Directeur financier" },
    @{ Given = "Khady";     Sur = "Diallo"; Dept = "IT";      Title = "Analyste réseau" },
    @{ Given = "Ousmane";   Sur = "Gueye";  Dept = "Finance"; Title = "Contrôleur de gestion" },
    @{ Given = "Mariama";   Sur = "Faye";   Dept = "RH";      Title = "Chargée de recrutement" },
    @{ Given = "Abdoulaye"; Sur = "Thiam";  Dept = "IT";      Title = "Développeur" }
)

foreach ($u in $users) {
    $sam = ("{0}.{1}" -f $u.Given.Substring(0, 1), $u.Sur).ToLower()
    $ok = New-LabUser -Sam $sam -Name "$($u.Given) $($u.Sur)" -Path "OU=Users,$rootOU" -Pwd $userPwd `
        -Given $u.Given -Sur $u.Sur -Dept $u.Dept -Title $u.Title
    if ($ok) {
        Add-ADGroupMember -Identity "GG-$($u.Dept)" -Members $sam -ErrorAction SilentlyContinue
    }
}

# --- Compte administrateur (membre de Domain Admins, retrouvé par son SID) ---
$ok = New-LabUser -Sam "adm.sow" -Name "Admin Sow" -Path "OU=Admins,$rootOU" -Pwd $admPwd `
    -Description "Compte administrateur IT (lab)"
if ($ok) {
    $daGroup = Get-ADGroup -Identity ((Get-ADDomain).DomainSID.Value + "-512")
    Add-ADGroupMember -Identity $daGroup -Members "adm.sow" -ErrorAction SilentlyContinue
    Write-Host "[+] adm.sow est membre de : $($daGroup.Name)" -ForegroundColor Green
}

# --- Compte de service avec SPN (cible Kerberoasting) -----------------------
New-LabUser -Sam "svc-sql" -Name "svc-sql" -Path "OU=ServiceAccounts,$rootOU" -Pwd $svcPwd `
    -Description "Compte de service SQL (lab - cible Kerberoasting)" `
    -Spn "MSSQLSvc/sql01.${domainDNS}:1433" -NeverExpires | Out-Null

# --- Vérifications ----------------------------------------------------------
Write-Host "`n=== Utilisateurs (Enabled doit être True) ===" -ForegroundColor Cyan
Get-ADUser -Filter * -SearchBase $rootOU -Properties Department, Title, Enabled |
    Select-Object SamAccountName, Department, Title, Enabled | Format-Table -AutoSize

Write-Host "=== Membres de Domain Admins ===" -ForegroundColor Cyan
Get-ADGroupMember -Identity ((Get-ADDomain).DomainSID.Value + "-512") |
    Select-Object SamAccountName | Format-Table -AutoSize

Write-Host "=== Comptes avec SPN ===" -ForegroundColor Cyan
Get-ADUser -Filter 'ServicePrincipalName -like "*"' -Properties ServicePrincipalName |
    Select-Object SamAccountName, ServicePrincipalName | Format-Table -AutoSize
