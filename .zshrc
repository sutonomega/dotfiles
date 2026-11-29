# ~/.zshrc

# Escの遅延をなくす
KEYTIMEOUT=1

# zsh-vi-mode
source ~/.zsh/zsh-vi-mode/zsh-vi-mode.plugin.zsh # Created by newuser for 5.9

ZVM_SYSTEM_CLIPBOARD_ENABLED=false

# zsh-vi-modeの貼り付け処理を標準に戻す
zvm_after_init() {
  zvm_bindkey viins '^[[200~' bracketed-paste
  zvm_bindkey viins '^[[201~' bracketed-paste
  zvm_bindkey vicmd '^[[200~' bracketed-paste
  zvm_bindkey vicmd '^[[201~' bracketed-paste
}

export EDITOR=nvim
export VISUAL=nvim

alias v="nvim"
alias vi="nvim"
alias vim="nvim"

alias vivado_batch='vivado -mode batch'

export PATH="$HOME/.local/bin:$PATH"

if command -v tmux >/dev/null 2>&1 && [ -z "$TMUX" ]; then
  tmux attach-session -t main || tmux new-session -s main
fi

# zsh 補完機能
autoload -Uz compinit
compinit

# UART
# Tang Nano 9K FT2232
# if00 : JTAG
# if01 : UART
uart_setup() {
    local UART_DEV=/dev/serial/by-id/usb-SIPEED_JTAG_Debugger_FactoryAIOT_Pro-if01-port0

    sudo modprobe usbserial
    sudo modprobe ftdi_sio

    echo "Waiting for UART device..."

    for i in {1..10}; do
        if [ -e $UART_DEV ]; then
            stty -F $UART_DEV 115200 raw -echo -hupcl
            echo "UART ready"
            return 0
        fi
        sleep 1
    done

    echo "UART device not found"
    return 1
}
uart_log() {
    cat /dev/serial/by-id/usb-SIPEED_JTAG_Debugger_FactoryAIOT_Pro-if01-port0
}

# プロンプト設定
PROMPT='%n@%m:%~ %# '
export PATH="$PATH:$HOME/Xilinx/Vivado/2024.1/bin"
# source $HOME/Xilinx/Vivado/2024.1/settings64.sh
export PATH="$HOME/.cargo/bin:$PATH"
