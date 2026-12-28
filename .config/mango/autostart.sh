#!/bin/bash
set +e

# importa variáveis de ambiente do Wayland para o DBus e systemd --user
systemctl --user unset-environment MANGOHUD >/dev/null 2>&1 || true
dbus-update-activation-environment --systemd WAYLAND_DISPLAY DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_CLASS INPUT_METHOD GTK_IM_MODULE QT_IM_MODULE XMODIFIERS SDL_IM_MODULE XCOMPOSEFILE DISABLE_MANGOHUD >/dev/null 2>&1
systemctl --user import-environment WAYLAND_DISPLAY DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_CLASS INPUT_METHOD GTK_IM_MODULE QT_IM_MODULE XMODIFIERS SDL_IM_MODULE XCOMPOSEFILE DISABLE_MANGOHUD >/dev/null 2>&1

# monitor safeguard (garante eDP-1 ativo se HDMI ausente, e vigia hotplug/unplug)
~/.config/mango/scripts/auto-monitor.sh watch >/dev/null 2>&1 &

# input method (Fcitx5 para cedilha no Wayland / Chromium / apps)
command -v fcitx5 >/dev/null 2>&1 && fcitx5 -d --replace >/dev/null 2>&1 &

# polkit (Noctalia cuidava disso antes; aqui roda um agente próprio)
/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1 >/dev/null 2>&1 &

# portais xdg (file chooser, drag-and-drop, screenshare, etc)
systemctl --user restart xdg-desktop-portal-gtk xdg-desktop-portal >/dev/null 2>&1 &

# papel de parede — trocado pelo seletor (SUPER+SHIFT+W), que reescreve esta linha
swaybg -i "/home/jagermeister/Pictures/Wallpapers/hancore-blackgold-1.jpg" -m fill >/dev/null 2>&1 &

# notificações
mako >/dev/null 2>&1 &

# barra (iniciada sob supervisão contínua com auto-recuperação)
~/.local/bin/restart-waybar >/dev/null 2>&1 &

# histórico de clipboard (usado no SUPER+V)
wl-paste --type text --watch cliphist store >/dev/null 2>&1 &
wl-paste --type image --watch cliphist store >/dev/null 2>&1 &

# auto-lock por inatividade (1 hora) e auto-recuperação pós-suspend
swayidle -w \
    timeout 3600 'swaylock' \
    before-sleep 'swaylock' \
    after-resume "$HOME/.config/mango/scripts/auto-monitor.sh; $HOME/.local/bin/restart-waybar" \
    >/dev/null 2>&1 &

# guardião permanente contra vazamentos de RAM/Swap e processos órfãos
systemctl --user start pc-guardian.timer >/dev/null 2>&1 &

# fallback de injeção de teclado Wayland (ydotool) + ditado por voz offline (Handy STT Amberglow)
systemctl --user start ydotool.service >/dev/null 2>&1 &
command -v handy >/dev/null 2>&1 && ~/.local/bin/handy-toggle daemon >/dev/null 2>&1 &

# HyperX Cloud III S Wireless DSP (EasyEffects 8 service + B&K 5128 presets + systemd hotplug self-healer)
command -v easyeffects >/dev/null 2>&1 && {
    ~/.local/bin/hyperx-audio init >/dev/null 2>&1 &
    systemctl --user start hyperx-audio-watch.service >/dev/null 2>&1 &
}
