#!/bin/sh

while true
do
    echo "---------------------------"
    echo "1. Find Employee Record"
    echo "2. Display Emp No and Salary"
    echo "3. Append New Record"
    echo "4. Exit"
    echo "---------------------------"
    echo "Enter your choice:"
    read ch

    case $ch in

    1)
        echo "Enter Employee Number:"
        read eno
        grep "^$eno " emp.txt
        ;;

    2)
        echo "Emp_No    Salary"
        awk '{print $1,"\t",$3}' emp.txt
        ;;

    3)
        echo "Enter Employee No:"
        read eno
        echo "Enter Employee Name:"
        read ename
        echo "Enter Employee Salary:"
        read esal

        echo "$eno $ename $esal" >> emp.txt
        echo "Record Added Successfully"
        ;;

    4)
        echo "Exiting..."
        exit
        ;;

    *)
        echo "Invalid Choice"
        ;;
    esac
done
