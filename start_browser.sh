#!/bin/bash

# 1. Clear any old stuck sessions
pkill -9 Xvfb; pkill -9 x11vnc; pkill -9 fluxbox; pkill -9 chrome; pkill -9 websockify

# 2. Start the virtual monitor (Standard Chromebook Widescreen)
Xvfb :1 -screen 0 1366x768x24 &
sleep 2
export DISPLAY=:1

# 3. Start the Window Manager and VNC Engine
fluxbox &
x11vnc -display :1 -nopw -listen localhost -xkb -forever &
sleep 2

# 4. Start the Web Bridge using Ubuntu's native layout (Port 6080)
websockify --web=/usr/share/novnc/ 6080 localhost:5900 &
sleep 2

# 5. Launch Chrome to match the exact screen size
google-chrome --no-sandbox \
  --window-position=0,0 \
  --window-size=1366,768 \
  --start-maximized \
  --disable-gpu \
  --disable-dev-shm-usage \
  --force-device-scale-factor=1 \
  --disable-threaded-scrolling &

echo "----------------------------------------"
echo "DONE! Refresh your VNC tab and hit F11."
echo "----------------------------------------"
