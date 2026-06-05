#!/bin/zsh

skip=( "ver100-event-monitoring" "ver100-functions-ssl-cacert" "ver100-shooting-liveview-rtpsessiondesc" )
base="http://192.168.1.30:8080"
curl ${base}/ccapi/ver100/topurlfordev |
    jq 'to_entries[] | .value[] | select(.get == true) | .path' | while read p ; do
    p=${p:gs/\"/}
    f=${p#/*/}
    g=${f:gs%/%-%}
    if ((${skip[(Ie)$g]})) ; then
        echo Ignoring $g
    fi
    if [[ -r results/$g.json ]] ; then
        echo skipping $g
    else
        echo $g
        curl "${base}${p:s/\"/}" | jq > results/$g.json
    fi
done
