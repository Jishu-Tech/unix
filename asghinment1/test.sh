echo "Enter name of fi;le to be sorted "
read in
echo "Enter the new file"
read out
sort $in>$out
echo "sorted file"
cat $out
