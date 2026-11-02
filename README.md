# Daily-Dog
CS193 Final Project. Sends users a notification every morning containing a random dog breed and a corresponding image and fun fact. 

## The Problem

Living away from home can make college students miss their pets. I personally miss my dog a lot, and while going to the different events with dogs on campus makes me feel better, they don't happen very often and are usually busy. Additionally, many people aren't familiar with different dog breeds and may only know information about dogs in their life. 

## How It Works

Bash script `daily-dog.sh` selects a dog breed at random and displays information to the user in the terminal. 

1. Script uses `curl` to call [The Dog API](https://docs.thedogapi.com/docs/intro). 
2. Script uses `jq` to extract image and fun fact for a random dog breed. 
2. Returns information in a readable manner to the terminal. 

![System diagram](system-diagram.png)

## Tech Stack

- **Language:** Bash
- **External tools:** curl, grep, jq, cron, The Dog API, ntfy.sh. 

## Roadmap

Some future steps: 

- [ ] Run every morning using cron. 
- [ ] Send users notifications using ntfy.js
- [ ] Track shown breeds using a text file so repeats are avoided for as long as possible. 


## Author
Grace Amartuvshin, [graceamar](https://github.com/graceamar24)