#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "=== [1/5] Tạo thư mục dữ liệu & nạp luồng API Node-RED ==="
mkdir -p ./nodered_data ./mariadb_data
cp -f ./nodered_flow_api.json ./nodered_data/flows.json
sudo chown -R 1000:1000 ./nodered_data

echo "=== [2/5] Kiểm tra tệp biến môi trường .env ==="
if [ ! -f ./.env ]; then
    TOKEN=""
    # Tìm token từ cấu hình cũ trên máy nếu có
    for candidate in \
        "$HOME/webkmt/docker/docker-compose.yml" \
        "$HOME/BTL_Web_DuongThiAnhPhuong_K235480105056/.env" \
        "$HOME/BTL_WEB_DuongThiAnhPhuong_K235480106056/.env" \
        "$HOME/BTL_Web_DuongThiAnhPhuong_K235480106056/.env"; do
        if [ -f "$candidate" ]; then
            TOKEN=$(grep -oE 'eyJ[A-Za-z0-9+/=_-]+' "$candidate" | head -n 1 || true)
            [ -n "$TOKEN" ] && break
        fi
    done

    if [ -z "$TOKEN" ]; then
        echo ""
        echo "Chưa tìm thấy tệp .env chứa CLOUDFLARE_TUNNEL_TOKEN."
        read -r -p "Dán Cloudflare Tunnel Token (hoặc nhấn Ctrl+C để tự tạo .env): " TOKEN
    fi

    if [ -z "$TOKEN" ]; then
        echo "LỖI: Token không được để trống. Hãy sao chép .env.example thành .env và điền CLOUDFLARE_TUNNEL_TOKEN."
        exit 1
    fi

    cat > ./.env <<EOF
MYSQL_ROOT_PASSWORD=root123456
MYSQL_DATABASE=web_k235480106056
MYSQL_USER=phuongkmt
MYSQL_PASSWORD=web123456
CLOUDFLARE_TUNNEL_TOKEN=${TOKEN}
EOF
    echo "Đã khởi tạo tệp .env thành công."
fi

echo "=== [3/5] Giải phóng container cũ tránh xung đột cổng 80, 1880, 8080 ==="
OLD_CONTAINERS=$(docker ps -aq || true)
if [ -n "$OLD_CONTAINERS" ]; then
    docker rm -f $OLD_CONTAINERS >/dev/null 2>&1 || true
fi

echo "=== [4/5] Khởi chạy đồng thời 05 dịch vụ Docker Compose ==="
docker compose up -d

echo "=== [5/5] Kiểm tra trạng thái hệ thống & cú pháp Nginx ==="
docker compose ps
docker compose exec nginx nginx -t

VM_IP=$(hostname -I | awk '{print $1}')
echo ""
echo "================================================================"
echo " HỆ THỐNG ĐÃ CHẠY THÀNH CÔNG! MỞ TRÊN TRÌNH DUYỆT WINDOWS:"
echo "  1. Website 1  : https://web1.phuongkmt.id.vn"
echo "  2. Website 2  : https://web2.phuongkmt.id.vn"
echo "  3. API JSON   : https://web1.phuongkmt.id.vn/api/bang-diem"
echo "  4. Node-RED   : http://${VM_IP}:1880"
echo "  5. phpMyAdmin : http://${VM_IP}:8080  (User: phuongkmt / Pass: web123456)"
echo "================================================================"
