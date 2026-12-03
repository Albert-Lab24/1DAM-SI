# Explicación detallada para el examen: Usuarios, grupos y permisos en Linux

---

## 0. Lo básico que tienes que tener clarísimo antes de empezar

### ¿Qué significa cada comando?

* **`groupadd nombre_grupo`**: crea un grupo nuevo en el sistema.
* **`useradd [opciones] usuario`**: crea un usuario nuevo.
  * `-m`: crea su carpeta personal (por defecto en `/home/usuario`). Si no pones `-m`, el usuario existe, pero no tiene carpeta personal creada.
  * `-g grupo`: asigna su **grupo principal**. Un usuario solo tiene **un** grupo principal.
  * `-s /bin/ruta_shell`: define qué intérprete de comandos (shell) usará al iniciar sesión (por ejemplo `/bin/bash` o `/bin/sh`).
* **`usermod [opciones] usuario`**: modifica un usuario que **ya existe**.
  * `-s /bin/ruta_shell`: cambia su shell.
  * `-G grupo`: **sobrescribe** sus grupos secundarios (¡cuidado! Si ya tenía otros grupos secundarios y no pones `-a`, se los borra).
  * `-aG grupo` (*append* + *Group*): **añade** un grupo secundario manteniendo los que ya tenía.
* **`chown propietario:grupo ruta`**: cambia quién es el dueño (`propietario`) y qué `grupo` tiene asignado un archivo o carpeta.
* **`chmod modo ruta`**: cambia los permisos de lectura, escritura y ejecución/acceso.
* **`su usuario`** y **`exit`**: `su` te cambia a la sesión de ese usuario para probar si puede o no hacer algo; `exit` te devuelve a la sesión anterior (en Killercoda, a `root`).
* **Comandos de consulta y archivos**:
  * `id usuario`: muestra el UID, el GID (grupo principal) y todos los grupos a los que pertenece el usuario.
  * `getent passwd usuario`: consulta la información del usuario (incluida su carpeta personal y su shell).
  * `ls -ld carpeta`: muestra los permisos y dueños **de la carpeta en sí** (sin `-d`, `ls -l` te enseñaría lo que hay *dentro* de la carpeta).
  * `ls -l archivo_o_carpeta`: muestra detalles y permisos de los elementos listados.
  * `mkdir -p ruta`: crea la carpeta y todas las carpetas padre necesarias si no existen.
  * `echo "texto" > archivo`: escribe texto **machacando** lo que hubiera antes; con `>>` **añade** una línea al final.
  * `cat archivo`: muestra el contenido del archivo.
  * `rm -f archivo`: borra el archivo sin pedir confirmación.

### ¿Cómo funcionan los permisos (`rwx` y números)?

Cada permiso tiene un valor numérico:

* **`r` (read / lectura) = `4`**: en un archivo permite leer su contenido; en una carpeta permite listar qué nombres hay dentro (`ls`).
* **`w` (write / escritura) = `2`**: en un archivo permite modificar su contenido; en una carpeta permite **crear, borrar o renombrar** archivos dentro de ella.
* **`x` (execute / ejecución o acceso) = `1`**: en un archivo permite ejecutarlo como programa; en una carpeta permite **entrar/atravesarla** (`cd` o acceder a rutas dentro de ella).

Los permisos se escriben en **tres cifras** (`Propietario` | `Grupo` | `Otros`):

* **`7`** = `4 + 2 + 1` (`rwx`)
* **`6`** = `4 + 2` (`rw-`)
* **`5`** = `4 + 1` (`r-x`)
* **`4`** = `4` (`r--`)
* **`0`** = `0` (`---`)

> **Regla de oro para el examen:** Si un usuario no tiene permiso `x` en una carpeta, **no puede entrar en ella ni acceder a los archivos que hay dentro**, aunque el archivo en sí tenga permisos permisivos. Y **borrar o renombrar** un archivo depende del permiso `w` **de la carpeta que lo contiene**, no solo del archivo.

---

## Ejercicio 1. Equipo de desarrollo

El enunciado pide crear dos áreas (`backend` y `frontend`), dar de alta a cuatro personas con su carpeta en `/home`, ajustar un par de detalles y comprobarlo.

### Paso 1: Crear grupos y usuarios

```bash
groupadd backend
groupadd frontend

useradd -m -g backend -s /bin/bash alberto
useradd -m -g backend -s /bin/bash laura
useradd -m -g frontend -s /bin/bash sergio
useradd -m -g frontend -s /bin/bash nuria
Primero creamos los grupos backend y frontend porque luego los vamos a asignar al crear los usuarios.

En cada useradd, ponemos -m para asegurar que se cree /home/nombre, -g para su grupo principal de la tabla y -s /bin/bash para su shell inicial.

Paso 2: Modificar shell y grupos
Bash
usermod -s /bin/sh sergio
usermod -aG frontend laura
Punto 3 del enunciado: cambia la shell de sergio a /bin/sh usando usermod -s.

Punto 4 del enunciado: añade a laura al grupo secundario frontend sin quitarla de backend. Aquí es clave usar -aG (añadir a grupo secundario) y no -g (que cambiaría su grupo principal) ni -G sin -a.

Paso 3: Comprobar la configuración
Bash
id alberto
id laura
id sergio
id nuria

ls -ld /home/alberto /home/laura /home/sergio /home/nuria
getent passwd alberto laura sergio nuria
id comprueba que existen y qué grupos tiene cada uno (laura tendrá backend como principal y frontend entre sus grupos).

ls -ld /home/... verifica que existen sus directorios personales.

getent passwd ... muestra al final de cada línea la shell asignada (sergio debe terminar en /bin/sh y los demás en /bin/bash).

Ejercicio 2. Proyecto Atlas
Aquí hay usuarios, un grupo de proyecto, una estructura en /srv/atlas y reglas muy concretas de quién puede leer, escribir o entrar en cada sitio.

A. Preparar usuarios y estructura
Bash
groupadd proyecto_atlas

useradd -m -s /bin/bash david
useradd -m -s /bin/bash elena
useradd -m -s /bin/bash marcos

usermod -aG proyecto_atlas david
usermod -aG proyecto_atlas elena

mkdir -p /srv/atlas/codigo /srv/atlas/documentacion

echo "Código principal de Atlas" > /srv/atlas/codigo/main.txt
echo "Manual de Atlas" > /srv/atlas/documentacion/manual.txt
echo "Configuración privada" > /srv/atlas/configuracion.txt
Se crea el grupo proyecto_atlas y los tres usuarios con -m y -s /bin/bash.

Solo david y elena entran en proyecto_atlas (usermod -aG); marcos se queda fuera.

mkdir -p crea /srv/atlas y las subcarpetas codigo y documentacion de una vez.

Con echo "..." > archivo se crea cada archivo con una línea de texto dentro.

B. Asignar propietarios y permisos
Bash
chown root:root /srv/atlas
chmod 755 /srv/atlas

chown david:proyecto_atlas /srv/atlas/codigo
chown david:proyecto_atlas /srv/atlas/codigo/main.txt
chown elena:proyecto_atlas /srv/atlas/documentacion
chown elena:proyecto_atlas /srv/atlas/documentacion/manual.txt
chown root:root /srv/atlas/configuracion.txt

chmod 770 /srv/atlas/codigo
chmod 750 /srv/atlas/documentacion
chmod 660 /srv/atlas/codigo/main.txt
chmod 640 /srv/atlas/documentacion/manual.txt
chmod 600 /srv/atlas/configuracion.txt
Veamos el porqué de cada número:

/srv/atlas (root:root, 755 = rwxr-xr-x): es la carpeta padre común. Si no tuviera x para otros (5 = r-x), nadie que no sea root podría cruzar por /srv/atlas para llegar a codigo/, documentacion/ o configuracion.txt.

codigo/ (david:proyecto_atlas, 770 = rwxrwx---): propietario (david) y grupo (proyecto_atlas) tienen rwx (7); el resto (0) no tiene nada.

main.txt (david:proyecto_atlas, 660 = rw-rw----): propietario y grupo pueden leer y escribir (6 = rw-), sin necesidad de ejecución (x); el resto (0), nada.

documentacion/ (elena:proyecto_atlas, 750 = rwxr-x---): elena tiene 7 (rwx); el grupo proyecto_atlas tiene 5 (r-x, puede listar y entrar, pero no tiene w para crear/borrar/renombrar); otros (0), nada.

manual.txt (elena:proyecto_atlas, 640 = rw-r-----): elena lee y modifica (6); el grupo solo lee (4 = r--); otros (0), nada.

configuracion.txt (root:root, 600 = rw-------): solo root lee y modifica (6); grupo y otros tienen 0.

C. Comprobaciones y por qué salen así
david añade línea a main.txt (>>): permitido. Es el propietario de main.txt (rw-) y tiene acceso a codigo/ (rwx).

elena añade línea a main.txt (>>): permitido, porque elena pertenece al grupo secundario proyecto_atlas y el archivo tiene 660.

marcos lee main.txt (cat): denegado, porque marcos no es david ni pertenece a proyecto_atlas, y la parte de "otros" en main.txt es 0 (---).

david lee manual.txt (cat): permitido, porque david está en proyecto_atlas, la carpeta documentacion/ tiene x (750) y manual.txt tiene r-- (640) para el grupo.

david añade línea a manual.txt (>>): denegado, porque en manual.txt el grupo solo tiene r-- (4), sin permiso de escritura (w).

elena lee configuracion.txt (cat): denegado, porque configuracion.txt es root:root con 600 (rw-------).

Ejercicio 3. Reorganización en NovaTech
Este ejercicio tiene dos fases: primero montas el escenario inicial y luego aplicas una reorganización (cambiando grupos, shell y permisos).

A. Configuración inicial
Grupos y usuarios: crea sistemas y soporte. Crea adrian y beatriz en sistemas con /bin/bash; cristina en soporte con /bin/bash; y diego en soporte con /bin/sh (fíjate en la trampa: diego empieza con /bin/sh y luego se cambia a /bin/bash).

Estructura y archivos: crea /srv/novatech/sistemas, /srv/novatech/soporte y /srv/novatech/publico, cada uno con su archivo de texto (servidores.txt, incidencias.txt, avisos.txt).

Propietarios y permisos iniciales:

/srv/novatech -> root:root, 755 (para que todos puedan atravesar la ruta base).

sistemas/ y servidores.txt -> adrian:sistemas. Carpeta 770 (rwx dueño y grupo, nada otros) y archivo 660 (rw- dueño y grupo, nada otros).

soporte/ e incidencias.txt -> cristina:soporte. Al principio ambos llevan 770 y 660 (dueño y grupo rwx en carpeta y rw- en archivo; otros nada).

publico/ y avisos.txt -> root:root. publico/ con 755 (rwxr-xr-x: todos pueden listar y entrar, pero solo root tiene w para crear/borrar). avisos.txt con 644 (rw-r--r--: todos pueden leer, solo root puede modificar).

B. Cambios solicitados (la reorganización)
Bash
usermod -aG soporte beatriz
usermod -s /bin/bash diego

chmod 640 /srv/novatech/soporte/incidencias.txt
chmod 750 /srv/novatech/soporte
chmod 644 /srv/novatech/publico/avisos.txt
beatriz entra al grupo secundario soporte sin perder sistemas (-aG).

diego pasa de /bin/sh a /bin/bash (-s /bin/bash).

En incidencias.txt ponemos 640: cristina (dueña) mantiene rw- (6), y el grupo soporte pasa a solo lectura r-- (4).

En soporte/ ponemos 750: cristina conserva 7 (rwx), y el grupo soporte pasa a 5 (r-x), quitándole el permiso w sobre el directorio.

avisos.txt se mantiene en 644 (lectura para todos, escritura solo para root).

C. Verificación y respuesta al apartado 11
adrian entra en sistemas/ (cd): permitido (adrian es dueño y tiene 770).

cristina entra en sistemas/: denegado (cristina no está en sistemas y otros tienen 0).

beatriz entra en soporte/: permitido (beatriz tiene soporte como grupo secundario y soporte/ tiene x para el grupo).

diego inicia sesión con Bash (echo "$0"): debe mostrar /bin/bash (o bash).

diego lee incidencias.txt (cat): permitido (640 da r-- al grupo soporte).

diego intenta modificar incidencias.txt (>>): denegado (640 no da w al grupo).

diego intenta borrar incidencias.txt (rm -f): denegado, porque se le quitó w al grupo en el directorio soporte/ (750).

cristina modifica incidencias.txt (>>): permitido, porque ella es la propietaria (rw- en 640).

adrian lee avisos.txt (cat): permitido (644 da r-- a todos).

adrian intenta modificar avisos.txt (>>): denegado (644 solo da w al propietario root).

¿Por qué hay que mirar el directorio y no solo el archivo (apartado 11)?

Porque los permisos del archivo controlan leer o modificar su contenido, pero crear, borrar o renombrar un archivo modifica el contenido del directorio que lo contiene. Si soporte/ se hubiera quedado en 770, un miembro de soporte aunque no pudiera escribir dentro de incidencias.txt sí podría borrarlo o sustituirlo por otro archivo con el mismo nombre al tener permiso w en la carpeta soporte/.

Trucos rápidos para no fallar en el examen
¿Te piden añadir un grupo sin perder los anteriores? Siempre usermod -aG.

¿Te dicen "no puede entrar en la carpeta"? Revisa el permiso x (1, 5 o 7) en esa carpeta y en las carpetas superiores.

¿Te dicen "no puede borrar o renombrar el archivo"? Revisa el permiso w (2, 3, 6 o 7) de la carpeta padre, no solo del archivo.

¿Cambias de usuario para probar? Haz siempre su usuario, prueba el comando y recuerda hacer exit para volver a root antes de la siguiente prueba.