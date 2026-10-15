Primero, en la propia terminal de ubuntu, escribo nano calculadora.sh , y con esto me lleva a una interfaz diferente donde escribo lo siguiente:

#!/bin/bash

echo "Calculadora de Notas"

read -p "Introduce nota de teoria (0-10): " teoria
read -p "Introduce nota de practicas (0-10): " practicas

nota_final=$(( (teoria * 3 + practicas * 7) /  10 ))

echo "Tu nota final es: $nota_final"

if [ $nota_final -lt 5 ]; then
        echo "Suspenso"
elif [ $nota_final -lt 7 ]; then
        echo "Aprobado"
elif [ $nota_final -lt 9 ]; then
        echo "Notable"
else
        echo "Sobresaliente"
fi

Después de esto, pulsando control + x vuelvo a la terminal normal de ubuntu, donde escribo chmod +x calculadora.sh para que la calculadora tenga permisos,
y luego ./calculadora.sh para que se ejecute el programa.