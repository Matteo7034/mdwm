#!/bin/sh

export XDG_SESSION_TYPE=x11
export XDG_CURRENT_DESKTOP=dwm
unset WAYLAND_DISPLAY

exec dbus-run-session sh -c '
    # Esporta la sessione X verso systemd --user e D-Bus
    systemctl --user import-environment \
        DISPLAY XAUTHORITY XDG_SESSION_TYPE XDG_CURRENT_DESKTOP \
        DBUS_SESSION_BUS_ADDRESS

    dbus-update-activation-environment --systemd \
        DISPLAY XAUTHORITY XDG_SESSION_TYPE XDG_CURRENT_DESKTOP \
        DBUS_SESSION_BUS_ADDRESS

    # Monitor: verifica il nome con "xrandr"
    xrandr --output DisplayPort-2 --mode 2560x1440 --rate 180

    # Wallpaper
    # "$HOME/wall.sh" &
    feh --bg-fill "$HOME/mdwm/wall/animeMask.jpg" &

    # Effetti visivi
    picom &

    # Temperatura colore, equivalente di wlsunset
    redshift -O 3600 &

    # Barra/status di dwm
    "$HOME/mdwm/scripts/xsetroot.sh" &

    # Agente Polkit
    /usr/libexec/polkit-gnome-authentication-agent-1 &

    systemctl --user restart pipewire 

    # Screensaver e spegnimento monitor dopo 10 minuti
    xset s 600 600
    xset dpms 600 600 600

    # Blocca la sessione quando X segnala inattività/sospensione
    xss-lock -- slock &

    exec dwm
'
