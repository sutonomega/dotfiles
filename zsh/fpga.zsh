typeset -g VIVADO_BIN=${VIVADO_BIN:-$HOME/Xilinx/Vivado/2024.1/bin}
[[ ! -d "$VIVADO_BIN" ]] || path+=("$VIVADO_BIN")
alias vivado_batch='vivado -mode batch'

# Tang Nano 9K FT2232: if00 は JTAG、if01 は UART。
typeset -g TANG_NANO_UART=${TANG_NANO_UART:-/dev/serial/by-id/usb-SIPEED_JTAG_Debugger_FactoryAIOT_Pro-if01-port0}

uart_setup() {
  local attempt
  sudo modprobe usbserial && sudo modprobe ftdi_sio || return
  print 'Waiting for UART device...'
  for attempt in {1..10}; do
    if [[ -e "$TANG_NANO_UART" ]]; then
      stty -F "$TANG_NANO_UART" 115200 raw -echo -hupcl || return
      print 'UART ready'
      return 0
    fi
    sleep 1
  done
  print -u2 -- "UART device not found: $TANG_NANO_UART"
  return 1
}

uart_log() {
  cat -- "$TANG_NANO_UART"
}
