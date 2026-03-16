#! /bin/bash

. .chkwrc

if [ "$logging" = 'on' ]
then
	log="tee -a ${logfile}"
	date -Is >> "${logfile}"
	echo "Filename : ${1}" >> "${logfile}"
else
	log='cat'
fi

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
    echo "File does not exist, or is not a file" | ${log}
    exit 1
fi

# Check if the file is owned by the user
if [ ! -O "${filename}" ];
then
    echo "You do not own this file" | ${log}
    exit 1
fi

# Check if the file is writable
if [ ! -w "${filename}" ];
then
    echo "File is not writable" | ${log}
    chmod u+w $"filename"
    echo "File is now writable" | ${log}
else
    echo "File is writable" | ${log}
fi
