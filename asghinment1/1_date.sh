
#echo "Current time: $(date +"%T")"

hour=$(date +"%H")
#echo "Hour: $hour"

if [ "$hour" -lt 12 ]
then
    echo "GOOD MORNING"
elif [ "$hour" -lt 16 ]
then
    echo "GOOD AFFTERNOON"
elif [ "$hour" -lt 20 ]
then
     echo "GOOD EVENING"
else
    echo "GOOD NIGHT"
fi
