#!/bin/bash
# ==========================================
# MASTER SETUP LAUNCHER (Public Repo)
# Xuan Nguyen - Chỉ A có mật khẩu: Xuan3690@123SVip
# Tải nội dung từ PUBLIC repo: Xuanntx90/master-setup
# ==========================================

set -e

GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

MASTER_PASS="Xuan3690@123SVip"
PUBLIC_REPO="https://github.com/Xuanntx90/master-setup.git"  # PUBLIC repo
WORK_DIR="/tmp/master-setup-$(date +%s)"

clear
echo -e "${BLUE}╔══════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║           XUAN NGUYEN - MASTER SETUP LAUNCHER                ║${NC}"
echo -e "${BLUE}╚══════════════════════════════════════════════════════════════╝${NC}"
echo ""

# Xác thực mật khẩu A (1 lần duy nhất)
read -s -p "🔑 Nhập Master Password: " INPUT_PASS
echo ""
if [ "$INPUT_PASS" != "$MASTER_PASS" ]; then
    echo -e "${RED}❌ Sai mật khẩu! Truy cập bị từ chối.${NC}"
    exit 1
fi
echo -e "${GREEN}✅ Xác thực thành công! Chào Boss Xuan Nguyen.${NC}"
echo ""

# Clone PUBLIC repo - KHÔNG CẦN SSH KEY, KHÔNG CẦN PAT
echo -e "${BLUE}📥 Đang tải bộ công cụ...${NC}"
mkdir -p "$WORK_DIR"
cd "$WORK_DIR"

git clone "$PUBLIC_REPO" . 2>/dev/null || {
    echo -e "${RED}❌ Clone thất bại! Kiểm tra mạng.${NC}"
    exit 1
}

echo -e "${GREEN}✅ Tải thành công!${NC}"
echo ""

# Chạy menu chính
if [ -f "./run.sh" ]; then
    chmod +x ./run.sh
    exec ./run.sh
else
    echo -e "${RED}❌ Không tìm thấy run.sh trong repo!${NC}"
    exit 1
fi
