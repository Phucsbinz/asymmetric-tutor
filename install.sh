#!/usr/bin/env sh
# Cài đặt hoặc cập nhật cục bộ skill asymmetric-tutor vào thư mục môn học (KHÔNG cài global).
# Cách dùng:
#   sh install.sh [thu_muc_mon_hoc] [antigravity|claude|cursor|all]
# Hoặc chạy trực tiếp từ GitHub:
#   curl -fsSL https://raw.githubusercontent.com/Phucsbinz/asymmetric-tutor/main/install.sh | sh

set -eu

TARGET_DIR="${1:-$(pwd)}"
AGENT="${2:-antigravity}"
REPO_URL="https://github.com/Phucsbinz/asymmetric-tutor.git"

if ! command -v git >/dev/null 2>&1; then
  echo "Lỗi: Không tìm thấy git. Hãy cài Git trước." >&2
  exit 1
fi

mkdir -p "$TARGET_DIR"
TARGET_DIR="$(cd "$TARGET_DIR" && pwd)"

install_one() {
  name="$1"
  subpath="$2"
  dest="$TARGET_DIR/$subpath"

  mkdir -p "$(dirname "$dest")"
  if [ -d "$dest/.git" ]; then
    echo "[$name] Đang đồng bộ bản mới nhất tại: $dest"
    git -C "$dest" pull --ff-only
  elif [ -e "$dest" ]; then
    echo "[$name] Lỗi: Thư mục đã tồn tại nhưng không phải repo Git: $dest" >&2
    exit 1
  else
    echo "[$name] Đang tải skill cục bộ vào: $dest"
    git clone "$REPO_URL" "$dest"
  fi

  if [ ! -f "$dest/SKILL.md" ]; then
    echo "[$name] Lỗi: Không tìm thấy SKILL.md tại $dest" >&2
    exit 1
  fi
  echo "[$name] Sẵn sàng! Skill cục bộ: $dest"
}

case "$AGENT" in
  antigravity)
    install_one "antigravity" ".agents/skills/asymmetric-tutor"
    ;;
  claude)
    install_one "claude" ".claude/skills/asymmetric-tutor"
    ;;
  cursor)
    install_one "cursor" ".cursor/skills/asymmetric-tutor"
    ;;
  all)
    install_one "antigravity" ".agents/skills/asymmetric-tutor"
    install_one "claude" ".claude/skills/asymmetric-tutor"
    install_one "cursor" ".cursor/skills/asymmetric-tutor"
    ;;
  *)
    echo "Agent không hợp lệ: $AGENT (chọn: antigravity | claude | cursor | all)" >&2
    exit 1
    ;;
esac

echo ""
echo "Hoàn tất cài cục bộ trong: $TARGET_DIR"
echo "Tiến độ & sổ tay môn này sẽ tự lưu cục bộ tại: $TARGET_DIR/LEARNING_STATE.md và LEARNING_NOTES.md"
