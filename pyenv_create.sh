#!/bin/bash

echo "removing previously created environment..."
rm -rf "./pyenv_keithley2000ro"
echo "done!"

echo "----------"

python3 -m venv keithley2000ro_pyenv
source "./pyenv_keithley2000ro/bin/activate"
pip install --upgrade pip
python3 -m pip install -r "./pyenv_req.txt"
deactivate

echo "----------"
echo "activate with:"
echo "source ./pyenv_keithley2000ro/bin/activate"
