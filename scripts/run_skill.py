#!/usr/bin/env python3
"""Python runner and input validator for fnb-food-poisoning-crisis-sop."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "309",
  "slug": "fnb-food-poisoning-crisis-sop",
  "title": "Quy trình lưu mẫu thức ăn 24h và xử lý khủng hoảng sự cố vệ sinh ATTP",
  "description": "Thiết lập quy trình lưu mẫu thức ăn 24 giờ và kiểm thực 3 bước đúng chuẩn Bộ Y tế, đồng thời xây dựng kịch bản ứng phó khẩn cấp khi xảy ra nghi ngờ ngộ độc thực phẩm để bảo vệ sức khỏe khách hàng và uy tín thương hiệu.",
  "category": "F&B, Nhà hàng, Khách sạn & Du lịch",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Loại hình & quy mô phục vụ",
      "detail": "Số lượng suất ăn phục vụ mỗi bữa, hình thức phục vụ (alacarte, buffet, tiệc cưới, suất ăn công nghiệp)."
    },
    {
      "field": "Trang thiết bị lưu mẫu",
      "detail": "Tủ mát chuyên dụng lưu mẫu (0-5 độ C), dụng cụ lấy mẫu vô trùng, hộp/túi lưu mẫu có nắp đậy kín và tem niêm phong."
    },
    {
      "field": "Danh sách đầu mối khẩn cấp",
      "detail": "Số điện thoại cấp cứu y tế (115), cơ quan y tế/ATTP địa phương, luật sư và người phát ngôn chính thức."
    },
    {
      "field": "Hồ sơ nguồn gốc lô hàng",
      "detail": "Hóa đơn nhập hàng, chứng từ kiểm dịch và sổ kiểm thực 3 bước tại thời điểm xảy ra sự cố."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Thực hiện nghiêm ngặt chế độ Kiểm thực 3 bước hằng ngày",
      "actions": [
        "Bước 1 (Trước khi chế biến): Kiểm tra cảm quan, hạn sử dụng, hóa đơn chứng từ nguyên liệu đầu vào và ghi sổ.",
        "Bước 2 (Trong quá trình chế biến) & Bước 3 (Trước khi ăn): Kiểm tra vệ sinh dụng cụ, nhiệt độ nấu chín, điều kiện bảo quản thành phẩm và ghi đầy đủ vào sổ kiểm thực 3 bước."
      ]
    },
    {
      "stepTitle": "Chuẩn hóa quy trình Lấy mẫu và Lưu mẫu thức ăn 24 giờ",
      "actions": [
        "Lấy mẫu toàn bộ các món ăn trước khi phục vụ (tối thiểu 100g với thức ăn đặc/rau quả, 150ml với thức ăn lỏng/canh/nước dùng) bằng dụng cụ sạch riêng biệt cho từng món.",
        "Niêm phong hộp mẫu, dán nhãn ghi rõ Tên món, Thời gian lấy mẫu (giờ, ngày), Người lấy mẫu và bảo quản trong tủ chuyên dụng ở 2 đến 8 độ C tối thiểu 24 giờ trước khi hủy."
      ]
    },
    {
      "stepTitle": "Kích hoạt phản ứng khẩn cấp trong 1 giờ đầu khi có nghi ngờ ngộ độc",
      "actions": [
        "Ưu tiên số 1 là hỗ trợ y tế: Đưa khách hàng đi cấp cứu ngay lập tức nếu đang ở quán hoặc cử đại diện thăm hỏi, chi trả viện phí ban đầu thể hiện thiện chí và trách nhiệm.",
        "Phong tỏa ngay lập tức lô thực phẩm nghi ngờ, giữ nguyên hiện trạng tủ lưu mẫu 24h và toàn bộ sổ sách kiểm thực, hóa đơn nhập hàng để phục vụ điều tra."
      ]
    },
    {
      "stepTitle": "Phối hợp cơ quan chức năng và điều tra nguyên nhân gốc rễ",
      "actions": [
        "Khai báo trung thực với cơ quan y tế/ATTP địa phương theo quy định khi có từ 2 người trở lên nghi ngộ độc cùng một bữa ăn.",
        "Bàn giao mẫu lưu 24h cho cơ quan chuyên môn xét nghiệm để xác định chính xác tác nhân (vi sinh vật, hóa chất, độc tố tự nhiên hay dị ứng cá nhân)."
      ]
    },
    {
      "stepTitle": "Quản trị truyền thông khủng hoảng và khắc phục sau sự cố",
      "actions": [
        "Chỉ định duy nhất 1 người phát ngôn chính thức; tuyệt đối không tranh cãi, đổ lỗi cho khách hàng trên mạng xã hội khi chưa có kết luận xét nghiệm.",
        "Công bố minh bạch kết quả kiểm tra, phương án bồi thường/khắc phục và tổng vệ sinh, rà soát lại toàn bộ nhà cung cấp."
      ]
    }
  ],
  "rules": [
    "Định lượng mẫu lưu bắt buộc (QĐ 1246/QĐ-BYT): Tối thiểu 100 gram đối với thức ăn đặc, đồ ăn chế biến; tối thiểu 150 ml đối với thức ăn lỏng, canh, nước chấm.",
    "Thời gian lưu mẫu tối thiểu: 24 giờ kể từ khi bắt đầu phục vụ bữa ăn; nhiệt độ tủ lưu mẫu duy trì từ 2 độ C đến 8 độ C.",
    "Nguyên tắc 3 bước trong khủng hoảng: Cứu người và chăm sóc khách trước -> Giữ nguyên mẫu lưu và phối hợp xét nghiệm -> Truyền thông minh bạch, nhất quán."
  ],
  "pitfalls": [
    "Lưu mẫu đối phó bằng cách bỏ chung nhiều món vào 1 hộp hoặc lấy mẫu sau khi khách đã ăn thừa, làm sai lệch kết quả xét nghiệm.",
    "Hoảng loạn tiêu hủy mẫu lưu hoặc sửa chữa sổ sách khi nghe tin khách nhập viện, dẫn đến vi phạm pháp luật nghiêm trọng và mất bằng chứng tự bảo vệ.",
    "Nhân viên cấp dưới tự ý bình luận cãi nhau với khách trên Facebook/TikTok làm bùng phát khủng hoảng truyền thông."
  ],
  "checklist": [
    "Bộ mẫu Sổ kiểm thực 3 bước và Sổ theo dõi lưu mẫu thức ăn 24h đúng chuẩn Quyết định 1246/QĐ-BYT.",
    "Quy trình thao tác chuẩn (SOP) lấy mẫu, niêm phong và hủy mẫu hằng ngày.",
    "Kịch bản ứng phó khẩn cấp (Crisis Playbook) phân công rõ vai trò Quản lý, Bếp trưởng, CSKH và Pháp chế trong 24h đầu.",
    "Mẫu thông cáo báo chí / phản hồi chính thức khi xảy ra sự cố nghi ngờ ATTP."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
