#!/bin/bash

source ./../dev-tools/scripts/_core-tools/_source.sh

function getFolders() {
    local folders=(`ls -l1 -d */ `)
    echo "${folders[@]}"
}

function getMDFiles() {
    local files=(`ls -l1 *.md 2>/dev/null`)
    echo "${files[@]}"
}

function createSidebar() {
    local output="[Home](Home)\n"
    local counter=1
    function append() {
        local toAppend=${1}
        output="${output}${toAppend}\n"
    }

    local folders=(`getFolders`)
    for folder in ${folders[@]}; do
        local _folder=`echo "${folder}" | sed -E "s/[0-9]+-(.*)/\1/"`
        _folder="${_folder::-1}"
        cd "${folder}"
            local files=(`getMDFiles`)
            if (( "${#files}" > 0 )); then
                append "${counter}. ${_folder^}"
                ((counter++))
            fi
            for mdFile in ${files[@]}; do
                local firstLine=`cat "${mdFile}" | head -1`
                if [[ ! "${firstLine}" =~ "# " ]]; then
                    firstLine="# NO-INPUT"
                    logWarning "Missing title input for: ${mdFile}"
                fi
                append "    * [${firstLine:2}](${mdFile::-3})"
            done
        cd ..
    done

    echo -e "${output}" > _Sidebar.md
}

createSidebar