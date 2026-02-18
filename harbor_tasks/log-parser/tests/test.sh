#!/bin/bash
set -e

# Run tests with Python's built-in unittest
cd /tests
python3 -m unittest test_outputs.py -v

exit $?
