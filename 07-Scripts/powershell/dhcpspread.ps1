## Configure DHCP spreads with the following ranges:
'''
172.16.0.0/25	172.16.0.1	172.16.0.126	172.16.0.127
172.16.0.128/27	172.16.0.129	172.16.0.158	172.16.0.159
172.16.0.160/27	172.16.0.161	172.16.0.190	172.16.0.191
172.16.0.192/27	172.16.0.193	172.16.0.222	172.16.0.223
172.16.0.224/27	172.16.0.225	172.16.0.254	172.16.0.255
172.16.1.0/27	172.16.1.1	172.16.1.30	172.16.1.31
172.16.1.32/28	172.16.1.33	172.16.1.46	172.16.1.47
172.16.1.48/28	172.16.1.49	172.16.1.62	172.16.1.63
172.16.1.64/28	172.16.1.65	172.16.1.78	172.16.1.79
172.16.1.80/28	172.16.1.81	172.16.1.94	172.16.1.95
172.16.1.96/29	172.16.1.97	172.16.1.102	172.16.1.103
172.16.1.104/29	172.16.1.105	172.16.1.110	172.16.1.111
172.16.1.112/30	172.16.1.113	172.16.1.114	172.16.1.115
172.16.1.116	172.16.1.117	172.16.1.118	172.16.1.119
172.16.1.120	172.16.1.121	172.16.1.122	172.16.1.123

'''
##

New-DhcpServerv4Scope -Name "Scope1" -StartRange 172.16.0.1 -EndRange 172.16.0.126 -SubnetMask 255.255.255.128
New-DhcpServerv4Scope -Name "Scope2" -StartRange 172.16.0.129 -EndRange 172.16.0.158 -SubnetMask 255.255.255.224
New-DhcpServerv4Scope -Name "Scope3" -StartRange 172.16.0.161 -EndRange 172.16.0.190 -SubnetMask 255.255.255.224
New-DhcpServerv4Scope -Name "Scope4" -StartRange 172.16.0.193 -EndRange 172.16.0.222 -SubnetMask 255.255.255.224
New-DhcpServerv4Scope -Name "Scope5" -StartRange 172.16.0.225 -EndRange 172.16.0.254 -SubnetMask 255.255.255.224
New-DhcpServerv4Scope -Name "Scope6" -StartRange 172.16.1.1 -EndRange 172.16.1.30 -SubnetMask 255.255.255.224
New-DhcpServerv4Scope -Name "Scope7" -StartRange 172.16.1.33 -EndRange 172.16.1.46 -SubnetMask 255.255.255.240
New-DhcpServerv4Scope -Name "Scope8" -StartRange 172.16.1.49 -EndRange 172.16.1.62 -SubnetMask 255.255.255.240
New-DhcpServerv4Scope -Name "Scope9" -StartRange 172.16.1.65 -EndRange 172.16.1.78 -SubnetMask 255.255.255.240
New-DhcpServerv4Scope -Name "Scope10" -StartRange 172.16.1.81 -EndRange 172.16.1.94 -SubnetMask 255.255.255.240
New-DhcpServerv4Scope -Name "Scope11" -StartRange 172.16.1.97 -EndRange 172.16.1.102 -SubnetMask 255.255.255.248
New-DhcpServerv4Scope -Name "Scope12" -StartRange 172.16.1.105 -EndRange 172.16.1.110 -SubnetMask 255.255.255.248
New-DhcpServerv4Scope -Name "Scope13" -StartRange 172.16.1.113 -EndRange 172.16.1.114 -SubnetMask 255.255.255.252
New-DhcpServerv4Scope -Name "Scope14" -StartRange 172.16.1.116 -EndRange 172.16.1.119 -SubnetMask 255.255.255.252
New-DhcpServerv4Scope -Name "Scope15" -StartRange 172.16.1.120 -EndRange 172.16.1.123 -SubnetMask 255.255.255.252