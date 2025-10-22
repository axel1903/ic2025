#!/bin/bash
# --------------------------------------------
# Script om meerdere boeken te verwijderen via de School Library API
# --------------------------------------------

# API-sleutel of token (pas aan naar jouw eigen token)
APIKEY="cisco|IM7ZD7UvrAI8tF7u9XuHPvX5s8Y6SyB5Y16y7UD0"

# Reeks boek-ID's die je wilt verwijderen
for BOOK in {900..910}
do
    echo "Verwijderen van boek ID: $BOOK"
    DELETE_URL="http://library_demo.local/api/v1/books/$BOOK"
    echo "URL: $DELETE_URL"

    curl -X DELETE "$DELETE_URL" \
         -H "accept: application/json" \
         -H "X-API-Key: $APIKEY" \
         -H "Content-Type: application/json"

    echo -e "\n------------------------------\n"
done
