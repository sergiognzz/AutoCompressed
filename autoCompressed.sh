#!/bin/bash
# Ctrl+C handler
function ctrl_c(){
    echo -e "\n\n [!] Exiting...\n"
}

trap ctrl_c INT

# Variables
compressed_file=$3
declare -i counter=0
file=$2

blue='\033[1;34m'
endColor='\033[0m'

function HelpPanel() {
    echo -e "\nUsage: $0 [options] <file>\n"
    echo -e "Options:"
    echo -e "  -c  Compress file  --> $0 -c <currentFile> <compressedFile>"
    echo -e "  -d  Decompress file (recursive)"
    echo -e "  -l  List compressed file contents"
    echo -e "  -h  Show this help panel"
}

function list_files(){
    echo -e "File to list: ${blue}$file${endColor}"
    echo "Files inside the compressed archive:"
    decom_file="$(7z l $file | tail -n 3 | head -n 1 | awk 'NF{print $NF}')"
    echo -e "${blue}$decom_file${endColor}"
}

function compress(){
    echo -e "Compressing -> ${blue}$file${endColor}"
    7z a $compressed_file $file &>/dev/null
    echo -e "Compressed file created -> ${blue}$compressed_file${endColor}"
}

function decompress(){
    decom_file_name="$(7z l $file | tail -n 3 | head -n 1 | awk 'NF{print $NF}')"
    7z x $file &>/dev/null
    rm -f $file &>/dev/null

    while [ "$decom_file_name" ]; do
        echo -e "\n[!] New extracted file: ${blue}$decom_file_name${endColor}"
        7z x $decom_file_name &>/dev/null
        decom_file_name="$(7z l $decom_file_name 2>/dev/null | tail -n 3 | head -n 1 | awk 'NF{print $NF}')"
    done
}

while getopts "cdhl" args; do
    case $args in
       c) counter+=1;;
       d) counter+=2;;
       l) counter+=3;;
       h) counter+=4;;
    esac
done

if [ $counter -eq 1 ]; then
    compress
elif [ $counter -eq 2 ]; then
    decompress
elif [ $counter -eq 3 ]; then
    list_files
elif [ $counter -eq 4 ]; then
    HelpPanel
else
    HelpPanel
fi

