#!/bin/bash


diskalarm="off"
while [[ true ]]
do

# this section is for disk usage
diskusage=$(df -m | grep "/dev/sdd"|awk '{print int($5)}')


if [[ $diskusage -gt 50 && $diskalarm == "off" ]];
then
        echo -e "Subject: DISK-STATE\n\nhigh disk usage  $diskusage % "| msmtp taliyandeepak10@gmail.com
         diskalarm="on"
elif [[ $diskusage -lt 50 && $diskalarm == "on" ]];
then
    echo -e "Subject: DISK-STATE\n\ndisk usage normal $diskusage % diskusage " | msmtp taliyandeepak10@gmail.com
     diskalarm="off"
fi

done
