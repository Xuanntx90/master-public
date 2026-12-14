#!/bin/bash
# ==========================================
# MASTER SETUP LAUNCHER (Public Repo)
# Xuan Nguyen - Chỉ A có mật khẩu: Xuan3690@123SVip
# Tải nội dung từ private repo: Xuanntx90/master-setup
# ==========================================

set -e

GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

MASTER_PASS="Xuan3690@123SVip"
PRIVATE_REPO="git@github.com:Xuanntx90/master-setup.git"  # Private repo
WORK_DIR="/tmp/master-setup-$(date +%s)"

clear
echo -e "${BLUE}╔══════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║           XUAN NGUYEN - MASTER SETUP LAUNCHER                ║${NC}"
echo -e "${BLUE}╚══════════════════════════════════════════════════════════════╝${NC}"
echo ""

# Xác thực mật khẩu A
read -s -p "🔑 Nhập Master Password: " INPUT_PASS
echo ""
if [ "$INPUT_PASS" != "$MASTER_PASS" ]; then
    echo -e "${RED}❌ Sai mật khẩu! Truy cập bị từ chối.${NC}"
    exit 1
fi
echo -e "${GREEN}✅ Xác thực thành công! Chào Boss Xuan Nguyen.${NC}"
echo ""

# Clone private repo (cần SSH key hoặc PAT đã config sẵn trên VPS)
echo -e "${BLUE}📥 Đang tải bộ công cụ từ private repo...${NC}"
mkdir -p "$WORK_DIR"
cd "$WORK_DIR"

# Thử clone với SSH trước (nếu có key), fallback PAT
# Tắt host key checking để không hỏi xác nhận fingerprint
GIT_SSH_COMMAND="ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null"

if GIT_SSH_COMMAND="$GIT_SSH_COMMAND" git clone "$PRIVATE_REPO" . 2>/dev/null; then
    echo -e "${GREEN}✅ Clone thành công (SSH)${NC}"
elif [ -n "$GITHUB_PAT" ]; then
    git clone "https://$GITHUB_PAT@github.com/Xuanntx90/master-setup.git" . 2>/dev/null
    echo -e "${GREEN}✅ Clone thành công (PAT)${NC}"
else
    echo -e "${YELLOW}⚠️  Cần xác thực để clone private repo.${NC}"
    echo "Chọn cách xác thực:"
    echo "1. SSH Key (đã add vào GitHub Xuanntx90)"
    echo "2. Personal Access Token (PAT)"
    read -p "Chọn [1-2]: " auth_choice
    case $auth_choice in
        1)
            GIT_SSH_COMMAND="$GIT_SSH_COMMAND" git clone "$PRIVATE_REPO" . || { echo -e "${RED}❌ Clone thất bại! Kiểm tra SSH key.${NC}"; exit 1; }
            ;;
        2)
            read -s -p "Nhập PAT (ghp_xxx): " PAT; echo
            git clone "https://$PAT@github.com/Xuanntx90/master-setup.git" . || { echo -e "${RED}❌ Clone thất bại! Kiểm tra PAT.${NC}"; exit 1; }
            ;;
        *)
            echo "Lựa chọn không hợp lệ"; exit 1
            ;;
    esac
fi

# Chạy menu chính từ private repo
if [ -f "./run.sh" ]; then
    chmod +x ./run.sh
    exec ./run.sh  # Replace current process với menu chính
else
    echo -e "${RED}❌ Không tìm thấy run.sh trong private repo!${NC}"
    exit 1
fi
