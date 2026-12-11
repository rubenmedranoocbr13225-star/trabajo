# Gestión de Usuarios y Grupos en Linux

Práctica básica de administración de usuarios y grupos desde la terminal.

### 1. Crear usuarios
```bash
sudo adduser diego
sudo adduser camila
grep -E "diego|camila" /etc/passwd
```
* **¿Qué muestra `/etc/passwd`?** Muestra los datos de la cuenta separados por dos puntos: nombre de usuario, contraseña oculta (`x`), ID de usuario (UID), ID de grupo (GID), datos extra, su carpeta personal (`/home/usuario`) y la terminal que usa (`/bin/bash`).

### 2. Crear grupo y agregar usuarios
```bash
sudo groupadd alumnos
sudo usermod -aG alumnos diego
sudo usermod -aG alumnos camila
groups diego
groups camila
```
* **¿Para qué sirve agrupar usuarios?** Para dar permisos a varias personas al mismo tiempo sobre carpetas o archivos sin tener que hacerlo uno por uno.

### 3. Eliminar usuario y grupo
```bash
sudo deluser --remove-home camila
sudo groupdel alumnos
grep "camila" /etc/passwd
grep "alumnos" /etc/group
```
* **¿Qué pasa al usar `--remove-home`?** Borra por completo la carpeta personal del usuario (`/home/camila`) y todos sus archivos, no solo su cuenta.
