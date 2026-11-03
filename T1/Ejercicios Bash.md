# Ejercicios Bash

Bloque 1.

Ej 1.

# 1. Mostrar el contenido del directorio actual
ls

# 2. Mostrar también los archivos ocultos
ls -a

# 3. Listado detallado
ls -l

# 4. Consultar el manual
man ls

# 5. Limpiar la pantalla
clear

# 6. Mostrar el historial de comandos
history

Ej 2.

mkdir -p ~/practica_bash/{documentos,scripts,copias,temporal}
mkdir -p ~/practica_bash/documentos/{texto,informes}
cd ~/practica_bash
tree

Ej 3.

# 1. Acceder a documentos
cd documentos

# 2. Entrar en texto
cd texto

# 3. Volver a practica_bash
cd ../..

# 4. Acceder directamente a informes mediante ruta relativa
cd documentos/informes

# 5. Volver al directorio personal
cd ~

# 6. Volver a practica_bash usando una ruta absoluta
cd ~/practica_bash

# Mostrar el contenido
ls

Ej 4.

# 1. Manual de mkdir
man mkdir

# 2. Manual de cp
man cp

# 3. Manual de mv
man mv

# 4. Historial
history

Bloque 2.

Ej 5.

cd ~/practica_bash

# Crear archivos en documentos/texto
touch documentos/texto/apuntes.txt
touch documentos/texto/tareas.txt
touch documentos/texto/resumen.txt

# Crear archivos en documentos/informes
touch documentos/informes/informe1.txt
touch documentos/informes/informe2.txt

# Comprobar los archivos
ls documentos/texto
ls documentos/informes

Ej 6.

cd ~/practica_bash

# Añadir la primera línea
echo "Mi primera práctica de Bash" > documentos/texto/apuntes.txt

# Añadir el nombre
echo "Tu nombre" >> documentos/texto/apuntes.txt

# Añadir la fecha
date +%d/%m/%Y >> documentos/texto/apuntes.txt

# Consultar todo el contenido
cat documentos/texto/apuntes.txt

# Añadir una cuarta línea sin borrar las anteriores
echo "Práctica de comandos de Linux" >> documentos/texto/apuntes.txt

# Comprobar el resultado
cat documentos/texto/apuntes.txt

Ej 7.

Ej 8.

cd ~/practica_bash

# 1. Crear el directorio
mkdir temporal/pruebas

# 2. Crear dos archivos
touch temporal/pruebas/archivo1.txt
touch temporal/pruebas/archivo2.txt

# 3. Intentar eliminar el directorio
rmdir temporal/pruebas

Ej 9.

cd ~/practica_bash

# 1. Crear lectura.txt
touch documentos/lectura.txt

# 2. Mover resumen.txt a informes
mv documentos/texto/resumen.txt documentos/informes/

# 3. Cambiar el nombre de lectura.txt
mv documentos/lectura.txt documentos/lectura_final.txt

# 4. Copiar apuntes.txt a copias
cp documentos/texto/apuntes.txt copias/

# 5. Comprobar el original y la copia
ls documentos/texto
ls copias

# 6. Mostrar el árbol actualizado
tree

Ej 10.

cd ~/practica_bash

# 1. Crear tres archivos
touch temporal/uno.txt temporal/dos.txt temporal/tres.txt

# 2. Eliminar únicamente dos.txt
rm temporal/dos.txt

# 3. Comprobar los archivos restantes
ls temporal

# 4. Intentar eliminar el directorio
rmdir temporal

Ej 11.

cd ~/practica_bash

# 1. Crear original.txt
touch documentos/texto/original.txt

# 2. Escribir contenido
echo "Contenido original del archivo" > documentos/texto/original.txt

# 3. Copiarlo a copias
cp documentos/texto/original.txt copias/

# 4. Mover la copia a informes
mv copias/original.txt documentos/informes/

# 5. Comprobar las ubicaciones
ls documentos/texto
ls documentos/informes
ls copias

# 6. Modificar la versión que está en informes
echo "Contenido modificado" >> documentos/informes/original.txt

# Comparar ambas versiones
cat documentos/texto/original.txt
cat documentos/informes/original.txt

Bloque 3.

Ej 12.

cd ~/practica_bash

# 1. Crear prueba.sh
touch scripts/prueba.sh

# 2. Mostrar sus permisos
ls -l scripts/prueba.sh

# 3. Consultar el manual de chmod
man chmod

Ej 13.

cd ~/practica_bash

# 1. Conceder ejecución al propietario
chmod u+x scripts/prueba.sh
ls -l scripts/prueba.sh

# 2. Retirar escritura al grupo
chmod g-w scripts/prueba.sh
ls -l scripts/prueba.sh

# 3. Conceder lectura a los demás
chmod o+r scripts/prueba.sh
ls -l scripts/prueba.sh

# 5. Establecer exactamente los permisos solicitados
chmod 754 scripts/prueba.sh

# Comprobar el resultado final
ls -l scripts/prueba.sh

Ej 14.

Bloque 4.
