root@ubuntu:~$ touch inicializacion1.sh
root@ubuntu:~$ nano inicializacion1.sh
root@ubuntu:~$ chmod +x inicializacion1.sh 
root@ubuntu:~$ ./inicializacion1.sh 
Escenario 1 preparado correctamente.
Directorio de datos: /root/datos_busqueda
root@ubuntu:~$ ls
datos_busqueda  filesystem  inicializacion1.sh
root@ubuntu:~$ mkdir academia
root@ubuntu:~$ ls
academia  datos_busqueda  filesystem  inicializacion1.sh
root@ubuntu:~$ cd academia
root@ubuntu:~/academia$ mkdir material
root@ubuntu:~/academia$ mkdir inscripciones
root@ubuntu:~/academia$ mkdir copias
root@ubuntu:~/academia$ mkdir temporal
root@ubuntu:~/academia$ ls
copias  inscripciones  material  temporal
root@ubuntu:~/academia$ cd material
root@ubuntu:~/academia/material$ touch alumnos.txt cursos.txt docentes.txt
root@ubuntu:~/academia/material$ ls
alumnos.txt  cursos.txt  docentes.txt
root@ubuntu:~/academia/material$ nano alumnos.txt
root@ubuntu:~/academia/material$ cat alumnos.txt
Alumno: Carlos Ruiz

Alumno: Laura Martin

Alumno: Pablo Torres
root@ubuntu:~/academia/material$ cp alumnos.txt ~/academia/copias 
root@ubuntu:~/academia/material$ cd ..
root@ubuntu:~/academia$ cd copias
root@ubuntu:~/academia/copias$ ls
alumnos.txt
root@ubuntu:~/academia/material$ mv docentes.txt ~/academia/inscripciones
root@ubuntu:~/academia/material$ cd ..
root@ubuntu:~/academia$ cd inscripciones
root@ubuntu:~/academia/inscripciones$ ls
docentes.txt
root@ubuntu:~/academia/inscripciones$ cd ..
root@ubuntu:~/academia$ cd material
root@ubuntu:~/academia/material$ ls
alumnos.txt  cursos.txt
root@ubuntu:~/academia/material$ ls   
alumnos.txt  cursos.txt
root@ubuntu:~/academia/material$ mv cursos.txt cursos_antiguos.txt
root@ubuntu:~/academia/material$ ls
alumnos.txt  cursos_antiguos.txt
root@ubuntu:~/academia/material$ cd ..
root@ubuntu:~/academia$ tree
Command 'tree' not found, but can be installed with:
apt install tree
root@ubuntu:~/academia$ apt install tree
root@ubuntu:~/academia$ tree
.
|-- copias
|   `-- alumnos.txt
|-- inscripciones
|   `-- docentes.txt
|-- material
|   |-- alumnos.txt
|   `-- cursos_antiguos.txt
`-- temporal

5 directories, 4 files

![image.png](image.png  )