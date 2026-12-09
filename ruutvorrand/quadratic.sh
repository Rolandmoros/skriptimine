#!/bin/bash
#
# Lahendab ruutvõrrandi Ax^2 + Bx + C = 0.
# Kordajad A, B ja C võetakse käsurea argumentidena ($1, $2, $3).
# Lahendid väljastatakse viie komakohaga.
# Kasutus: ./quadratic.sh 1 -3 2
#

export LC_NUMERIC=C     # punkt kümnendmärgina (muidu võib printf nõuda koma)

# kontrollime, et argumente on täpselt kolm
if [ $# -ne 3 ]; then
    echo "Kasutus: $0 A B C"
    echo "Näiteks: $0 1 -3 2"
    exit 1
fi

A=$1
B=$2
C=$3

# kontrollime, et kõik kolm on arvud (lubame ka murdarvud ja miinusmärgi)
for kordaja in "$A" "$B" "$C"; do
    if ! [[ "$kordaja" =~ ^-?[0-9]+([.][0-9]+)?$ ]]; then
        echo "Viga: '$kordaja' ei ole arv."
        exit 1
    fi
done

# A ei tohi olla 0
if [ "$(echo "$A == 0" | bc -l)" -eq 1 ]; then
    echo "Viga: A ei tohi olla 0."
    exit 1
fi

# diskriminant D = B^2 - 4AC
D=$(echo "$B * $B - 4 * $A * $C" | bc -l)

if [ "$(echo "$D < 0" | bc -l)" -eq 1 ]; then
    # negatiivne diskriminant: reaalarvulisi lahendeid pole
    echo "Reaalarvulisi lahendeid ei ole (D < 0)."
elif [ "$(echo "$D == 0" | bc -l)" -eq 1 ]; then
    # D = 0: üks lahend
    x=$(echo "-1 * $B / (2 * $A)" | bc -l)
    printf "Üks lahend: x = %.5f\n" "$x"
else
    # D > 0: kaks lahendit
    juur=$(echo "sqrt($D)" | bc -l)
    x1=$(echo "(-1 * $B + $juur) / (2 * $A)" | bc -l)
    x2=$(echo "(-1 * $B - $juur) / (2 * $A)" | bc -l)
    printf "Kaks lahendit: x1 = %.5f, x2 = %.5f\n" "$x1" "$x2"
fi
# skripti lõpp
