#!/bin/zsh

cat ver100-shooting-settings.json ver110-shooting-settings.json |
    jq 'keys[]' |
    tr -d '"' |
    while read k ; do
        if ! grep -q "ver1[10]0/shooting/settings/${k//_/\/}" TopURLForDev.json ; then
            echo $k
        fi
    done |
    cat
