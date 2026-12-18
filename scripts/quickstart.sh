#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="309"
SKILL_SLUG="fnb-food-poisoning-crisis-sop"
REPO_URL="https://github.com/vbc-official/fnb-food-poisoning-crisis-sop.git"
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
  printf '  - %s: %s\n' "Loại hình & quy mô phục vụ" "Số lượng suất ăn phục vụ mỗi bữa, hình thức phục vụ (alacarte, buffet, tiệc cưới, suất ăn công nghiệp)."
  printf '  - %s: %s\n' "Trang thiết bị lưu mẫu" "Tủ mát chuyên dụng lưu mẫu (0-5 độ C), dụng cụ lấy mẫu vô trùng, hộp/túi lưu mẫu có nắp đậy kín và tem niêm phong."
  printf '  - %s: %s\n' "Danh sách đầu mối khẩn cấp" "Số điện thoại cấp cứu y tế (115), cơ quan y tế/ATTP địa phương, luật sư và người phát ngôn chính thức."
  printf '  - %s: %s\n' "Hồ sơ nguồn gốc lô hàng" "Hóa đơn nhập hàng, chứng từ kiểm dịch và sổ kiểm thực 3 bước tại thời điểm xảy ra sự cố."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bộ mẫu Sổ kiểm thực 3 bước và Sổ theo dõi lưu mẫu thức ăn 24h đúng chuẩn Quyết định 1246/QĐ-BYT."
  printf '%s\n' "2. [ ] Quy trình thao tác chuẩn (SOP) lấy mẫu, niêm phong và hủy mẫu hằng ngày."
  printf '%s\n' "3. [ ] Kịch bản ứng phó khẩn cấp (Crisis Playbook) phân công rõ vai trò Quản lý, Bếp trưởng, CSKH và Pháp chế trong 24h đầu."
  printf '%s\n' "4. [ ] Mẫu thông cáo báo chí / phản hồi chính thức khi xảy ra sự cố nghi ngờ ATTP."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Thực hiện nghiêm ngặt chế độ Kiểm thực 3 bước hằng ngày"
  printf '   - %s\n' "Bước 1 (Trước khi chế biến): Kiểm tra cảm quan, hạn sử dụng, hóa đơn chứng từ nguyên liệu đầu vào và ghi sổ."
  printf '   - %s\n' "Bước 2 (Trong quá trình chế biến) & Bước 3 (Trước khi ăn): Kiểm tra vệ sinh dụng cụ, nhiệt độ nấu chín, điều kiện bảo quản thành phẩm và ghi đầy đủ vào sổ kiểm thực 3 bước."
  printf '%s\n' "2. Chuẩn hóa quy trình Lấy mẫu và Lưu mẫu thức ăn 24 giờ"
  printf '   - %s\n' "Lấy mẫu toàn bộ các món ăn trước khi phục vụ (tối thiểu 100g với thức ăn đặc/rau quả, 150ml với thức ăn lỏng/canh/nước dùng) bằng dụng cụ sạch riêng biệt cho từng món."
  printf '   - %s\n' "Niêm phong hộp mẫu, dán nhãn ghi rõ Tên món, Thời gian lấy mẫu (giờ, ngày), Người lấy mẫu và bảo quản trong tủ chuyên dụng ở 2 đến 8 độ C tối thiểu 24 giờ trước khi hủy."
  printf '%s\n' "3. Kích hoạt phản ứng khẩn cấp trong 1 giờ đầu khi có nghi ngờ ngộ độc"
  printf '   - %s\n' "Ưu tiên số 1 là hỗ trợ y tế: Đưa khách hàng đi cấp cứu ngay lập tức nếu đang ở quán hoặc cử đại diện thăm hỏi, chi trả viện phí ban đầu thể hiện thiện chí và trách nhiệm."
  printf '   - %s\n' "Phong tỏa ngay lập tức lô thực phẩm nghi ngờ, giữ nguyên hiện trạng tủ lưu mẫu 24h và toàn bộ sổ sách kiểm thực, hóa đơn nhập hàng để phục vụ điều tra."
  printf '%s\n' "4. Phối hợp cơ quan chức năng và điều tra nguyên nhân gốc rễ"
  printf '   - %s\n' "Khai báo trung thực với cơ quan y tế/ATTP địa phương theo quy định khi có từ 2 người trở lên nghi ngộ độc cùng một bữa ăn."
  printf '   - %s\n' "Bàn giao mẫu lưu 24h cho cơ quan chuyên môn xét nghiệm để xác định chính xác tác nhân (vi sinh vật, hóa chất, độc tố tự nhiên hay dị ứng cá nhân)."
  printf '%s\n' "5. Quản trị truyền thông khủng hoảng và khắc phục sau sự cố"
  printf '   - %s\n' "Chỉ định duy nhất 1 người phát ngôn chính thức; tuyệt đối không tranh cãi, đổ lỗi cho khách hàng trên mạng xã hội khi chưa có kết luận xét nghiệm."
  printf '   - %s\n' "Công bố minh bạch kết quả kiểm tra, phương án bồi thường/khắc phục và tổng vệ sinh, rà soát lại toàn bộ nhà cung cấp."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Định lượng mẫu lưu bắt buộc (QĐ 1246/QĐ-BYT): Tối thiểu 100 gram đối với thức ăn đặc, đồ ăn chế biến; tối thiểu 150 ml đối với thức ăn lỏng, canh, nước chấm."
  printf '  * %s\n' "Thời gian lưu mẫu tối thiểu: 24 giờ kể từ khi bắt đầu phục vụ bữa ăn; nhiệt độ tủ lưu mẫu duy trì từ 2 độ C đến 8 độ C."
  printf '  * %s\n' "Nguyên tắc 3 bước trong khủng hoảng: Cứu người và chăm sóc khách trước -> Giữ nguyên mẫu lưu và phối hợp xét nghiệm -> Truyền thông minh bạch, nhất quán."
    ;;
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
