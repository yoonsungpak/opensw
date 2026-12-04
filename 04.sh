#!/bin/bash

mkdir -p ~/logs/old_logs
touch ~/logs/app.log ~/logs/error.log ~/logs/old_logs/app_old.log
find "$HOME" -type f -name '*.log' -print0 | awk -v RS='\0' '1; END { print NR }'
