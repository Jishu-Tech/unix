#!/bin/bash

# Function to calculate factorial
factorial() {
    n=$1
    fact=1

    for ((i=1; i<=n; i++))
    do
        fact=$((fact * i))
    done

    echo $fact   # return value to caller
}

# Take input from user
echo "Enter a number:"
read num

# Validate input
if [ "$num" -lt 0 ] 2>/dev/null; then
    echo "Factorial not defined for negative numbers"
    exit 1
fi

# Call function and store result
result=$(factorial "$num")

echo "Factorial of $num is $result"
