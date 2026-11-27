#!/bin/bash
# Assignment 02 - Employee Files Management

# go to the Company folder from assignment 01
cd "$(dirname "$0")"
mkdir -p workspace/Company/HR workspace/Company/Engineering workspace/Company/Marketing
cd workspace/Company

# five empty employee files
touch employee1.txt employee2.txt employee3.txt employee4.txt employee5.txt

# put a name and a department in each file
echo "Name: Sara Ahmad, Department: HR" > employee1.txt
echo "Name: Omar Khalil, Department: HR" > employee2.txt
echo "Name: Lina Haddad, Department: Engineering" > employee3.txt
echo "Name: Yousef Nasser, Department: Marketing" > employee4.txt
echo "Name: Rania Saleh, Department: Management" > employee5.txt

# copy employee 1 and 2 into HR
cp employee1.txt employee2.txt HR/

# move employee 3 to Engineering and employee 4 to Marketing
mv employee3.txt Engineering/
mv employee4.txt Marketing/

# employee5.txt becomes manager.txt
mv employee5.txt manager.txt

# employee2.txt shouldn't stay in HR
rm HR/employee2.txt

# check that everything ended up in the right place
echo "--- Files after the changes"
tree

echo "--- File contents"
head employee1.txt employee2.txt HR/employee1.txt Engineering/employee3.txt Marketing/employee4.txt manager.txt
