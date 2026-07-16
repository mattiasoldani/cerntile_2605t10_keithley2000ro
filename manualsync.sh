#!/bin/bash

# only argument: set to 0 (1) if syncing to a locally mounted folder (to EOS directly)
BREM=${1:-1}

# actually the're is also the Lxplus username, which is explicitly asked every time
read -p "Enter Lxplus username: " ACCOUNT

LOCPATH=eos_temp
REMPATH=${ACCOUNT}@lxplus.cern.ch:/eos/experiment/newtile/beamtests/26_05_t10/temperature/keithley2000ro

if [ $BREM -eq 0 ] ; then
    OUTPATH=./${LOCPATH}/.
else
    OUTPATH=${REMPATH}/.
fi
    
echo "syncing this folder into:"
echo $OUTPATH
echo "Lxplus password will be asked"

rsync -avz  --exclude "$LOCPATH" --exclude "keithley2000ro_pyenv" * $OUTPATH
