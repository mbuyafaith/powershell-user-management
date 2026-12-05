Import-Module ActiveDirectory

$CSVPath = ".\new-users.csv"

if (-not (Test-Path $CSVPath)) {
    Write-Host "CSV file not found: $CSVPath" -ForegroundColor Red
    exit
}

$Users = Import-Csv -Path $CSVPath

foreach ($User in $Users) {
    $FirstName = $User.FirstName
    $LastName = $User.LastName
    $Username = $User.Username
    $Department = $User.Department
    $FullName = "$FirstName $LastName"
    
    if (Get-ADUser -Filter { SamAccountName -eq $Username }) {
        Write-Host "User $Username already exists. Skipping..." -ForegroundColor Yellow
        continue
    }

    $SecurePassword = ConvertTo-SecureString $User.Password -AsPlainText -Force

  
    New-ADUser `
        -Name $FullName `
        -GivenName $FirstName `
        -Surname $LastName `
        -SamAccountName $Username `
        -UserPrincipalName "$Username@company.local" `
        -Department $Department `
        -AccountPassword $SecurePassword `
        -Enabled $true `
        -ChangePasswordAtLogon $true `
        -Path "OU=Users,DC=company,DC=local"

    Write-Host "Created user: $FullName ($Username) - $Department" -ForegroundColor Green
}

Write-Host "Done! All users created." -ForegroundColor Green
