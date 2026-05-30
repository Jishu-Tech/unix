#!/bin/bash

# Function to read array elements
read_array() {
    local size=$1
    local arr_name=$2

    echo "Enter $size elements:"
    for ((i=0; i<size; i++))
    do
        read value
        eval $arr_name[$i]=$value
    done
}

# Function to merge arrays
merge_arrays() {
    merged=("${arr1[@]}" "${arr2[@]}")
}

# Input first array
echo "Enter size of first array:"
read n1
read_array $n1 arr1

# Input second array
echo "Enter size of second array:"
read n2
read_array $n2 arr2

# Merge arrays
merge_arrays

# Display merged array
echo "Merged Array:"
echo "${merged[@]}"
