#!/bin/bash

# Variables & Basics Demo
NAME="Hax"
echo "My name is $NAME"

echo -n "Enter your username: "
read USERNAME
echo "Hello $USERNAME!"

NUM1=5
NUM2=3
SUM=$((NUM1 + NUM2))
echo "The sum of $NUM1 and $NUM2 is $SUM"

DATE=$(date)
echo "The current date and time is: $DATE"
