## guess what this script does? It bulk creates Organizational Units (OUs) in Active Directory using a CSV file
Import-Csv .\OUs.csv -Delimiter ';' | ForEach-Object {
    New-ADOrganizationalUnit `
        -Name $_.Name `
        -Path $_.Path `
        -ProtectedFromAccidentalDeletion $true
}