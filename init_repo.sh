#!/bin/bash
set -e
git init -b main
git add .
git commit -m "Initial commit: Kalkulator podawania pelletu (MIT)"
echo ""
echo "Gotowe! Teraz podepnij zdalne repozytorium GitHub i wypchnij kod:"
echo "  git remote add origin https://github.com/TWOJ_NICK/kalkulator-pelletu.git"
echo "  git push -u origin main"
