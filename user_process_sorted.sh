#!/bin/bash 

echo "Process for user: $USER"
echo ""
echo "Sort by:"
echo "1)Memory"
echo "2)CPU"
read -p "Enter choice (1 or 2): " choice

if [ "$choice" == "1" ]; then
	echo "--- Sorted by Memory ---"
	ps aux | grep "^$USER" | sort -k4 -rn 
elif [ "$choice" == "2" ]; then 
	echo "--- Sorted by CPU ---"
	ps aux | grep "^$USER" | sort -k4 -rn
else
	echo "Invalid choice."
fi
