#!/bin/bash

# Take number of elements
echo "Enter number of elements:"
read n

# Declare array
arr=()

sum=0

# Input elements

for ((i=1; i<=n; i++))
do
    echo "Enter" $i "elements:"
    read arr[i]
    sum=$((sum + arr[i]))
done

# Display array
echo "Array elements: ${arr[@]}"

# Display sum
echo "Sum of all elements is: $sum"
