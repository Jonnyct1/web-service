#!/bin/sh
set -eu
PORT_VALUE="${PORT:-10000}"
WS_PATH_VALUE="${WS_PATH:-/ws}"
UUID_VALUE="${UUID:-}"
if [ -z "$UUID_VALUE" ]; then
  UUID_VALUE="$(xray uuid)"
  echo "Generated UUID: $UUID_VALUE"
fi
mkdir -p /app
cat > /app/config.json <<EOF
{
  "log": {"loglevel": "warning"},
  "inbounds": [
    {
      "listen": "0.0.0.0",
      "port": ${PORT_VALUE},
      "protocol": "vless",
      "settings": {
        "clients": [{"id": "${UUID_VALUE}", "flow": ""}],
        "decryption": "none"
      },
      "streamSettings": {
        "network": "ws",
        "wsSettings": {"path": "${WS_PATH_VALUE}"}
      }
    }
  ],
  "outbounds": [{"protocol": "freedom", "tag": "direct"}]
}
EOF
exec xray run -config /app/config.json
