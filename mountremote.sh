#!/bin/bash                                                                                                                                                  

read -p "Enter Lxplus username: " ACCOUNT

DSTPATH="/eos/experiment/newtile/beamtests/26_05_t10/temperature/keithley2000ro"
SFSPATH="./eos_temp"

echo "Mounting $SFSPATH into $DSTPATH (may fail if already mounted)"
mkdir -p $SFSPATH
sshfs $ACCOUNT"@lxplus.cern.ch:"$DSTPATH $SFSPATH
echo "Done"
