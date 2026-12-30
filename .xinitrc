#!/bin/sh

exec dbus-run-session sh -c '

export XCURSOR_SIZE=32
export GDK_BACKEND=x11
export QT_QPA_PLATFORMTHEME=qt6ct
export QT_LOGGING_RULES="qt.qpa.theme.gnome=false"
export MESA_VK_WSI_PRESENT_MODE=mailbox
export MESA_VK_WSI_DEBUG=buffer
gnome-keyring-daemon --unlock --components=secrets < ~/.keyring-pass >/dev/null 2>&1

mixer vol=0.50:0.40
xinput set-prop "SynPS/2 Synaptics TouchPad" "libinput Accel Speed" 0.20
xinput set-prop "TPPS/2 IBM TrackPoint" "libinput Accel Speed" 0.20
xinput set-prop "SynPS/2 Synaptics TouchPad" "libinput Natural Scrolling Enabled" 1
xsetroot -cursor_name left_ptr
setxkbmap -layout br -variant thinkpad
xhost +local:

feh --bg-fill ~/Pictures/Wallpapers/hayate_all.jpg &
picom &
redshift -l -27.596670:-48.549170 -t 6000:4800 &
tmux new-session -d -s chat_session nchat &
mpg123 /home/ivan/Music/Sounds/macOS_X.mp3 > /dev/dsp 2> /dev/null & 
xbindkeys &
tint2 &
/home/ivan/Scripts/dzen2.sh &
p2btn -d /dev/dsp0 'xdotool key --clearmodifiers super+space' &

xidle -area 3 -delay 0 -sw -program "/usr/local/bin/skippy-xd" &
xidle -area 3 -delay 0 -se -program "/home/ivan/Scripts/desktop.sh" &

exec minuano
'

