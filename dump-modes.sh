#!/bin/zsh

camera_base_url="http://192.168.1.30:8080/ccapi"

function get_list ()
{
    jq ".${1}[]"
}

function camera_get ()
{
    curl --silent ${camera_base_url}/$1
}

function camera_put ()
{
    curl --request "PUT" --silent --data $2 ${camera_base_url}/$1
}

mode_list=( $( camera_get "ver100/shooting/settings/shootingmode" | get_list ability | tr -d '"' ) )

for i in $mode_list ; do
    camera_put "ver100/shooting/settings/shootingmode" "{ \"value\" : \"$i\" }"
    for ver in ver100 ver110 ; do
        output=$( camera_get "$ver/shooting/settings" )

        for key in $( echo $output | jq 'keys[]' | tr -d '"' ) ; do
            value=$( echo $output | jq ".$key.value" )
            # echo "$key: $value"
            if [[ $( echo $value | wc -l ) -gt 1 ]] ; then
                v=""
                for subkey in $( echo $value | jq "keys[]" | tr -d '"' ) ; do
                    subvalue=$( echo $output | jq ".$subkey.value" | tr -d '"' )
                    if [[ -z $v ]] ; then
                        v="$subkey: $subvalue"
                    else
                        v="$v, $subkey: $subvalue"
                    fi
                done
                echo "$key: $v"
            else
                echo "$key: $value"
            fi
        done
    done | sort -o $i.txt
done
