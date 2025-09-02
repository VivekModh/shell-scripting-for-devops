#!/bin/bash

<< disclaimer

this is for practise purpose only

disclaimer


function cond_check(){

read -p "enter laptop :" laptop
read -p "enter your cpu usage in %" usage

if [[ $laptop == "asus" ]];
then
	echo "your choice is perfect"
elif [[ $usage -le 5 ]];
then
	echo "its powerful also"
else
	echo "search more options"
fi
}

cond_check

