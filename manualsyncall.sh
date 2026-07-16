#!/bin/bash

PATH=msoldani@lxplus.cern.ch:/eos/experiment/newtile/beamtests/26_05_t10/temperature/keithley2000ro/.

echo "syncing this folder into:"
echo $PATH
echo "Lxplus password will be asked"

rsync -avz * $PATH
