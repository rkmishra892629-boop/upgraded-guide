#!/bin/bash
export DISPLAY=:1

# Virtual display aur Fluxbox start karein
Xvfb :1 -screen 0 1280x800x24 &
sleep 2
fluxbox &

# VNC aur noVNC (Port 6080) start karein
x11vnc -display :1 -nopw -forever -shared -rfbport 5900 &
websockify --web=/usr/share/novnc/ 6080 localhost:5900 &

echo "noVNC Port 6080 par start ho gaya hai. Ab Android Emulator boot ho raha hai..."

# Software rendering ke saath Android Emulator start karein
emulator -avd android_phone \
  -no-accel \
  -gpu swiftshader_indirect \
  -no-audio \
  -no-boot-anim \
  -memory 2048 &
