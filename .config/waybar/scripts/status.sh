#!/bin/bash
# ✝ conectado · ☦ desconectado
# Tooltip: red wifi + batería

# Wifi
SSID=$(nmcli -t -f active,ssid dev wifi 2>/dev/null | grep '^yes' | cut -d: -f2)
SIGNAL=$(nmcli -t -f active,signal dev wifi 2>/dev/null | grep '^yes' | cut -d: -f2)

# Batería
BAT=""
for p in /sys/class/power_supply/BAT{0,1}; do
    [ -f "$p/capacity" ] && { BAT=$(cat "$p/capacity"); break; }
done

# Output JSON
if [ -n "$SSID" ]; then
    TOOLTIP="${SSID}  ·  ${SIGNAL}%\\nVis: ${BAT:-—}%"
    echo "{\"text\": \"✝\", \"tooltip\": \"${TOOLTIP}\", \"class\": \"connected\"}"
else
    TOOLTIP="Sin conexión\\nVis: ${BAT:-—}%"
    echo "{\"text\": \"☦\", \"tooltip\": \"${TOOLTIP}\", \"class\": \"disconnected\"}"
fi
