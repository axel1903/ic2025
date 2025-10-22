#!/bin/bash

APIKEY="cisco|bq3gtJfo1Vc2QqRIqbCf8BCnHGiikskOpyOr-xwN0bM"
BOOK=111111

DELETE_URL="http://library_demo.local/api/v1/books/$BOOK"
echo "DELETE URL: $DELETE_URL"

curl -X DELETE "$DELETE_URL" \
-H "accept: application/json" \
-H "X-API-KEY: $APIKEY" \
-H "Content-Type: application/json"\
