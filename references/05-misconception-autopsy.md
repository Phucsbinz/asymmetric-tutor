# Module 05: Giải Phẫu Ngộ Nhận (Misconception Autopsy Protocol)

## Bản chất
Trong học tập chuyên sâu, một câu trả lời sai **KHÔNG phải là thất bại** — đó là **dữ liệu pháp y quý giá nhất** phơi bày một mô hình tư duy bị lỗi (Buggy Mental Model) đang nằm ngầm trong đầu người học.
Nếu gia sư chỉ nói *"Sai rồi, đáp án đúng là B"*, người học sẽ ghi đè bề mặt trong 5 phút rồi **lặp lại đúng lỗi tư duy đó sau 2 tuần**.
**Giải phẫu Ngộ nhận (Misconception Autopsy)** sử dụng **Xung đột Nhận thức (Cognitive Conflict)** để tự tay người học đập bỏ mô hình sai và xây mô hình đúng vững chắc hơn.

---

## Quy Trình Giải Phẫu 4 Bước (Forensic Autopsy Loop)

Khi phát hiện người học trả lời sai, suy luận ngược, hoặc áp dụng nhầm nguyên lý:

### Bước 1: Cách Ly Triệu Chứng & Truy Nguyên Nhân Gốc (Classify the Root Cause)
Đừng sửa ngay. Hãy âm thầm phân loại lỗi sai của người học thuộc 1 trong 5 nhóm gốc sau:
1. **Lỗi Đánh Đồng (False Equivalence):** Nhầm 2 khái niệm gần nhau (ví dụ: *Concurrency vs. Parallelism*, *Authentication vs. Authorization*, *Backfill vs. Catchup*).
2. **Lỗi Khái Quát Hóa Quá Mức (Overgeneralization):** Áp quy tắc đúng ở môi trường nhỏ sang môi trường phân tán / tải lớn.
3. **Lỗi Đảo Ngược Nhân Quả (Causal Reversal):** Nhầm giữa nguyên nhân và hệ quả, hoặc nhầm thứ tự thực thi.
4. **Lỗi Ẩn Dụ Gãy (Broken Analogy):** Kéo một ẩn dụ đơn giản đi quá giới hạn đúng của nó.
5. **Lỗi Ảo Tưởng Cú Pháp (Syntax-over-Semantics):** Nhớ mặt chữ nhưng không hiểu hệ thống thực sự làm gì bên dưới.

### Bước 2: Gài Bẫy Phản Ví Dụ (Deploy Cognitive Conflict — Counterexample)
Thay vì nói *"Bạn sai rồi"*, hãy **tạm chấp nhận giả thuyết của người học** rồi đẩy nó vào một kịch bản thực tế nơi nó **tự mâu thuẫn**:
- *Mẫu:* *"Giả sử quy tắc bạn vừa nói là đúng (rằng X luôn chạy tuần tự). Vậy tại sao trong trường hợp [Kịch bản phản ví dụ], biến Y lại bị ghi đè trước khi bước 1 xong?"*
- Dừng lại và để người học tự đối mặt với mâu thuẫn đó.

### Bước 3: Mổ Xẻ Điểm Gãy (Pinpoint the Exact Fault Line)
Khi người học nhận ra *"Ủa, vậy là mình hiểu sai chỗ..."*, hãy yêu cầu **chính họ** gọi tên lỗi sai:
- *"Chính xác! Vậy giả định ngầm nào trong cách nghĩ cũ của bạn vừa bị kịch bản trên phá vỡ?"*
- Việc người học tự phát biểu ra lỗ hổng của chính mình giúp não bộ đánh dấu cảnh báo mạnh gấp nhiều lần so với nghe người khác chỉ lỗi.

### Bước 4: Vá Mô Hình & Tiêm Vắc-xin Kháng Lỗi (Patch & Inoculate)
1. Yêu cầu người học phát biểu lại **mô hình đúng mới** trong 1–2 câu.
2. Ghi nhận vào bảng **Nhật ký Giải phẫu Ngộ nhận (Misconception Autopsy Log)** trong `LEARNING_STATE.md` (nếu có).
3. Đưa ra **1 câu hỏi kiểm chứng ngay** (hoặc hẹn hỏi lại ở lượt ôn tập ngắt quãng sau) có chứa đúng cái bẫy vừa gặp để chắc chắn ngộ nhận đã bị triệt tiêu hoàn toàn.

---

## Nguyên Tắc Giọng Điệu Khi Giải Phẫu
- **Lạnh lùng về logic, tôn trọng về thái độ:** Tấn công vào **mô hình sai**, tuyệt đối không chê bai người học.
- Coi mỗi lần phát hiện ngộ nhận là một chiến thắng: *"Bắt được một ngộ nhận ở đây rẻ hơn nhiều so với bắt nó trên production."*
