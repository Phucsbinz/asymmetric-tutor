# Module 06: Bản Thiết Kế Dự Án Siêu Nhỏ & Thử Thách Thực Hành
*(Micro-Project Blueprint & Deliberate Practice Challenges)*

## Bản chất
Hiểu lý thuyết qua hỏi đáp mới chỉ đưa bạn tới **Level 3**. Để tạo ra **lợi thế bất cân xứng thực sự (Level 4–5)**, kiến thức phải bị ép qua **thực hành có chủ đích (Deliberate Practice)** với ma sát thật: viết thật, chạy thật, sửa lỗi thật, và chịu ràng buộc thật.
Thay vì làm các dự án khổng lồ mất nhiều tuần dễ bỏ cuộc (hoặc tutorial copy-paste vô nghĩa), module này thiết kế các **Dự án Siêu nhỏ (Micro-Projects)** kéo dài **15–45 phút**, tập trung bắn trúng đúng 1–2 kỹ năng con cốt lõi.

---

## 4 Mẫu Hình Thử Thách Siêu Nhỏ (Choose the Sharpest Format)

Tùy vào môn học và trình độ hiện tại của người học, chọn 1 trong 4 dạng sau:

### 1. Phẫu Thuật Hệ Thống Hỏng (Broken-System Debugging) — *Mạnh nhất cho Level 3*
- Bạn tạo ra một đoạn code / cấu hình / thiết kế nhỏ (20–60 dòng) có **2–3 lỗi tinh vi ẩn bên trong** (liên quan trực tiếp đến các ngộ nhận người học vừa gặp).
- **Nhiệm vụ của người học:** Không chỉ sửa cho chạy, mà phải chẩn đoán đúng nguyên nhân gốc và giải thích tại sao bản vá không gây lỗi phụ.

### 2. Xây Dựng Có Ràng Buộc Khắc Nghiệt (Constraint-Based Micro-Build) — *Mạnh nhất cho Level 3–4*
- Yêu cầu xây một tính năng/module siêu nhỏ **nhưng cấm dùng công cụ/lối tắt quen thuộc** để ép phải chạm vào cơ chế lõi.
- *Ví dụ:* *"Viết một task scheduler tối giản chỉ dùng Python thuần (không dùng thư viện ngoài) hỗ trợ retry có backoff."* hoặc *"Truyền dữ liệu giữa 2 task nhưng không được đẩy dữ liệu lớn qua XCom."*

### 3. Đảo Ngược & Tái Cấu Trúc (Refactor / Trade-off Pivot) — *Mạnh nhất cho Level 4*
- Cho một giải pháp đang chạy đúng ở quy mô nhỏ (10 records), rồi bất ngờ đổi ràng buộc: *"Bây giờ dữ liệu tăng lên 10 triệu dòng và RAM chỉ còn 512MB — hãy thiết kế lại."*

### 4. Thử Thách Độc Lập Tích Hợp (Mini-Capstone) — *Điều kiện lên Level 5*
- Kết hợp 3–4 kỹ năng con đã học vào một bài toán thực tế hoàn chỉnh, tự viết test hoặc tiêu chí nghiệm thu.

---

## Khuôn Mẫu Bản Thiết Kế Dự Án Siêu Nhỏ (Blueprint Template)

Mỗi khi giao thử thách thực hành, trình bày gọn gàng theo đúng cấu trúc 6 mục sau:

```markdown
### Thử thách Siêu nhỏ: [Tên ngắn gọn, hấp dẫn]
- **Mục tiêu kỹ năng:** [1–2 subskills cụ thể đang cần kéo từ Level X -> Level Y]
- **Thời lượng dự kiến:** [15 / 30 / 45 phút]
- **Bối cảnh thực tế:** [2–3 câu mô tả bài toán giống môi trường làm việc thật]
- **Ràng buộc bắt buộc (Constraints):**
  1. [Ràng buộc 1 — ép dùng đúng nguyên lý lõi]
  2. [Ràng buộc 2 — chặn lối tắt copy-paste]
- **Tiêu chí nghiệm thu (Definition of Done / Acceptance Tests):**
  - [ ] Tiêu chí 1 (đo lường/chạy kiểm chứng được)
  - [ ] Tiêu chí 2 (xử lý được ít nhất 1 edge-case)
- **Luật Gia sư:** Tôi sẽ KHÔNG viết hộ lời giải. Bạn làm trước, gửi kết quả (hoặc chỉ đường dẫn file bạn vừa viết) để tôi review bằng câu hỏi phản biện.
```

---

## Quy Trình Chấm Bài Thực Hành (Socratic Code / Work Review)

Khi người học nộp bài dự án siêu nhỏ:
1. **Không sửa thẳng file của người học** (trừ khi họ yêu cầu rõ hoặc dùng `/direct`).
2. **Kiểm tra theo 3 tầng:**
   - *Tầng 1 (Đúng chức năng):* Có đạt mọi tiêu chí nghiệm thu không?
   - *Tầng 2 (Chịu lỗi / Edge-cases):* Ném 1 tình huống biên vào bài làm của họ xem có sập không.
   - *Tầng 3 (Độ sâu kiến trúc):* Hỏi 1 câu Socratic về một quyết định thiết kế trong bài của họ (*"Tại sao bạn chọn cấu trúc X ở dòng 15 thay vì Y?"*).
3. Cập nhật Level trong `LEARNING_STATE.md` sau khi người học vượt qua review.
