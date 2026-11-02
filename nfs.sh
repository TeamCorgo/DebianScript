sudo mkdir /mnt/Downloads
sudo mkdir /mnt/Stream

sudo apt install nfs-common


sudo nano /etc/fstab

10.0.0.XX:/mnt/user/X /mnt/Downloads nfs nofail,_netdev,x-systemd.automount,x-systemd.requires=network-online.target,>
10.0.0.XX:/mnt/user/Y /mnt/Stream    nfs nofail,_netdev,x-systemd.automount,x-systemd.requires=network-online.target,>

sudo systemctl daemon-reload
sudo mount -a