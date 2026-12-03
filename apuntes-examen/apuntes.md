# Práctica de refuerzo: usuarios, grupos y permisos en Linux

Realiza los tres ejercicios en **Killercoda**. **RECUERDA:** Al iniciar cada escenario ya trabajas como `root`, por lo que **no necesitas ejecutar `sudo su`**. Los ejercicios son independientes: puedes abrir un escenario nuevo para cada uno.

- Para probar los permisos, cambia a otro usuario con `su nombre_usuario` y regresa a la sesión de `root` con `exit`.
- Comprueba tanto las operaciones permitidas como las denegadas desde los usuarios correspondientes.
- Utiliza los comandos vistos en clase: `groupadd`, `useradd`, `usermod`, `chown`, `chmod` y `su`, además de los comandos básicos de archivos y consulta.

---

## Ejercicio 1. Equipo de desarrollo

Una empresa te encarga dar de alta a un equipo con dos áreas: `backend` y `frontend`. Configura los usuarios y sus grupos siguiendo estas indicaciones.

1. Crea los grupos `backend` y `frontend`.
2. Crea los usuarios de la tabla. **Todos deben tener directorio personal** dentro de `/home`.

   | Usuario | Grupo principal | Shell inicial |
   |---|---|---|
   | `alberto` | `backend` | `/bin/bash` |
   | `laura` | `backend` | `/bin/bash` |
   | `sergio` | `frontend` | `/bin/bash` |
   | `nuria` | `frontend` | `/bin/bash` |

3. Modifica la shell de `sergio` para que utilice `/bin/sh`.
4. Añade a `laura` al grupo secundario `frontend` **sin que deje de pertenecer a `backend`**.
5. Comprueba que cada usuario existe, qué grupos tiene asignados y cuál es su shell de inicio de sesión.

---

## Ejercicio 2. Proyecto Atlas

El proyecto Atlas dispone de una zona de código, una de documentación y un archivo de configuración reservado al administrador.

### A. Usuarios y estructura

1. Crea el grupo `proyecto_atlas`.
2. Crea los usuarios `david`, `elena` y `marcos`, con directorio personal y shell `/bin/bash`.
3. Añade a `david` y `elena` al grupo secundario `proyecto_atlas`. `marcos` **no debe pertenecer** a ese grupo.
4. Crea la siguiente estructura en `/srv/atlas` y escribe una línea de contenido en cada archivo:

   ```text
   /srv/atlas/
   ├── codigo/
   │   └── main.txt
   ├── documentacion/
   │   └── manual.txt
   └── configuracion.txt
   ```

5. Asigna los propietarios y grupos indicados:

   | Elemento | Propietario | Grupo |
   |---|---|---|
   | `codigo/` | `david` | `proyecto_atlas` |
   | `main.txt` | `david` | `proyecto_atlas` |
   | `documentacion/` | `elena` | `proyecto_atlas` |
   | `manual.txt` | `elena` | `proyecto_atlas` |
   | `configuracion.txt` | `root` | `root` |

### B. Permisos

6. Configura los permisos de manera que:

   - **`codigo/`:** el propietario y el grupo tienen lectura, escritura y acceso; el resto no tiene ningún permiso.
   - **`documentacion/`:** el propietario tiene control total; el grupo puede listar y acceder, pero no crear ni borrar archivos; el resto no tiene acceso.
   - **`main.txt`:** el propietario y el grupo pueden leer y modificar; el resto no tiene acceso.
   - **`manual.txt`:** el propietario puede leer y modificar; el grupo solo puede leer; el resto no tiene acceso.
   - **`configuracion.txt`:** solo `root` puede leer y modificar.

### C. Comprobaciones

7. Cambia de usuario y comprueba las siguientes operaciones:

   | Usuario | Operación | Resultado esperado |
   |---|---|---|
   | `david` | Añadir una línea a `main.txt` | Permitido |
   | `elena` | Añadir una línea a `main.txt` | Permitido |
   | `marcos` | Leer `main.txt` | Denegado |
   | `david` | Leer `manual.txt` | Permitido |
   | `david` | Añadir una línea a `manual.txt` | Denegado |
   | `elena` | Leer `configuracion.txt` | Denegado |

---

## Ejercicio 3. Reorganización en NovaTech

NovaTech cuenta con dos departamentos, Sistemas y Soporte. Primero configurarás los accesos iniciales y después aplicarás una reorganización.

### A. Configuración inicial

1. Crea los grupos `sistemas` y `soporte`.
2. Crea estos usuarios con su directorio personal:

   | Usuario | Grupo principal | Shell |
   |---|---|---|
   | `adrian` | `sistemas` | `/bin/bash` |
   | `beatriz` | `sistemas` | `/bin/bash` |
   | `cristina` | `soporte` | `/bin/bash` |
   | `diego` | `soporte` | `/bin/sh` |

3. Crea la siguiente estructura e introduce una línea de texto en cada archivo:

   ```text
   /srv/novatech/
   ├── sistemas/
   │   └── servidores.txt
   ├── soporte/
   │   └── incidencias.txt
   └── publico/
       └── avisos.txt
   ```

4. Asigna los siguientes propietarios y grupos:

   | Elemento | Propietario | Grupo |
   |---|---|---|
   | `sistemas/` y `servidores.txt` | `adrian` | `sistemas` |
   | `soporte/` e `incidencias.txt` | `cristina` | `soporte` |
   | `publico/` y `avisos.txt` | `root` | `root` |

5. Establece los permisos iniciales:

   - En `sistemas/` y `soporte/`, el propietario y el grupo tienen permisos de lectura, escritura y acceso; los demás no pueden entrar.
   - En `servidores.txt` e `incidencias.txt`, el propietario y el grupo pueden leer y modificar; los demás no pueden acceder.
   - En `publico/`, cualquier usuario puede listar y acceder, pero solo `root` puede crear o eliminar archivos.
   - En `avisos.txt`, todos pueden leer, pero solo `root` puede modificar.

### B. Cambios solicitados

6. Añade a `beatriz` al grupo secundario `soporte` sin quitarla de `sistemas`.
7. Cambia la shell de inicio de sesión de `diego` a `/bin/bash`.
8. Restringe `incidencias.txt` para que únicamente `cristina` pueda modificarlo y los demás miembros de `soporte` solo puedan leerlo. **Impide también que esos miembros puedan borrar o sustituir el archivo** mediante los permisos del directorio `soporte/`.
9. Comprueba que `avisos.txt` sigue pudiendo ser leído por todos, pero solo modificado por `root`.

### C. Verificación

10. Accede como distintos usuarios y comprueba:

    | Usuario | Operación | Resultado esperado |
    |---|---|---|
    | `adrian` | Entrar en `sistemas/` | Permitido |
    | `cristina` | Entrar en `sistemas/` | Denegado |
    | `beatriz` | Entrar en `soporte/` | Permitido |
    | `diego` | Iniciar sesión con Bash | Correcto |
    | `diego` | Leer `incidencias.txt` | Permitido |
    | `diego` | Modificar `incidencias.txt` | Denegado |
    | `diego` | Borrar `incidencias.txt` | Denegado |
    | `cristina` | Modificar `incidencias.txt` | Permitido |
    | `adrian` | Leer `avisos.txt` | Permitido |
    | `adrian` | Modificar `avisos.txt` | Denegado |

11. Muestra los permisos finales y explica brevemente por qué, en el paso 8, hay que revisar también los permisos de un directorio y no solo los del archivo.