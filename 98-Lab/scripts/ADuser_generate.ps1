## This script will generate AD users based on a csv file. The csv file should have the following columns: FirstName, LastName, Username, Password, OU

import-Module ActiveDirectory
ADUsers = Import-Csv -Path Read-Host "Enter the path to the CSV file: "
foreach ($user in $ADUsers) {
    $firstName = $user.FirstName
    $lastName = $user.LastName
    $username = $user.Username
    $password = ConvertTo-SecureString -String $user.Password -AsPlainText -Force
    $ou = $user.OU

    New-ADUser -Name "$firstName $lastName" `
                -GivenName $firstName `
                -Surname $lastName `
                -Password $password `
                -SamAccountName $username `
                -UserPrincipalName "$username@yourdomain.com" `
                -Enabled $true `
                -PasswordNeverExpires $false `
                -ChangePasswordAtLogon $true `
                -Path $ou

    Write-Host "Created user: $firstName $lastName with username: $username in OU: $ou"
}