## guess what this script does? It bulk creates Organizational Units (OUs) in Active Directory using a CSV file
Import-Module ActiveDirectory
$ous = Import-Csv -Path "C:\Path\To\Your\CSV\File.csv"
foreach ($ou in $ous) {
    New-ADOrganizationalUnit `
        -Name $ou.Name `
        -Path $ou.ParentOU
}