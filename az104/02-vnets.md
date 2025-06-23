# Vnets

complex large scale deployments = azure firewall

restricting access to singular resources = network security group

landing zones = centralized firewall

Priority in network security groups is set from 100 to 4096, with 100 being the highest priority and 4096 being the lowest priority.

lower the number = higher the priority

## DNS

```sh
dig @<dns-server-ip> <domain-name>
```

```sh
nslookup

server <dns-server-ip> # example: jeffwayne.me
```

## Private DNS Zones

[notes](https://notes.kodekloud.com/docs/Updated-AZ-104-Microsoft-Azure-Administrator/Administer-Virtual-Networking/Private-DNS-Zones)

vm01 will know where vm06 which exists in a different vnet. However, it cannot communicate with it unless the vnet peering is configured.


Vnet link is what allows VMs to communicate with eachother that are in different VNets.

## Things to remember

virtual networks is a regional service. Not a global service.

vnets have built-in threat intelligence.

