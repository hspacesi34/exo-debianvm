#!/bin/bash

echo "Où voulez-vous stocker votre collection de films ?"
read emplacement
cd "$emplacement" || exit 1

echo "Nom du dossier à créer :"
read dossier
mkdir -p "$dossier"
cd "$dossier"

[ ! -f collection.txt ] && touch collection.txt

while true; do
    echo "Entrez le nom du film à ajouter :"
    read film
    echo "$film" >> collection.txt
    echo "Voulez-vous ajouter un autre film ? (o/n)"
    read rep
    [ "$rep" != "o" ] && break
done

echo "Collection enregistrée dans $emplacement/$dossier/collection.txt"
