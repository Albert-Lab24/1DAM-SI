root@ubuntu:~$ sudo groupadd desarrollo
root@ubuntu:~$ sudo groupadd diseno
root@ubuntu:~$ sudo groupadd administracion
root@ubuntu:~$ sudo useradd -m -g desarrollo ana
root@ubuntu:~$ sudo useradd -m -g desarrollo carlos
root@ubuntu:~$ sudo useradd -m -g diseno lucia
root@ubuntu:~$ sudo useradd -m -g diseno pablo
root@ubuntu:~$ sudo useradd -m -g administracion marta
root@ubuntu:~$ mkdir -p /techsolutions/desarrollo /techsolutions/diseno /techsolutions/administracion /techsolutions/compartido
root@ubuntu:~$ echo "Los empleados de Tech Solutions deben respetar las normas de seguridad." > /techsolutions/normas.txt
root@ubuntu:~$ echo "Informe del departamento de desarrollo." > /techsolutions/desarrollo/informe.txt
root@ubuntu:~$ echo "Informe del departamento de diseno." > /techsolutions/diseno/informe.txt
root@ubuntu:~$ echo "Informe del departamento de administracion." > /techsolutions/administracion/informe.txt
root@ubuntu:~$ echo "Todos los empleados deben respetar las normas de seguridad. Informe compartido." > /techsolutions/compartido/informe.txt
root@ubuntu:~$ ls -R /techsolutions
/techsolutions:
administracion  compartido  desarrollo  diseno  normas.txt

/techsolutions/administracion:
informe.txt

/techsolutions/compartido:
informe.txt

/techsolutions/desarrollo:
informe.txt

/techsolutions/diseno:
informe.txt
