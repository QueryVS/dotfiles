#!/bin/bash
# gitlab/QueryVS
# github/QueryVS


head_line=1
tail_line=1

for i in "$@"
do
    case $i in
        -f=*|--file-type=*)
            file_name="${i#*=}"
        ;;
        -s=*|--search-text=*)
            find_text="${i#*=}"
        ;;
        -h=*|--head-line=*)
            head_line=${i#*=}
        ;;
        -t=*|--tail-line=*)
            tail_line=${i#*=}
        ;;
        -n|--no-color)
            no_color=true
        ;;
        --default)
            DEFAULT=YES
        ;;
        -h|--help)
            echo -e """
    Using:
       ${red_color}$0 --file-type=\"file-type\" --search-text=\"text\"
${yellow_color}
       -f=*    /     --file-type=*       : file name or file extention *.c , *.sh , *.py , ...
       -s=*    /     --search-text=*     : search text in folder
       -h=*    /     --head-line=*       : head line result
       -t=*    /     --tail-line=*       : tail line result
${clear_color}

"""
            exit
;;
    esac
done

if $no_color == true; then

    red_color=""
    yellow_color=""

    green_color_bg=""
    yellow_color_bg=""
    clear_color=""

else
    red_color="\e[1;31m"
    yellow_color="\e[1;33m"

    green_color_bg="\e[1;42m"
    yellow_color_bg="\e[1;43m"
    clear_color="\e[0m"
fi


echo -e "\n\n${red_color}$search file name $file_name\nsearch text : $find_text ${clear_color}\nhead:$head_line\ntail:$tail_line"

file_list=$(find . -name "$file_name") # ready file_list array for file_name

search=""

echo -e """
${yellow_color_bg}
##############################################
Starting $0
############################################## ${clear_color}
"""


for i in $file_list ; do
    search=$(cat $i | grep -A $tail_line -B $head_line "$find_text" )
    #search=$(grep -A $head_line -B $tail_line "$find_text" $i)
    if [ "$search" == "" ]; then
        continue
    else
        echo -e """
${green_color_bg}#####################################################${clear_color}
${red_color}$i${clear_color} -----------
${green_color_bg}#####################################################${clear_color}

${yellow_color}$search${clear_color}

${green_color_bg}#####################################################${clear_color}
"""
    fi
done
