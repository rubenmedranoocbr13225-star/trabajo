#!/bin/bash

# Crear usuarios
sudo adduser diego
sudo adduser camila
grep -E "diego|camila" /etc/passwd

# Crear grupo y asignar
sudo groupadd alumnos
sudo usermod -aG alumnos diego
sudo usermod -aG alumnos camila
groups diego
groups camila

# Borrar usuario y grupo
sudo deluser --remove-home camila
sudo groupdel alumnos
grep "camila" /etc/passwd
grep "alumnos" /etc/group
