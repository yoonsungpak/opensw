#!/bin/bash

ps -ef | grep '[s]sh' || test "$?" -eq 1
