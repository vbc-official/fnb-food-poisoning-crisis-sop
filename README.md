# Quy trình lưu mẫu thức ăn 24h và xử lý khủng hoảng sự cố vệ sinh ATTP

> **Nhóm chuyên môn:** F&B, Nhà hàng, Khách sạn & Du lịch | **Kho độc lập:** `vbc-official/fnb-food-poisoning-crisis-sop` | **Giấy phép:** MIT

Thiết lập quy trình lưu mẫu thức ăn 24 giờ và kiểm thực 3 bước đúng chuẩn Bộ Y tế, đồng thời xây dựng kịch bản ứng phó khẩn cấp khi xảy ra nghi ngờ ngộ độc thực phẩm để bảo vệ sức khỏe khách hàng và uy tín thương hiệu.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Quy trình lưu mẫu thức ăn 24h và xử lý khủng hoảng sự cố vệ sinh ATTP** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Vận hành nhà hàng tiệc cưới, bếp ăn tập thể, dịch vụ suất ăn, khách sạn hoặc quán ăn quy mô lớn cần tuân thủ chế độ kiểm thực 3 bước và lưu mẫu 24h.
- Khách hàng phản ánh bị đau bụng, nôn mửa, tiêu chảy sau khi dùng bữa tại quán hoặc đăng bài tố cáo trên mạng xã hội.
- Cần diễn tập quy trình xử lý sự cố ATTP cho đội ngũ quản lý, bếp trưởng và bộ phận truyền thông.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `fnb-food-poisoning-crisis-sop` để thực hiện: Quy trình lưu mẫu thức ăn 24h và xử lý khủng hoảng sự cố vệ sinh ATTP."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Quy trình lưu mẫu thức ăn 24h và xử lý khủng hoảng sự cố vệ sinh ATTP."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Quy trình lưu mẫu thức ăn 24h và xử lý khủng hoảng sự cố vệ sinh ATTP."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Quyết định 1246/QĐ-BYT ngày 31/03/2017 của Bộ Y tế ban hành Hướng dẫn thực hiện chế độ kiểm thực ba bước và lưu mẫu thức ăn đối với cơ sở kinh doanh dịch vụ ăn uống.
- Luật An toàn thực phẩm 55/2010/QH12 (Điều 53 về xử lý sự cố an toàn thực phẩm).
- Nghị định 115/2018/NĐ-CP và Bộ luật Hình sự 2015 (sửa đổi 2017) về trách nhiệm khi để xảy ra ngộ độc thực phẩm.

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Loại hình & quy mô phục vụ** | Số lượng suất ăn phục vụ mỗi bữa, hình thức phục vụ (alacarte, buffet, tiệc cưới, suất ăn công nghiệp). |
| **Trang thiết bị lưu mẫu** | Tủ mát chuyên dụng lưu mẫu (0-5 độ C), dụng cụ lấy mẫu vô trùng, hộp/túi lưu mẫu có nắp đậy kín và tem niêm phong. |
| **Danh sách đầu mối khẩn cấp** | Số điện thoại cấp cứu y tế (115), cơ quan y tế/ATTP địa phương, luật sư và người phát ngôn chính thức. |
| **Hồ sơ nguồn gốc lô hàng** | Hóa đơn nhập hàng, chứng từ kiểm dịch và sổ kiểm thực 3 bước tại thời điểm xảy ra sự cố. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Loại hình & quy mô phục vụ": "<Số lượng suất ăn phục vụ mỗi bữa, hình thức phục>",
  "Trang thiết bị lưu mẫu": "<Tủ mát chuyên dụng lưu mẫu (0-5 độ C), dụng cụ l>",
  "Danh sách đầu mối khẩn cấp": "<Số điện thoại cấp cứu y tế (115), cơ quan y tế/A>",
  "Hồ sơ nguồn gốc lô hàng": "<Hóa đơn nhập hàng, chứng từ kiểm dịch và sổ kiểm>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Thực hiện nghiêm ngặt chế độ Kiểm thực 3 bước hằng ngày
  - Bước 1 (Trước khi chế biến): Kiểm tra cảm quan, hạn sử dụng, hóa đơn chứng từ nguyên liệu đầu vào và ghi sổ.
  - Bước 2 (Trong quá trình chế biến) & Bước 3 (Trước khi ăn): Kiểm tra vệ sinh dụng cụ, nhiệt độ nấu chín, điều kiện bảo quản thành phẩm và ghi đầy đủ vào sổ kiểm thực 3 bước.

### Bước 2: Chuẩn hóa quy trình Lấy mẫu và Lưu mẫu thức ăn 24 giờ
  - Lấy mẫu toàn bộ các món ăn trước khi phục vụ (tối thiểu 100g với thức ăn đặc/rau quả, 150ml với thức ăn lỏng/canh/nước dùng) bằng dụng cụ sạch riêng biệt cho từng món.
  - Niêm phong hộp mẫu, dán nhãn ghi rõ Tên món, Thời gian lấy mẫu (giờ, ngày), Người lấy mẫu và bảo quản trong tủ chuyên dụng ở 2 đến 8 độ C tối thiểu 24 giờ trước khi hủy.

### Bước 3: Kích hoạt phản ứng khẩn cấp trong 1 giờ đầu khi có nghi ngờ ngộ độc
  - Ưu tiên số 1 là hỗ trợ y tế: Đưa khách hàng đi cấp cứu ngay lập tức nếu đang ở quán hoặc cử đại diện thăm hỏi, chi trả viện phí ban đầu thể hiện thiện chí và trách nhiệm.
  - Phong tỏa ngay lập tức lô thực phẩm nghi ngờ, giữ nguyên hiện trạng tủ lưu mẫu 24h và toàn bộ sổ sách kiểm thực, hóa đơn nhập hàng để phục vụ điều tra.

### Bước 4: Phối hợp cơ quan chức năng và điều tra nguyên nhân gốc rễ
  - Khai báo trung thực với cơ quan y tế/ATTP địa phương theo quy định khi có từ 2 người trở lên nghi ngộ độc cùng một bữa ăn.
  - Bàn giao mẫu lưu 24h cho cơ quan chuyên môn xét nghiệm để xác định chính xác tác nhân (vi sinh vật, hóa chất, độc tố tự nhiên hay dị ứng cá nhân).

### Bước 5: Quản trị truyền thông khủng hoảng và khắc phục sau sự cố
  - Chỉ định duy nhất 1 người phát ngôn chính thức; tuyệt đối không tranh cãi, đổ lỗi cho khách hàng trên mạng xã hội khi chưa có kết luận xét nghiệm.
  - Công bố minh bạch kết quả kiểm tra, phương án bồi thường/khắc phục và tổng vệ sinh, rà soát lại toàn bộ nhà cung cấp.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Định lượng mẫu lưu bắt buộc (QĐ 1246/QĐ-BYT): Tối thiểu 100 gram đối với thức ăn đặc, đồ ăn chế biến; tối thiểu 150 ml đối với thức ăn lỏng, canh, nước chấm.
- Thời gian lưu mẫu tối thiểu: 24 giờ kể từ khi bắt đầu phục vụ bữa ăn; nhiệt độ tủ lưu mẫu duy trì từ 2 độ C đến 8 độ C.
- Nguyên tắc 3 bước trong khủng hoảng: Cứu người và chăm sóc khách trước -> Giữ nguyên mẫu lưu và phối hợp xét nghiệm -> Truyền thông minh bạch, nhất quán.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Lưu mẫu đối phó bằng cách bỏ chung nhiều món vào 1 hộp hoặc lấy mẫu sau khi khách đã ăn thừa, làm sai lệch kết quả xét nghiệm.
- [!] Hoảng loạn tiêu hủy mẫu lưu hoặc sửa chữa sổ sách khi nghe tin khách nhập viện, dẫn đến vi phạm pháp luật nghiêm trọng và mất bằng chứng tự bảo vệ.
- [!] Nhân viên cấp dưới tự ý bình luận cãi nhau với khách trên Facebook/TikTok làm bùng phát khủng hoảng truyền thông.

### Checklist đầu ra bắt buộc
- [ ] Bộ mẫu Sổ kiểm thực 3 bước và Sổ theo dõi lưu mẫu thức ăn 24h đúng chuẩn Quyết định 1246/QĐ-BYT.
- [ ] Quy trình thao tác chuẩn (SOP) lấy mẫu, niêm phong và hủy mẫu hằng ngày.
- [ ] Kịch bản ứng phó khẩn cấp (Crisis Playbook) phân công rõ vai trò Quản lý, Bếp trưởng, CSKH và Pháp chế trong 24h đầu.
- [ ] Mẫu thông cáo báo chí / phản hồi chính thức khi xảy ra sự cố nghi ngờ ATTP.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/fnb-food-poisoning-crisis-sop.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\fnb-food-poisoning-crisis-sop` (Windows) hoặc `~/.gemini/config/plugins/fnb-food-poisoning-crisis-sop` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/fnb-food-poisoning-crisis-sop/` vào `.agents/skills/fnb-food-poisoning-crisis-sop` hoặc `.claude/skills/fnb-food-poisoning-crisis-sop`.

### Cấu trúc tệp trong Repository
```text
fnb-food-poisoning-crisis-sop/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/fnb-food-poisoning-crisis-sop/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
