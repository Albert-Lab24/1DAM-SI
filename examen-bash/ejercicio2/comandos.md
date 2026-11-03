root@ubuntu:~$ touch inicializacion1.sh
root@ubuntu:~$ nano inicializacion1.sh
root@ubuntu:~$ chmod +x inicializacion1.sh
root@ubuntu:~$ ls
filesystem  inicializacion1.sh
root@ubuntu:~$ ./inicializacion1.sh
Escenario 1 preparado correctamente.
Directorio de datos: /root/datos_busqueda
root@ubuntu:~$ ls
datos_busqueda  filesystem  inicializacion1.sh
root@ubuntu:~$ cd datos_busqueda
root@ubuntu:~/datos_busqueda$ ls
archivos  bash.txt  linux.txt  scripts.txt  vacio.txt
root@ubuntu:~/datos_busqueda$ echo "Los archivos .txt dentro del directorio datos_busqueda son: bash.txt linux.txt scripts.txt vacio.txt"
Los archivos .txt dentro del directorio datos_busqueda son: bash.txt linux.txt scripts.txt vacio.txt
root@ubuntu:~/datos_busqueda$ cat bash.txt 
Bash permite automatizar tareas.
Los scripts facilitan la administracion de sistemas.
BASH es un interprete de comandos.
root@ubuntu:~/datos_busqueda$ echo "BASH aparece como la primera palabra en la linea 3"
BASH aparece como la primera palabra en la linea 3
root@ubuntu:~/datos_busqueda$ cat linux.txt 
Linux es un sistema operativo.
Permite gestionar usuarios y archivos.
Se utiliza habitualmente en servidores.
root@ubuntu:~/datos_busqueda$ echo "linux.txt tiene 3 lineas"
linux.txt tiene 3 lineas
root@ubuntu:~/datos_busqueda$ cat scripts.txt 
Los scripts permiten automatizar tareas.
Un script Bash puede utilizar variables y bucles.
root@ubuntu:~/datos_busqueda$ echo "Las 2 lineas que tiene son al mismo tiempo las 2 primeras lineas que tiene"
Las 2 lineas que tiene son al mismo tiempo las 2 primeras lineas que tiene

![alt text](image.png)