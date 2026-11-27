#!/bin/bash
# Assignment 01 - Company Directory Structure

# everything gets created inside workspace/, next to this script
cd "$(dirname "$0")"
mkdir -p workspace
cd workspace

# make the Company folder and go inside it
mkdir -p Company
cd Company

# the three departments
mkdir -p HR Engineering Marketing

# HR gets Recruitment and Payroll
mkdir -p HR/Recruitment HR/Payroll

# Engineering gets Development and Testing
mkdir -p Engineering/Development Engineering/Testing

# Marketing gets SocialMedia and Campaigns
mkdir -p Marketing/SocialMedia Marketing/Campaigns

# empty company_info.txt in the main Company folder
touch company_info.txt

# show the whole structure
echo "--- Directory structure"
tree

# where am I now
echo "--- Current directory"
pwd

# list everything, hidden files too
echo "--- All files, including hidden ones"
ls -la
