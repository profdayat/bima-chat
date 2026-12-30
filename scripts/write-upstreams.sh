#!/bin/bash
# Menulis upstream Nginx untuk environment aktif: write-upstreams.sh blue|green
set -e

case "$1" in
    blue)  BACKEND_PORT=18080; FRONTEND_PORT=15173 ;;
    green) BACKEND_PORT=18081; FRONTEND_PORT=15174 ;;
    *) echo "Usage: $0 blue|green" >&2; exit 1 ;;
esac

cat > deployments/nginx/upstreams.conf <<CONF
upstream chat_backend {
    zone chat_backend_zone 64k;
    server 127.0.0.1:$BACKEND_PORT max_fails=2 fail_timeout=10s;
    keepalive 32;
}

upstream chat_frontend {
    zone chat_frontend_zone 64k;
    server 127.0.0.1:$FRONTEND_PORT max_fails=2 fail_timeout=10s;
    keepalive 32;
}
CONF
