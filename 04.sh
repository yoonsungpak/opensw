#!/bin/bash

mkdir -p ~/logs/old_logs
touch ~/logs/app.log ~/logs/error.log ~/logs/old_logs/app_old.log
mapfile -d '' -t log_files < <(find "$HOME" -type f -name '*.log' -print0)
for log_file in "${log_files[@]}"; do
    echo "$log_file"
done
echo "${#log_files[@]}"
