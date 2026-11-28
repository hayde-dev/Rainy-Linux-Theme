muted=$(wpctl get-volume @DEFAULT_SOURCE@)
muted_string="$muted"

test1=$(echo 'echo $muted')
echo "$()"
echo "$()" 
if pactl get-source-mute @DEFAULT_SOURCE@ | grep -q 'yes'; then
notify-send --urgency=critical --icon='/home/hayde/Desktop/art/mic32x32.png' --expire-time=2500 "MUTED MIC" "$muted" 
else
notify-send --urgency=normal --icon='/home/hayde/Desktop/art/mic32x32.png' --expire-time=2500 "UNMUTED MIC" "$muted"
fi

