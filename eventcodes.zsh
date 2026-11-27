#!/bin/zsh
dir=$HOME/Library/CloudStorage/OneDrive-Comerica/Documents/Eventcodes
autoload colors; colors
echo $fg[white]"What is the Event Code?"$reset_color
read ec
head -n 1 $dir/windows-event-id.csv | awk -F ',' '{print $1 "     " $2}'
grep $ec $dir/windows-event-id.csv | awk -F ',' '{print $1 "         " $2}'
read -q "response?$fg[white]Would you like to read a detailed summary for event $ec in your web browser? (y/n) "$reset_color
case $response in
   [yY] ) open https://www.ultimatewindowssecurity.com/securitylog/encyclopedia/event.aspx?eventid=$ec;;
   [nN] ) exit;;
esac