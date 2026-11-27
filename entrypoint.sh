#!/bin/sh
PORT="${PORT:-8080}"
UUID="${UUID:-c75884e2-73e5-4eb0-9d0d-25ba010442ee}"
WS_PATH="${WS_PATH:-/rayws}"
sed -e "s/__PORT__/${PORT}/g" -e "s/__UUID__/${UUID}/g" -e "s#__WSPATH__#${WS_PATH}#g" /usr/local/xray/config.template.json > /usr/local/xray/config.json
exec /usr/local/xray/xray run -c /usr/local/xray/config.json
