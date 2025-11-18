#!/bin/bash

# Function to count files in current directory
count_files() {
    echo $(ls -1 | wc -l)
}

# Main game function
play_game() {
    local correct_count=$(count_files)
    local user_guess
    local guess_count=0

    echo "Bienvenue dans le jeu de devinette !"
    echo "Combien de fichiers se trouvent dans le répertoire actuel ?"

    while true; do
        read -p "Votre estimation : " user_guess
        guess_count=$((guess_count + 1))

        if ! [[ "$user_guess" =~ ^[0-9]+$ ]]; then
            echo "Veuillez entrer un nombre valide."
            continue
        fi

        if [ "$user_guess" -lt "$correct_count" ]; then
            echo "Trop bas ! Essayez encore."
        elif [ "$user_guess" -gt "$correct_count" ]; then
            echo "Trop haut ! Essayez encore."
        else
            echo "Félicitations ! Vous avez trouvé le bon nombre : $correct_count fichiers."
            echo "Vous avez réussi en $guess_count tentatives."
            break
        fi
    done
}

# Start the game
play_game
