muted=$(wpctl get-volume @DEFAULT_AUDIO_SINK@)
muted_string="$muted"

test1=$(echo 'echo $muted')
muted=$(wpctl get-volume @DEFAULT_AUDIO_SINK@)
muted_string="$muted"

if [[ "$1" == *"down"* ]]; then
notify-send --urgency=critical --icon='/home/hayde/Desktop/art/audio32x32.png' --expire-time=500 "decreased audio volume" "$muted" 
# notify-send --icon='/home/hayde/Desktop/art/audio32x32.png' "NOTIFY TEST WITH IMAGE" "show img"
else
notify-send --urgency=normal --icon='/home/hayde/Desktop/art/audio32x32.png' --expire-time=500 "increased audio volume" "$muted"
fi
