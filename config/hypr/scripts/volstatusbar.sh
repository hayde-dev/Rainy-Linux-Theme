AUDIO="$(wpctl get-volume @DEFAULT_AUDIO_SINK@)"
AUDIOVOL="$(echo $AUDIO | awk '{print $2}')"
echo $AUDIOVOL
