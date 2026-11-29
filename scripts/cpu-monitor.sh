#!/bin/bash
#
cpuusagecount=0



while [[ true ]]
do

# this section for cpu-usage


cpu=$(mpstat 1 1 | grep 'Average' | awk '{print  int (100 - $12)}')

if [[ $cpu -ge 50  && $cpuusagecount -lt 3 ]];
then

  cpuusagecount=$((cpuusagecount + 1))

    sleep 15
   if [[ $cpu -ge 50 && $cpuusagecount == 3 ]];
    then
        echo -e "Subject: CPU-STATE\n\nyour cpu load is high $cpu %  " | msmtp taliyandeepak10@gmail.com
   fi

elif [[ $cpu -lt 50 && $cpuusagecount -gt 0 ]];
 then
	
        echo  -e "Subject: CPU-STATE\n\nits normal now $cpu % " | msmtp taliyandeepak10@gmail.com
        cpuusagecount=0
fi
done
