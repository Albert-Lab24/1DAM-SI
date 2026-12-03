root@ubuntu:~$ touch preparar_entorno.sh
root@ubuntu:~$ chmod u+x preparar_entorno.sh
root@ubuntu:~$ nano preparar_entorno.sh
#!/bin/bash
mkdir mantenimiento
cd mantenimiento
mkdir pendientes
mkdir resueltas
mkdir copias
mkdir temporal
cd pendientes
touch equipo01.txt
touch equipo02.txt
touch equipo03.txt
echo "Revision del equipo 01" > equipo01.txt
echo "ERROR de conexion" >> equipo01.txt
echo "Pendiente de reparacion" >> equipo01.txt
echo "Revision del equipo 02" > equipo02.txt
echo "ERROR de almacenamiento" >> equipo02.txt
echo "Incidencia solucionada" >> equipo02.txt
echo "Revision del equipo 03" > equipo03.txt
echo "Funcionamiento correcto" >> equipo03.txt
cp equipo01.txt copias/
mv equipo02.txt resueltas/
mv equipo03.txt equipo03_revisado.txt
cd ..
cd temporal
touch registro.txt
cd ..
rm -r temporal
cd pendientes
ls -la
cd ..
cd resueltas
cat equipo02.txt
cd ..
cd ..
apt install tree
cd mantenimiento
tree