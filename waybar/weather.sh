#!/bin/bash
weather=$(curl -s 'https://wttr.in/Plock?format=%C+%t')
condition=$(echo "$weather" | cut -d' ' -f1)
temp=$(echo "$weather" | cut -d' ' -f2-)

# Map conditions to icons
case "$condition" in
*"Clear"* | *"Sunny"*) icon="☀️" ;;
*"Partly"* | *"Partially"*) icon="⛅" ;;
*"Cloudy"* | *"Overcast"*) icon="☁️" ;;
*"Rain"* | *"Drizzle"*) icon="🌧️" ;;
*"Snow"*) icon="❄️" ;;
*"Thunderstorm"* | *"Storm"*) icon="⛈️" ;;
*"Fog"* | *"Mist"*) icon="🌫️" ;;
*) icon="🌤️" ;;
esac

echo "{\"text\":\"$icon $temp\", \"tooltip\":\"$weather\"}"
