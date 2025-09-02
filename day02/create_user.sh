#!/bin/bash

read -p "Enter username :" username

echo "you entered $username"

sudo useradd -m $username

echo "$username added succesfully"
