#!/bin/bash
set -Eeuo pipefail
#Jeśli katalog nie istnieje, konćzymy skrypt komunikatem
if [[ ! -d ${1} ]] then
  echo "Ten katalog nie istnieje"
  exit 1
#Jeśli katalog istnieje:
else
  date +"%F %T" #wypisujemy bieżącą datę
  du -s ${1}/* | sort -hr | head -5 #wypisujemy rozmiary elementów danego katalogu, sortujemy je malejąco i wyświetlamy 5 największych
fi
