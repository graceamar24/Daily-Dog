# Daily-Dog
CS193 Final Project. Sends users a notification every morning containing a random dog breed and a corresponding image and fun fact. 

## The Problem

Living away from home can make college students miss their pets. I personally miss my dog a lot, and while going to the different events with dogs on campus makes me feel better, they don't happen very often and are usually busy. Additionally, many people aren't familiar with different dog breeds and may only know information about dogs in their life. 

## How It Works

Bash script `daily-dog.sh` selects a dog breed at random and displays information to the user in the terminal. 

1. Script uses `curl` to call [The Dog API](https://docs.thedogapi.com/docs/intro). 
2. Script uses `jq` to extract image and fun fact for a random dog breed. 
3. Returns information in a readable manner to the terminal. 
4. Sends notification using ntfy.sh to a subscribed user's mobile device. 
5. Cron runs this script every morning at 8 am, or whenever the user has decided to schedule the cron job (see setup instructions below). 

![System diagram](system-diagram.png)

## Tech Stack

- **Language:** Bash
- **External tools:** curl, grep, jq, cron, The Dog API, ntfy.sh. 

## Set Up Instructions

### Clone repo

1. Enter directory of your choosing on your local machine. 
2. Run `git clone https://github.com/graceamar24/Daily-Dog.git`. 
3. Run `cd Daily-Dog`. 
4. Make your `.env` file using the .env.example provided. 

### The Dog API

1. Visit [The Dog API](https://docs.thedogapi.com/docs/intro) and follow the steps on the website to get an API key emailed to you. 
2. Make sure your key works by making your first request `curl -H "x-api-key: YOUR-API-KEY" https://api.thedogapi.com/v1/breeds/115`. This is pulled from the website. 
3. In your `.env` file, insert your API key: `DOG_API_KEY=[insert your topic name here]`

### ntfy

1. Download the ntfy app on the App Store or Google Play. 
2. Create a name for your topic and subscribe to it in the app. 
3. In your `.env` file, insert your topic name: `NTFY_TOPIC=[insert your topic name here]`

### Without Cron Job

1. Run `chmod +x daily-dog.sh`
2. Run `./daily-dog.sh`
3. Notification will be sent with ntfy.sh to your mobile device and output will also be printed to the terminal. 

### With Cron Job

I want my Bash script to run every morning so that users who are subscribed to the ntfy topic are notified every morning. 
Here is how you can set this up on your local machine. 

Apple's enhanced security features make it so that you have to grant cron the neccessary permissions. I had to change some settings on my machine to get it to work. I used [this website](https://dev.to/trueqap/how-to-run-cron-on-macos-in-2025-a-complete-guide-2b8e) for the steps. 

Once neccessary permissions are granted, follow these steps:

1. Open the directory where daily-dog.sh is stored
2. Run `crontab -e` to edit 
3. Insert `0 8 * * * cd /[your path to the directory]/Daily-Dog ; ./daily-dog.sh >> logs/cronlog` , which schedules the cron job for 8 am every morning. You can personalize this as you please. You can find your path to this directory by running `pwd`. 
4. Save and exit
5. Logs are stored in `cronlog` in the logs folder. 

Note: make sure that jq and curl are in cron's default path /usr/bin/ and make sure your computer is not asleep when the cron job is scheduled. 


## Roadmap

Some future steps: 

- [x] Run every morning using cron. 
- [x] Send users notifications using ntfy.sh
- [ ] Track shown breeds using a text file so repeats are avoided for as long as possible. 

## Demo
[Click here for unlisted Youtube Video](https://youtu.be/p17_q0u7L58?si=QKEYLtAACprRLmy6)

## Author
Grace Amartuvshin, [graceamar](https://github.com/graceamar24)