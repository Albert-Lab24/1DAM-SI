#!/bin/bash

# Creacion del arbol de directorios - SOLUCION 1

mkdir ejercicio

cd ejercicio
mkdir img
mkdir atlantida
touch README.md

cd img
touch perrete.jpg
touch pez.png
touch cat.gif

cd ..
cd atlantida
mkdir asignaturas
touch nombre.txt
mkdir scripts

cd asignaturas
mkdir SI
mkdir PROG
mkdir EED
mkdir IPE
mkdir SOS
mkdir DIG
mkdir LM
mkdir BBDD

cd ..
cd scripts
touch hola.sh
touch nombre.sh