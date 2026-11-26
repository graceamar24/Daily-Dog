#!/bin/bash
source .env

dog_name=$(curl -H "x-api-key: $DOG_API_KEY" -s https://api.thedogapi.com/v1/breeds | jq --argjson r "$RANDOM" '.[$r % length].name')

echo "Today's dog is $dog_name"