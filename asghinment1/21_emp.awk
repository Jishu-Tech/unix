BEGIN {
    print "This is the employee information"
    print "___________________________________________________________"
    print "Today's date is : ", strftime("%d-%m-%Y")
    print "___________________________________________________________"
    printf "%-10s %-10s %-10s %-10s %-10s\n", \
           "Emp No.", "Name", "Salary", "Age", "Commission"
    print "___________________________________________________________"

    emp_count = 0
    total_salary = 0
    total_commission = 0
}

{
    if ($3 < 500)
        commission = $3 * 0.05
    else if ($3 > 5000)
        commission = $3 * 0.10
    else
        commission = 0

    printf "%-10s %-10s %-10.2f %-10s %-10.2f\n", \
           $1, $2, $3, $4, commission

    emp_count++
    total_salary += $3
    total_commission += commission
}

END {
    print "___________________________________________________________"
    print "The no of employees is : ", emp_count
    print "The total salary is : Rs", total_salary
    print "The total commission is : Rs", total_commission
    print ""
    print "Thanking you for seeing this report"
}
