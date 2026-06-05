#!/bin/zsh

print -l *shooting-settings-* | sed -e 's%ver1[01]0-shooting-settings-%%' -e 's%\.json%%' | tr '-' '_' | while read f ; do
    if ! cat ver1[01]0-shooting-settings.json | grep -q "\"$f\":" ; then
        echo $f
    fi
done
