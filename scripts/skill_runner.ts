import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
