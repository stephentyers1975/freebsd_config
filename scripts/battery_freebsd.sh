#!/bin/sh
status=$(acpiconf -i 0 | grep 'State' | awk '{print $2}')
charge=$(acpiconf -i 0 | grep 'Remaining capacity' | awk '{print $3}')
echo -e "\U1F508 $charge ($status)"

