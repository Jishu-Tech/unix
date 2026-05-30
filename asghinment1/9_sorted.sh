echo "Enter a file to be sorted"
read in
echo "Enter new file"
read out
sort $in > $out
echo "Sorted file"
cat $out
