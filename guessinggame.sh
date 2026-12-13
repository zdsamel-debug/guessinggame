#!/bin/bash

count_regular_files() {
    find . -mindepth 1 -maxdepth 1 -type f | wc -l
}

echo "Jeu: devinez le nombre de fichiers réguliers dans ce répertoire."

correct_count=$(count_regular_files)
while true
do
    read -r -p "Votre estimation: " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]
    then
        echo "Veuillez entrer un nombre entier positif."
    elif [ "$guess" -gt "$correct_count" ]
    then
        echo "Votre estimation est trop élevée."
    elif [ "$guess" -lt "$correct_count" ]
    then
        echo "Votre estimation est trop basse."
    else
        break
    fi
done

echo "Félicitations ! Vous avez trouvé le bon nombre: $correct_count"
