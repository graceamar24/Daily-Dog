#!/bin/bash
source .env

breed=$(curl -H "x-api-key: $DOG_API_KEY" -s https://api.thedogapi.com/v1/breeds | jq --argjson r "$RANDOM" '.[$r % length]')
dog_name=$(echo "$breed" | jq -r '.name')
dog_image=$(echo "$breed" | jq -r '.image.url')
dog_funfact=$(echo "$breed" | jq -r '.description')

curl -d "Today's dog is the $dog_name"$'\n'"Photo of the $dog_name: $dog_image"$'\n'"About the $dog_name: $dog_funfact" ntfy.sh/$NTFY_TOPIC

echo "Today's dog is the $dog_name"
echo "Photo of the $dog_name: $dog_image"
echo "About the $dog_name: $dog_funfact"