muted=$(wpctl get-volume @DEFAULT_AUDIO_SINK@)
muted_string="$muted"

test1=$(echo 'echo $muted')
echo "$muted"
if [[ "$muted" == *"[MUTED]"* ]]; then
notify-send --urgency=critical --icon='/home/hayde/Desktop/art/audio32x32.png' --expire-time=2500 "MUTED AUDIO" "$muted" 
# notify-send --icon='/home/hayde/Desktop/art/audio32x32.png' "NOTIFY TEST WITH IMAGE" "show img"
else
notify-send --urgency=normal --icon='/home/hayde/Desktop/art/audio32x32.png' --expire-time=2500 "UNMUTED AUDIO" "$muted"
fi

