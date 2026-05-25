#!/bin/bash
DATA_FILE="tracks.txt"
echo "========================================="
echo "    WELCOME TO THE WEEKND XO TRACKER     "
echo "========================================="
echo "1. View all tracked songs"
echo "2. Get a random XO song recommendation"
echo "3. Exit"
echo "----------------------------------------="
read -p "Enter your choice (1-3): " choice
case $choice in
    1)
        echo -e "\n--- Your Curated Tracklist ---"
        cat $DATA_FILE
        ;;
    2)
        echo -e "\n--- Your XO Recommendation ---"
        # shuf shuffles lines, -n 1 pulls exactly one line
        shuf -n 1 $DATA_FILE
        ;;
    3)
        echo -e "\nXOTWOD. Goodbye!"
        exit 0
        ;;
    *)
        echo -e "\n[Invalid option] Please run the script again and select 1, 2, or 3."
        ;;
esac

