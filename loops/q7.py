
employee_ids = [101, 102, 103, 104, 105]

search_id = int(input("Enter employee ID to search: "))

for emp_id in employee_ids:
    if emp_id == search_id:
        print("Employee ID found")
        break
else:
    print("Employee ID not found")
