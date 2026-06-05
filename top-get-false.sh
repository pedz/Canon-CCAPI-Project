#!/bin/zsh

cat TopURLForDev.json |
    jq 'to_entries[] | .value[] | select(.get == false) | .path' | tr -d '"'
