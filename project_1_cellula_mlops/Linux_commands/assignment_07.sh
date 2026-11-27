#!/bin/bash
# Assignment 07 - Employee Database Processing

cd "$(dirname "$0")"
mkdir -p workspace
cd workspace

# a DatabaseLab folder
mkdir -p DatabaseLab
cd DatabaseLab

# employees.csv with ID, Name, Department, Salary and twenty records
cat > employees.csv << 'EOF'
ID,Name,Department,Salary
1,Sara Ahmad,HR,8500
2,Omar Khalil,Engineering,14000
3,Lina Haddad,Engineering,12500
4,Yousef Nasser,Marketing,9000
5,Rania Saleh,Management,18000
6,Ahmad Darwish,Engineering,11000
7,Maya Qasem,HR,7800
8,Khaled Mansour,Sales,9500
9,Dana Jaber,Marketing,10500
10,Fadi Odeh,Sales,8800
11,Noor Hamdan,Engineering,15500
12,Tareq Saad,Finance,12000
13,Hala Yaseen,Finance,9900
14,Basel Awad,Sales,10200
15,Reem Shaheen,HR,9100
16,Samer Najjar,Engineering,13200
17,Aya Barakat,Marketing,8700
18,Mohammad Issa,Management,17500
19,Layla Hijazi,Finance,11800
20,Ziad Kanaan,Sales,7600
21,Huda Zayed,Engineering,10000
EOF

# only the names into names.txt (tail skips the header line)
tail -n +2 employees.csv | cut -d "," -f 2 > names.txt
echo "--- names.txt"
cat names.txt

# employees sorted alphabetically by name
echo "--- Employees sorted by name"
tail -n +2 employees.csv | sort -t "," -k 2

# the unique departments
echo "--- Unique departments"
tail -n +2 employees.csv | cut -d "," -f 3 | sort -u

# how many employees in each department
echo "--- Employees per department"
tail -n +2 employees.csv | cut -d "," -f 3 | sort | uniq -c

# employees earning more than 10000, full records saved in high_salary.csv
awk -F "," 'NR == 1 || $4 > 10000' employees.csv > high_salary.csv
echo "--- high_salary.csv"
cat high_salary.csv
