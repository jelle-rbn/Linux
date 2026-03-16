#! /bin/bash

if [ "$#" -ne '2' ]
then
	echo "This script needs two parameters, got $#" >&2
	echo "Usage : {0} <file1> <file2>" >&2
	exit 1
fi

if [ -f "${1}" ]
then
	echo "${1} excists!"
else
	echo "${1} not found!"
fi

if [ -f "${2}" ]
then
	echo "${2} excists!"
else
	echo "${2} not found!"
fi
