# Vivado と Tang Nano 9K

`zsh/fpga.zsh` の設定を起動時に読み込みます。Vivado は `~/Xilinx/Vivado/2024.1/bin` がある場合に PATH に追加され、`VIVADO_BIN` で配置先を指定できます。バッチ実行例は `cheat fpga` を参照してください。

Tang Nano 9K の FT2232 は if00 が JTAG、if01 が UART です。`TANG_NANO_UART` で UART 側のデバイスを指定できます。`uart_setup` は sudo で USB シリアルモジュールを読み込み、デバイスが見つかれば 115200 bps の raw モードに設定します。`uart_log` でログを表示し、Ctrl+C で終了します。

起動時は設定と関数を読み込みます。デバイスや Vivado が利用できるかは実行時に確認してください。現在の変更で UART 実機の送受信は未確認です。
