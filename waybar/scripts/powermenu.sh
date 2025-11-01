#!/bin/sh

# Set the menu utility (change this to bemenu if wofi is not installed)
MENU_CMD="wofi --show dmenu -W 100 -H 150"

# FreeBSD Power Commands (Requires root/sudo privileges for shutdown/reboot)
# Ensure your user can run `shutdown` or `reboot` without a password via /etc/sudoers!
# For `halt -p` and `reboot`, you will need to add NOPASSWD entries to /etc/sudoers for your user.
CMD_LOCK="loginctl lock-session" # You might need a lock utility like `swaylock` or `gtklock`
CMD_SUSPEND="acpiconf -s 3"      # FreeBSD Suspend to RAM
CMD_LOGOUT="hyprctl dispatch exit"
CMD_REBOOT="sudo shudown -r -now"         # Uses `reboot` via sudo
CMD_SHUTDOWN="sudo shutdown -p now" # Uses `shutdown -p` (poweroff) via sudo

# Define the menu options and corresponding commands
CHOICE=$(printf "Shutdown\nReboot\nSuspend\nLock\nLogout" | $MENU_CMD)

case "$CHOICE" in
    "Shutdown")
        $CMD_SHUTDOWN
        ;;
    "Reboot")
        $CMD_REBOOT
        ;;
    "Suspend")
        $CMD_SUSPEND
        ;;
    "Lock")
        # NOTE: Replace `loginctl lock-session` if you use a specific lock screen (e.g., `swaylock`)
        $CMD_LOCK
        ;;
    "Logout")
        $CMD_LOGOUT
        ;;
    *)
        # Do nothing if selection is cancelled or empty
        ;;
esac
