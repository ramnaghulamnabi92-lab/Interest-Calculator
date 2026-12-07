#!/bin/bash
# Simple Interest Calculator
# Author: Ramna Ghulam Nabi
# Formula: Simple Interest = (Principal x Rate x Time) / 100
#          Total Amount = Principal + Simple Interest

echo "Simple Interest Calculator"
echo "--------------------------"

# Input: Principal
read -p "Enter Principal amount (Rs.): " principal

# Input: Rate of Interest
read -p "Enter Rate of Interest (% per year): " rate

# Input: Time Period
read -p "Enter Time Period (years): " time

# Calculate Simple Interest using awk for decimal support
interest=$(awk -v p="$principal" -v r="$rate" -v t="$time" 'BEGIN { printf "%.2f", (p * r * t) / 100 }')

# Calculate Total Amount
total=$(awk -v p="$principal" -v i="$interest" 'BEGIN { printf "%.2f", p + i }')

echo ""
echo "Simple Interest: Rs. $interest"
echo "Total Amount:    Rs. $total"
