# Projet 1 – Infrastructure de stockage Cloud sécurisée et hautement disponible

## Architecture
| Machine | Nom | IP privée | Rôle |
|---|---|---|---|
| VM1 | storage-primary | 172.31.40.54 | NFS + LVM + EBS |
| VM2 | storage-secondary | 172.31.39.186 | rsync + NFS de secours + EBS |
| VM3 | storage-client | 172.31.42.216 | Client NFS |

## Technologies
AWS EC2, EBS, LVM, NFS, rsync, Cron, Security Groups

## Structure du dépôt
- `sync-storage.sh` : synchronisation VM1 → VM2
- `exports-vm1` / `exports-vm2` : configuration NFS
- `fstab-vm1` / `fstab-vm2` : montages persistants

## Sécurité
NFS limité au réseau privé, root_squash activé, aucune clé privée dans le dépôt.
