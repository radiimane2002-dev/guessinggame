#!/bin/bash

function check_guess {
  if [[ $1 -lt $2 ]]
  then
    echo "Too low! Try again."
  elif [[ $1 -gt $2 ]]
  then
    echo "Too high! Try again."
  else
    echo "Congratulations! You guessed correctly."
  fi
}

num_files=$(ls -1 | wc -l)
guess=-1

echo "How many files are in the current directory?"
echo "Enter your guess:"

while [[ $guess -ne $num_files ]]
do
  read guess
  check_guess $guess $num_files
done

echo "Thanks for playing!"
