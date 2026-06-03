#!/bin/bash 

echo "Process for user: $USER"
echo ""
echo "Sort by"
echo "1) Memory"
echo "2) CPU"
read -p "Enter choice (1 or 2): " choice

read -p "How many processes to display? " num

if [ "$choice" == "1" ]; then
	echo "--- Top $num process by memory ---"
	ps aux | grep "^$USER" | sort -k4 -rn | head -n "$num"
elif [ "$choice" == "2" ]; then 
	echo "--- Top $num processes by CPU ---"
	ps aux | grep "^$USER" | sort -k3 -rn | head -n "$num"
else 
	echo "Invalid choice."
fi

