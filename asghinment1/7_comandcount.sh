#/bin/bash
# Script to count positive, negative, and zero numbers from user input

# Initialize counters
positive=0
negative=0
zero=0

# Ask the user how many numbers they want to enter
read -p "How many numbers will you enter? " n

# Loop to read each number
for ((i=1; i<=n; i++)); do
    read -p "Enter number $i: " num
    
    # Check if number is positive, negative, or zero
    if [ "$num" -gt 0 ]; then
        positive=$((positive + 1))
    elif [ "$num" -lt 0 ]; then
        negative=$((negative + 1))
    else
        zero=$((zero + 1))
    fi
done

# Display results
echo "Number of positive numbers: $positive"
echo "Number of negative numbers: $negative"
echo "Number of zeros: $zero"
