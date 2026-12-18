#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="010"
SKILL_SLUG="ent-legal-representative-change"
REPO_URL="https://github.com/vbc-official/ent-legal-representative-change.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Thông tin Người đại diện cũ & mới" "Họ tên, chức danh, số CCCD/Hộ chiếu, địa chỉ thường trú và địa chỉ liên lạc của người mới."
  printf '  - %s: %s\n' "Số lượng và phân công quyền hạn" "Thay thế 1-1 hay tăng/giảm số lượng người đại diện; quyền và nghĩa vụ cụ thể của từng người trong Điều lệ."
  printf '  - %s: %s\n' "Tình trạng thuế & Cư trú" "Xác nhận người mới không thuộc diện bị cấm quản lý doanh nghiệp và có ít nhất 01 người đại diện cư trú tại Việt Nam."
  printf '  - %s: %s\n' "Hồ sơ công ty hiện tại" "Giấy chứng nhận ĐKDN và Điều lệ công ty hiện hành."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Nghị quyết/Quyết định và Biên bản họp thay đổi Người đại diện theo pháp luật."
  printf '%s\n' "2. [ ] Thông báo thay đổi Người đại diện theo pháp luật đúng thẩm quyền ký."
  printf '%s\n' "3. [ ] Mẫu Biên bản bàn giao công việc, con dấu, chữ ký số và hồ sơ pháp lý."
  printf '%s\n' "4. [ ] Checklist cập nhật Ngân hàng, eTax, BHXH và đối tác."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
