#!/bin/bash
source .env

# Get random dog breed from dog api

breed=$(curl -H "x-api-key: $DOG_API_KEY" -s https://api.thedogapi.com/v1/breeds | jq --argjson r "$RANDOM" '.[$r % length]')

# Extract name, image, and funfact for the breed 

dog_name=$(echo "$breed" | jq -r '.name')
dog_image=$(echo "$breed" | jq -r '.image.url')
dog_funfact=$(echo "$breed" | jq -r '.description')

# Send as a notification to the ntfy.sh topic. 

curl -d "Today's dog is the $dog_name"$'\n'"Photo of the $dog_name: $dog_image"$'\n'"About the $dog_name: $dog_funfact" ntfy.sh/$NTFY_TOPIC

# Print results to terminal as well. 

echo "Today's dog is the $dog_name"
echo "Photo of the $dog_name: $dog_image"
echo "About the $dog_name: $dog_funfact"