#!/bin/bash

URL="http://localhost:3002/db/create-user"

PAYLOAD='{
    "name": "Tina",
    "age": 30
}'

for i in {1..10}
do
    echo "Sending request #$i..."
    curl -X POST "$URL" \
        -H "Content-Type: application/json" \
        -d "$PAYLOAD"
    echo -e "\n"
done

echo "Finished sending 10 requests."

