#!/bin/bash
NORMAL_SINK="effect_input.eq_corsair"
BASS_SINK="effect_input.eq_corsair_bass"

CURRENT=$(pactl get-default-sink)

if [ "$CURRENT" = "$BASS_SINK" ]; then
    pactl set-default-sink "$NORMAL_SINK"
    notify-send "Audio" "Normal EQ" --icon=audio-headphones
else
    pactl set-default-sink "$BASS_SINK"
    notify-send "Audio" "Bass Mode 🔊" --icon=audio-headphones
fi
