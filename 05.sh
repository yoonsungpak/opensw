#!/bin/bash

ps -ef | grep '[s]sh' | awk '
    { print; pids[NR] = $2 }
    END {
        if (NR > 0) print ""
        for (i = 1; i <= NR; i++) print pids[i]
    }
'
