root@ubuntu:~$ touch configurar_servidor.sh
root@ubuntu:~$ chmod u+x configurar_servidor.sh 
root@ubuntu:~$ nano configurar_servidor.sh
#!/bin/bash
sudo groupadd redactores
sudo groupadd revisores
sudo useradd -m -s /bin/bash lucia
sudo useradd -m -s /bin/bash marcos
sudo useradd -m -s /bin/bash nora
sudo useradd -m -s /bin/bash pablo
sudo usermod -g redactores lucia
sudo usermod -g redactores marcos
sudo usermod -g revisores nora
sudo usermod -g revisores pablo
sudo usermod -aG redactores nora
sudo apt install tree
tree