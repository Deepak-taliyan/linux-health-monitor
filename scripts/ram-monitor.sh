#!/bin/bash

memcount=0
while [[ true ]] do

# this section for memory usage

memused=$(free -m | grep "Mem" | awk '{print int(($2-$7)/$2*100)}')
#memused=$((100 - $availablemem))



if [[ $memused -gt 50 && $memcount -lt 3 ]];
then
        memcount=$((memcount + 1))

        sleep 15

        if [[ $memused -gt 50 && $memcount == 3 ]];
        then
                echo -e "Subject: RAM-STATE\n\nhigh ram usage  $memused %   " | msmtp taliyandeepak10@gmail.com
        fi

elif [[ $memused -lt 50 && $memcount -gt 0 ]];
then
        echo -e "Subject: RAM-STATE\n\nram is normal  $memused %" | msmtp taliyandeepak10@gmail.com
        memcount=0

fi
done
