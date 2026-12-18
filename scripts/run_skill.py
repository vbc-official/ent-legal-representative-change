#!/usr/bin/env python3
"""Python runner and input validator for ent-legal-representative-change."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "010",
  "slug": "ent-legal-representative-change",
  "title": "Thay đổi Người đại diện theo pháp luật doanh nghiệp",
  "description": "Hướng dẫn thủ tục thay đổi, bổ sung hoặc giảm số lượng Người đại diện theo pháp luật của Công ty TNHH và Công ty Cổ phần, kèm quy trình bàn giao con dấu, chữ ký số và tài khoản ngân hàng.",
  "category": "Pháp lý Doanh nghiệp & Đăng ký Kinh doanh",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Thông tin Người đại diện cũ & mới",
      "detail": "Họ tên, chức danh, số CCCD/Hộ chiếu, địa chỉ thường trú và địa chỉ liên lạc của người mới."
    },
    {
      "field": "Số lượng và phân công quyền hạn",
      "detail": "Thay thế 1-1 hay tăng/giảm số lượng người đại diện; quyền và nghĩa vụ cụ thể của từng người trong Điều lệ."
    },
    {
      "field": "Tình trạng thuế & Cư trú",
      "detail": "Xác nhận người mới không thuộc diện bị cấm quản lý doanh nghiệp và có ít nhất 01 người đại diện cư trú tại Việt Nam."
    },
    {
      "field": "Hồ sơ công ty hiện tại",
      "detail": "Giấy chứng nhận ĐKDN và Điều lệ công ty hiện hành."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kiểm tra điều kiện người đại diện mới và nội dung Điều lệ",
      "actions": [
        "Xác minh người đại diện mới đủ năng lực hành vi dân sự và không thuộc các trường hợp bị cấm tại khoản 2 Điều 17 Luật Doanh nghiệp.",
        "Kiểm tra Điều lệ công ty xem chức danh của người đại diện mới có cần sửa đổi Điều lệ hay không (đặc biệt khi tăng/giảm số lượng người đại diện)."
      ]
    },
    {
      "stepTitle": "Ban hành Quyết định nội bộ và sửa đổi Điều lệ (nếu cần)",
      "actions": [
        "Tổ chức họp và ban hành Nghị quyết/Quyết định của Chủ sở hữu / HĐTV / HĐQT hoặc ĐHĐCĐ (nếu việc thay đổi làm thay đổi nội dung Điều lệ).",
        "Lập Thông báo thay đổi Người đại diện theo pháp luật theo mẫu quy định."
      ]
    },
    {
      "stepTitle": "Nộp hồ sơ tại Phòng Đăng ký kinh doanh",
      "actions": [
        "Lưu ý người ký Thông báo thay đổi Người đại diện theo pháp luật phải đúng thẩm quyền theo quy định (Chủ tịch HĐTV/Chủ tịch HĐQT/Chủ sở hữu, trừ trường hợp đặc biệt).",
        "Nộp hồ sơ trực tuyến trong vòng 10 ngày kể từ ngày có quyết định thay đổi và nhận Giấy chứng nhận ĐKDN mới."
      ]
    },
    {
      "stepTitle": "Bàn giao tài sản, hồ sơ và con dấu",
      "actions": [
        "Lập Biên bản bàn giao công việc, hồ sơ pháp lý, chứng từ kế toán, con dấu công ty và USB Token chữ ký số giữa người cũ và người mới.",
        "Thực hiện quyết toán thuế TNCN hoặc thanh lý hợp đồng lao động với người đại diện cũ (nếu người cũ nghỉ việc)."
      ]
    },
    {
      "stepTitle": "Cập nhật thông tin tại Ngân hàng, Thuế và Đối tác",
      "actions": [
        "Ra ngân hàng làm thủ tục thay đổi chủ tài khoản, mẫu chữ ký và quyền duyệt lệnh thanh toán online.",
        "Kiểm tra đồng bộ thông tin người đại diện trên hệ thống Thuế điện tử (eTax), BHXH và thông báo cho các đối tác đang có hợp đồng dài hạn."
      ]
    }
  ],
  "rules": [
    "Điều kiện cư trú bắt buộc: Doanh nghiệp phải bảo đảm luôn có ít nhất một người đại diện theo pháp luật cư trú tại Việt Nam.",
    "Thẩm quyền ký Thông báo thay đổi: Chủ tịch HĐTV (TNHH 2TV), Chủ sở hữu hoặc Chủ tịch công ty/HĐTV (TNHH 1TV), Chủ tịch HĐQT (CTCP) hoặc người thay thế hợp pháp nếu các chức danh trên vắng mặt/từ chối.",
    "Thời hạn thông báo: Trong vòng 10 ngày kể từ ngày có thay đổi."
  ],
  "pitfalls": [
    "Để người đại diện mới tự ký Thông báo thay đổi trong khi quy định bắt buộc Chủ tịch HĐTV/Chủ tịch HĐQT ký (trừ trường hợp đồng thời là một người hoặc người cũ vắng mặt bất khả kháng).",
    "Thay đổi người đại diện trên ĐKKD nhưng quên ra ngân hàng đổi mẫu chữ ký chủ tài khoản, khiến công ty bị kẹt giao dịch chuyển tiền.",
    "Không lập Biên bản bàn giao con dấu, chứng từ và trách nhiệm giai đoạn cũ - mới dẫn đến tranh chấp pháp lý về sau."
  ],
  "checklist": [
    "Nghị quyết/Quyết định và Biên bản họp thay đổi Người đại diện theo pháp luật.",
    "Thông báo thay đổi Người đại diện theo pháp luật đúng thẩm quyền ký.",
    "Mẫu Biên bản bàn giao công việc, con dấu, chữ ký số và hồ sơ pháp lý.",
    "Checklist cập nhật Ngân hàng, eTax, BHXH và đối tác."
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
