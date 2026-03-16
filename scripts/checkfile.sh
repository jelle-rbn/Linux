#! /bin/bash

# Check if a filename was given as a parameter
if [ "$#" -eq '0' ]
then
    read -r -p "Enter a filename: " filename
else
    filename="$1"
fi

# Check if the file exists
if [ ! -f "${filename}" ];
then
    echo "File does not exist, or is not a file"
    exit 1
fi

# Check if the file is owned by the user
if [ ! -O "${filename}" ];
then
    echo "You do not own this file"
    exit 1
fi

# Check if the file is writable
if [ ! -w "${filename}" ];
then
    echo "File is not writable"
    chmod u+w $"filename"
    echo "File is now writable"
else
    echo "File is writable"
fi
