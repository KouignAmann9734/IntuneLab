## Script to bulk create users in Active Directory using a CSV file
Import-Module ActiveDirectory
$users = Import-Csv -Path "C:\Path\To\Your\CSV\File.csv"
foreach ($user in $users) {
    New-ADUser `
        -Name $user.Name `
        -GivenName $user.GivenName `
        -Surname $user.Surname `
        -SamAccountName $user.SamAccountName `
        -UserPrincipalName $user.UserPrincipalName `
        -Path $user.OU `
        -AccountPassword (ConvertTo-SecureString $user.Password -AsPlainText -Force) `
        -Enabled $true
}