#!/bin/bash

# NFS 서버 설치 및 설정 스크립트 (Ubuntu)

set -e

EXPORT_DIR="/srv/nfs_share"
CLIENT_NETWORK="192.168.1.0/24"  # 수정 가능
EXPORTS_FILE="/etc/exports"

echo "📦 NFS 서버 패키지 설치 중..."
sudo apt update
sudo apt install -y nfs-kernel-server

echo "📁 공유 디렉토리 생성: $EXPORT_DIR"
sudo mkdir -p "$EXPORT_DIR"
sudo chown nobody:nogroup "$EXPORT_DIR"
sudo chmod 755 "$EXPORT_DIR"

echo "📄 /etc/exports에 공유 설정 추가..."
EXPORT_LINE="$EXPORT_DIR $CLIENT_NETWORK(rw,sync,no_subtree_check)"

# 중복 방지
if ! grep -Fxq "$EXPORT_LINE" "$EXPORTS_FILE"; then
    echo "$EXPORT_LINE" | sudo tee -a "$EXPORTS_FILE" > /dev/null
else
    echo "⚠️ 이미 exports에 해당 항목이 존재합니다."
fi

echo "🔄 NFS 서비스 재시작 중..."
sudo exportfs -ra
sudo systemctl restart nfs-kernel-server

echo "✅ NFS 서버 설정 완료!"
echo "👉 공유 디렉토리: $EXPORT_DIR"
echo "👉 접근 허용: $CLIENT_NETWORK"
