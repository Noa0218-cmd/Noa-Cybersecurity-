#!/bin/bash

# This script creates multiple users based on an array of usernames
#
# Username array
usernames=("atanaka" "alee" "rpatel")

# create the users by looping through the array
for username in "${usernames[@]}"
do
  sudo rm -rf "/home/$username"
  sudo userdel "$username"
sudo useradd -m "$username"

# This script creates two directories for each user

sudo mkdir /home/$username/homework 
sudo mkdir /home/$username/projects
done

echo "Successfully created users and directories"

# adding homework1.txt to the directories

sudo touch  /home/atanaka/homework/homework1.txt
sudo chmod +r /home/atanaka/homework/homework1.txt
sudo head -n 1 -- "/home/atanaka/homework/homework1.txt" | echo "My Answers" >> "/home/atanaka/homework/homework1.txt"

echo "Successfully created and added the homework.txt file"

#creating a hard link from "homework1" in alee's directory to "homework1" in atanaka's directory

sudo ln /home/atanaka/homework/homework1.txt /home/alee/homework/homework1.txt

#creating a symbolic link

sudo ln -s /home/atanaka/homework/homework1.txt /home/rpatel/homework/homework1.txt
 

echo "Successfully creates hard and symbolic links"