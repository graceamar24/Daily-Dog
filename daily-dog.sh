#!/bin/bash
source .env

breed=$(curl -H "x-api-key: $DOG_API_KEY" -s https://api.thedogapi.com/v1/breeds | jq --argjson r "$RANDOM" '.[$r % length]')
dog_name=$(echo "$breed" | jq -r '.name')
dog_image=$(echo "$breed" | jq -r '.image.url')

echo "Today's dog is $dog_name"
echo "Dog's photo: $dog_image"