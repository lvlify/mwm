# mwm - Mossez Windows Manager for x11

# About
mwm represents a significantly enhanced window manager that maintains its lightweight nature while offering modular flexibility. Features can be toggled directly in the configuration by switching values between 0 and 1, all manageable via modules.def.h.

The defining feature of mwm is its implementation of infinite tags. While traditional tiling managers act like a slide projector, swapping one static view for another, mwm treats the screen as a viewport over a vast, continuous canvas. Windows aren't hidden or layered; they exist on an infinite surface, and you simply move your perspective across it. You can slide your view to find more space, snap focus to a specific window, or return to the origin using the homecanvas bind. Even though this sounds complex, this isn't resource hungry and isn't hard to use.

# Requirements

In order to build mwm you need the Xlib, Xft and Xinerama header files.

## Deps Installation

Arch Linux:

    sudo pacman -Sy libx11 libxft libxinerama

Void Linux:

    sudo xbps-install -S libX11 libX11-devel libXft libXft-devel libXinerama libXinerama-devel

Gentoo Linux:

    sudo emerge -av x11-libs/libX11 x11-libs/libXft x11-libs/libXinerama

# Getting Started:

## Installation

Clone this repository and cd into it.

    git clone <repository-url>
    cd mwm

Edit config.mk to match your local setup (mwm is installed into
the /usr/local namespace by default).

Afterwards enter the following commands to build and install mwm:

    make
    sudo make clean install

(yes, run make first and only then sudo make clean install)

## Running mwm

You will need startx utility installed.

Add the following line to your .xinitrc to start mwm using startx:

    exec mwm

If you want to restart mwm without losing your session
or for hot configuration reload, add something like this to your .xinitrc:

    mwm &
    exec sleep infinity

And then for restarting mwm use the rmw utility.

In order to connect mwm to a specific display, make sure that
the DISPLAY environment variable is set correctly, e.g.:

    DISPLAY=:1 exec mwm

(This will start mwm on display :1)

In order to display status info in the bar, you can do something
like this in your .xinitrc:

    while xsetroot -name "`date` `uptime | sed 's/.*,//'`"
    do
    	sleep 1
    done &
    exec mwm


# Configuration

The configuration of mwm is done by editing config.h and modules.h to
match your preferences and (re)compiling the source code.

## Adding custom keybinds

Add this to config.h and replace yoursillyprogram with the actual cmd that will be executed in the keybind (recommended adding it right before keys array):

    static const char *yoursillyprogramcmd[]  = { "yoursillyprogram", NULL };

If your cmd uses multiple arguments, you should write them like this:

    static const char *yoursillyprogramcmd[]  = { "yoursillyprogram", "arg1", "arg2", NULL };

etc.

And then add this to keys massive:

    { MODKEY|ShiftMask,             XK_u, spawn,          {.v = yoursillyprogramcmd } },

## Modules

Enable/disable (0/1) modules you need/don't need, thats it.

> [!NOTE]
> After any change in config/modules recompile mwm and restart using rmw.
