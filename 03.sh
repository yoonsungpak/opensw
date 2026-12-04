#!/bin/bash

if [ -f ~/private.sh ]; then
    chmod u+w ~/private.sh
fi
echo 'echo "Sensitive information"' > ~/private.sh

before=$(stat -c '%a (%A)' ~/private.sh)
chmod 500 ~/private.sh
after=$(stat -c '%a (%A)' ~/private.sh)

echo "$(date '+%Y-%m-%d %H:%M:%S %z') | private.sh | chmod 500 | $before -> $after" >> ~/change_log.txt
ls -l ~/private.sh
