echo "Enter a choice from 1 to 6:"
echo "1 for List files in present working directory"
echo "2 for Display current date"
echo "3 for Display process status"
echo "4  for Display current users of the system"
echo "5 for Display present working directory"
echo "6 for Exit"


read choice

case $choice in
    1)
        echo "Files in present working directory:"
        ls
        ;;
    2)
        echo "Current date:"
        date
        ;;
    3)
        echo "Process status:"
        ps
        ;;
    4)
        echo "Current users of the system:"
        who
        ;;
    5)
        echo "Present working directory:"
        pwd
        ;;
    6)
        echo "Exiting..."
        exit 0
        ;;
    *)
        echo "Invalid option"
        exit 1
        ;;
esac
