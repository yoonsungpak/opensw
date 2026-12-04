#!/bin/bash

echo "Hello Linux
This is a test
Have a good day" > ~/original.txt

cp ~/original.txt ~/backup.txt
mv ~/original.txt ~/data.txt
tail -n 2 ~/data.txt

wc -w < ~/data.txt