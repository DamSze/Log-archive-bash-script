#!/usr/bin/bash

DIR=$1

if [ -z "$1" ]
then
	echo "no argument given"
	exit 1
fi

FILES=`ls $1`

#for FILE in $FILES
#do
#	echo $FILE
#done

echo $DIR
DATE=`date --rfc-3339 s | tr -d '-' | tr -d ':' | cut -d '+' -f -1 | tr " " "_"`

tar -C $DIR -czf /var/log/testlog/logs_archive_$DATE.tar.gz .

