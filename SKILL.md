---
name: ent-legal-representative-change
description: >-
  Kích hoạt khi: Doanh nghiệp thay đổi Giám đốc/Tổng giám đốc hoặc Chủ tịch là Người đại diện theo pháp luật. Hướng dẫn thủ tục thay đổi, bổ sung hoặc giảm số lượng Người đại diện theo pháp luật của Công ty TNHH và Công ty Cổ phần, kèm quy trình bàn giao con dấu, chữ ký số và tài khoản ngân hàng. Đầu ra: Nghị quyết/Quyết định và Biên bản họp thay đổi Người đại diện theo pháp luật.
---

# Thay đổi Người đại diện theo pháp luật doanh nghiệp

> **Nhóm chuyên môn:** Pháp lý Doanh nghiệp & Đăng ký Kinh doanh | **Repository:** `vbc-official/ent-legal-representative-change`

## 1. Khi nào kích hoạt
- Doanh nghiệp thay đổi Giám đốc/Tổng giám đốc hoặc Chủ tịch là Người đại diện theo pháp luật.
- Doanh nghiệp muốn bổ sung thêm Người đại diện theo pháp luật thứ hai trở lên (hoặc giảm bớt).
- Cần xử lý trường hợp chuyển giao thẩm quyền ký kết hợp đồng, ngân hàng và thuế khi đổi người đại diện.

## 2. Căn cứ pháp lý & Chuẩn nghiệp vụ
- Luật Doanh nghiệp số 59/2020/QH14 (Điều 12 và Điều 13 về Người đại diện theo pháp luật của doanh nghiệp).
- Nghị định hướng dẫn về đăng ký doanh nghiệp hiện hành.
- Quy định của Ngân hàng Nhà nước và cơ quan thuế về cập nhật thông tin chủ tài khoản và người đại diện.

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 3. Dữ liệu đầu vào cần thu thập
| Thông tin cần có | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Thông tin Người đại diện cũ & mới** | Họ tên, chức danh, số CCCD/Hộ chiếu, địa chỉ thường trú và địa chỉ liên lạc của người mới. |
| **Số lượng và phân công quyền hạn** | Thay thế 1-1 hay tăng/giảm số lượng người đại diện; quyền và nghĩa vụ cụ thể của từng người trong Điều lệ. |
| **Tình trạng thuế & Cư trú** | Xác nhận người mới không thuộc diện bị cấm quản lý doanh nghiệp và có ít nhất 01 người đại diện cư trú tại Việt Nam. |
| **Hồ sơ công ty hiện tại** | Giấy chứng nhận ĐKDN và Điều lệ công ty hiện hành. |

## 4. Quy trình thực hiện từng bước
### Bước 1: Kiểm tra điều kiện người đại diện mới và nội dung Điều lệ
  - Xác minh người đại diện mới đủ năng lực hành vi dân sự và không thuộc các trường hợp bị cấm tại khoản 2 Điều 17 Luật Doanh nghiệp.
  - Kiểm tra Điều lệ công ty xem chức danh của người đại diện mới có cần sửa đổi Điều lệ hay không (đặc biệt khi tăng/giảm số lượng người đại diện).

### Bước 2: Ban hành Quyết định nội bộ và sửa đổi Điều lệ (nếu cần)
  - Tổ chức họp và ban hành Nghị quyết/Quyết định của Chủ sở hữu / HĐTV / HĐQT hoặc ĐHĐCĐ (nếu việc thay đổi làm thay đổi nội dung Điều lệ).
  - Lập Thông báo thay đổi Người đại diện theo pháp luật theo mẫu quy định.

### Bước 3: Nộp hồ sơ tại Phòng Đăng ký kinh doanh
  - Lưu ý người ký Thông báo thay đổi Người đại diện theo pháp luật phải đúng thẩm quyền theo quy định (Chủ tịch HĐTV/Chủ tịch HĐQT/Chủ sở hữu, trừ trường hợp đặc biệt).
  - Nộp hồ sơ trực tuyến trong vòng 10 ngày kể từ ngày có quyết định thay đổi và nhận Giấy chứng nhận ĐKDN mới.

### Bước 4: Bàn giao tài sản, hồ sơ và con dấu
  - Lập Biên bản bàn giao công việc, hồ sơ pháp lý, chứng từ kế toán, con dấu công ty và USB Token chữ ký số giữa người cũ và người mới.
  - Thực hiện quyết toán thuế TNCN hoặc thanh lý hợp đồng lao động với người đại diện cũ (nếu người cũ nghỉ việc).

### Bước 5: Cập nhật thông tin tại Ngân hàng, Thuế và Đối tác
  - Ra ngân hàng làm thủ tục thay đổi chủ tài khoản, mẫu chữ ký và quyền duyệt lệnh thanh toán online.
  - Kiểm tra đồng bộ thông tin người đại diện trên hệ thống Thuế điện tử (eTax), BHXH và thông báo cho các đối tác đang có hợp đồng dài hạn.

## 5. Công thức & Quy tắc kiểm soát
- Điều kiện cư trú bắt buộc: Doanh nghiệp phải bảo đảm luôn có ít nhất một người đại diện theo pháp luật cư trú tại Việt Nam.
- Thẩm quyền ký Thông báo thay đổi: Chủ tịch HĐTV (TNHH 2TV), Chủ sở hữu hoặc Chủ tịch công ty/HĐTV (TNHH 1TV), Chủ tịch HĐQT (CTCP) hoặc người thay thế hợp pháp nếu các chức danh trên vắng mặt/từ chối.
- Thời hạn thông báo: Trong vòng 10 ngày kể từ ngày có thay đổi.

## 6. Lỗi thường gặp & Checklist nghiệm thu
### Lỗi thực tế cần tránh
- [!] Để người đại diện mới tự ký Thông báo thay đổi trong khi quy định bắt buộc Chủ tịch HĐTV/Chủ tịch HĐQT ký (trừ trường hợp đồng thời là một người hoặc người cũ vắng mặt bất khả kháng).
- [!] Thay đổi người đại diện trên ĐKKD nhưng quên ra ngân hàng đổi mẫu chữ ký chủ tài khoản, khiến công ty bị kẹt giao dịch chuyển tiền.
- [!] Không lập Biên bản bàn giao con dấu, chứng từ và trách nhiệm giai đoạn cũ - mới dẫn đến tranh chấp pháp lý về sau.

### Checklist đầu ra bắt buộc
- [ ] Nghị quyết/Quyết định và Biên bản họp thay đổi Người đại diện theo pháp luật.
- [ ] Thông báo thay đổi Người đại diện theo pháp luật đúng thẩm quyền ký.
- [ ] Mẫu Biên bản bàn giao công việc, con dấu, chữ ký số và hồ sơ pháp lý.
- [ ] Checklist cập nhật Ngân hàng, eTax, BHXH và đối tác.
