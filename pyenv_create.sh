#!/bin/bash

echo "removing previously created environment..."
rm -rf "./keithley2000ro_pyenv"
echo "done!"

echo "----------"

python3 -m venv keithley2000ro_pyenv
source "./keithley2000ro_pyenv/bin/activate"
pip install --upgrade pip
python3 -m pip install -r "./pyenv_req.txt"
deactivate

echo "----------"
echo "activate with:"
echo "source ./keithley2000ro_pyenv/bin/activate"
