#!/bin/sh

attempts=0
until xdpyinfo >/dev/null 2>&1; do
    if [ "$attempts" -ge 15 ]; then
        echo "Tor Browser did not start: X display ${DISPLAY:-<unset>} is not ready" >&2
        exit 1
    fi
    attempts=$((attempts + 1))
    sleep 1
done

exec torbrowser-launcher
