# Daily-Dog
CS193 Final Project. Sends users a notification every morning containing a random dog breed and a corresponding image and fun fact. 

## The Problem

Living away from home can make college students miss their pets. I personally miss my dog a lot, and while going to the different events with dogs on campus makes me feel better, they don't happen very often and are usually busy. Additionally, many people aren't familiar with different dog breeds and may only know information about dogs in their life. 

## How It Works

Bash script `daily-dog.sh` selects a dog breed at random and displays information to the user in the terminal. 

1. Script uses `curl` to call [The Dog API](https://docs.thedogapi.com/docs/intro). 
2. Script uses `jq` to extract image and fun fact for a random dog breed. 
3. Returns information in a readable manner to the terminal. 

![System diagram](system-diagram.png)

## Set Up Cron Job

I want my Bash script to run every morning so that users who are subscribed to the ntfy topic are notified every morning. 
Here is how you can set this up on your local machine. 

1. Open the directory where daily-dog.sh is stored
2. Run `crontab -e` to edit 
3. Insert `0 10 * * * cd /[your path to the directory]/Daily-Dog ; ./daily-dog.sh >> logs/cronlog` 
4. Save and exit
5. Logs are stored in cronlog in the logs folder. 

Note: make sure that jq and curl are in cron's default path /usr/bin/ and make sure your computer is not asleep when the cron job is scheduled. 

## Tech Stack

- **Language:** Bash
- **External tools:** curl, grep, jq, cron, The Dog API, ntfy.sh. 

## Roadmap

Some future steps: 

- [ ] Run every morning using cron. 
- [ ] Send users notifications using ntfy.sh
- [ ] Track shown breeds using a text file so repeats are avoided for as long as possible. 


## Author
Grace Amartuvshin, [graceamar](https://github.com/graceamar24)