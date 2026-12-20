
#!/bin/bash

LABEL="com.wt.mihomo.service"
PLIST="/Library/LaunchDaemons/$LABEL.plist"

MIHOMO="$HOME/.config/mihomo/mihomo-darwin-arm64"
CONFIG="$HOME/.config/mihomo"

ZSHRC="$HOME/.zshrc"
PATH_LINE='export PATH="$HOME/.config/mihomo:$PATH"'

if ! grep -Fqx "$PATH_LINE" "$ZSHRC" 2>/dev/null; then
    echo "$PATH_LINE" >> "$ZSHRC"
fi

source "$ZSHRC"

mihomo() {
    case "$1" in
        start)
            # 停止旧服务
            sudo launchctl bootout "system/$LABEL" 2>/dev/null

            # 检查 mihomo 文件（必须先 chmod 再判断 -x，否则刚下载的 644 文件会误报）
            if [[ ! -f "$MIHOMO" ]]; then
                echo "Error: Mihomo binary not found: $MIHOMO"
                return 1
            fi
            chmod +x "$MIHOMO"

            if [[ ! -x "$MIHOMO" ]]; then
                echo "Error: Mihomo binary not executable: $MIHOMO"
                return 1
            fi

            # 检查配置文件
            if [[ ! -f "$CONFIG/config.yaml" ]]; then
                echo "Error: config.yaml not found: $CONFIG"
                return 1
            fi

            # 重新生成 plist
            sudo tee "$PLIST" > /dev/null <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>$LABEL</string>

    <key>ProgramArguments</key>
    <array>
        <string>$MIHOMO</string>
        <string>-d</string>
        <string>$CONFIG</string>
    </array>

    <key>RunAtLoad</key>
    <true/>

    <key>KeepAlive</key>
    <true/>

    <key>StandardOutPath</key>
    <string>/tmp/mihomo.log</string>

    <key>StandardErrorPath</key>
    <string>/tmp/mihomo-error.log</string>
</dict>
</plist>
EOF

            sudo chown root:wheel "$PLIST"
            sudo chmod 644 "$PLIST"

            # 启动服务
            sudo launchctl bootstrap system "$PLIST" || return 1

            echo "Mihomo started."
            ;;

        stop)
            sudo launchctl bootout "system/$LABEL" 2>/dev/null
            echo "Mihomo stopped."
            ;;

        *)
            echo "Usage: mihomo {start|stop}"
            return 1
            ;;
    esac
}

# 快捷命令
alias ms='mihomo start'
alias mx='mihomo stop'
