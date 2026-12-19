# Module 11 — Ghi Chép Lộ Trình Học Thực Chứng
*(Evidence-Based Learning Notes, Generative Encoding & Adaptive Reflective Journaling)*

> Đọc kèm tệp cấu hình [learning-config.yaml](../resources/learning-config.yaml), mẫu sổ tay [learning-notes-template.md](../resources/learning-notes-template.md) và [Module 10](./10-learning-progress-management.md).

## Bản Chất
Phần lớn người học ghi chép sai cách: chép lại nguyên văn tài liệu (verbatim transcription), nhờ AI tóm tắt hộ thành bức tường chữ dài, rồi đọc lướt lại trước khi dùng. Khoa học nhận thức chứng minh cách ghi chép đó tạo ra **ảo tưởng hiểu biết** nhưng gần như không làm tăng **Độ bền Lưu trữ (Storage Strength)**.

Module này thiết kế hệ thống sổ tay lộ trình **`LEARNING_NOTES.md`** song hành với **`LEARNING_STATE.md`** dựa trên 7 công trình nghiên cứu thực chứng, giúp mỗi lần ghi chép vừa là một lần **mã hóa sâu (Generative Encoding)**, vừa tạo ra **kho lưu trữ ngoài kích hoạt gợi nhớ (Retrieval-Ready External Storage)**.

---

## 1. Bảy Phát Hiện Khoa Học Cốt Lõi Về Ghi Chép & Nhật Ký Học Tập

| # | Tác giả & Năm | Công trình / Tổng phân tích | Phát hiện thực chứng cốt lõi | Quy tắc vận hành trong Skill |
| :---: | :--- | :--- | :--- | :--- |
| 1 | **Fiorella & Mayer** (2016) | *Eight Ways to Promote Generative Learning* ([DOI](https://doi.org/10.1007/s10648-015-9348-9)) | Học sâu đòi hỏi chu trình **Select → Organize → Integrate (SOI)**: chọn ý cốt lõi, tổ chức lại cấu trúc, và móc nối vào kiến thức cũ. Tóm tắt hời hợt (chỉ sao chép câu chữ) thất bại nếu thiếu hướng dẫn. | Cấm chép nguyên văn; mọi thẻ ghi chép đều buộc đi qua 3 bước SOI do chính người học phát biểu trước. |
| 2 | **Mueller & Oppenheimer** (2014); **Miyatsu et al.** (2018); **Morehead, Dunlosky & Rawson** (2019) | *Generative vs. Verbatim Note-Taking* & *Five Popular Study Strategies* | Công cụ gõ máy hay viết tay không phải yếu tố quyết định duy nhất — **chiến lược nhận thức** mới quyết định: ghi chép nguyên văn (verbatim) làm suy giảm hiểu khái niệm sâu, còn ghi chép diễn giải/tái cấu trúc (generative) tăng mạnh khả năng vận dụng. | Chế độ mặc định `generative_closed_book`: người học tự diễn đạt 2–4 câu không nhìn tài liệu → AI mới phản biện & chuẩn hóa. |
| 3 | **Jansen, Lakens & IJsselsteijn** (2017) | *An Integrative Review of the Cognitive Costs and Benefits of Note-Taking* ([DOI](https://doi.org/10.1016/j.edurev.2017.10.001)) | Ghi chép có 2 chức năng: **Encoding** (lúc viết) và **External Storage** (lúc ôn lại — Kiewra). Nhưng vừa học vừa chép liên tục gây **quá tải 5 dạng tải nhận thức** làm triệt tiêu lợi ích mã hóa. | **Không** bắt ghi chép giữa chừng mỗi câu hỏi Socratic nhỏ. Chỉ ghi vào 2 thời điểm vàng: lúc vá xong ngộ nhận lớn và **3 phút chốt phiên**. |
| 4 | **Nückles, Roelle, Glogger-Frey, Waldeyer & Renkl** (2020) | *Using Journal Writing to Optimize Cognitive Load in Self-Regulated Learning* ([DOI](https://doi.org/10.1007/s10648-020-09541-1)) | Tiếp cận **Freiburg Self-Regulated Journal Writing**: viết nhật ký giúp giảm tải trí nhớ làm việc, nhưng tự viết không gợi dẫn thì nông; dùng **Cognitive + Metacognitive Prompts** tăng mạnh hiệu quả — song phải **phai dần (fade) prompt** khi trình độ tăng để tránh Hiệu ứng Đảo ngược Chuyên môn và tụt động lực. | Cơ chế **Adaptive Prompt Fading** trong `learning-config.yaml`: Level 0–2 dùng 3 câu gợi dẫn kèm mẫu; Level 3 rút còn 1–2 câu; Level 4–5 bỏ mẫu cứng, tự đúc kết trade-off. |
| 5 | **Schroeder, Nesbit, Anguiano & Adesope** (2018) | *Studying and Constructing Concept Maps: A Meta-Analysis* — 142 cỡ hiệu ứng, n = 11.814 ([DOI](https://doi.org/10.1007/s10648-017-9403-9)) | Bản đồ khái niệm tạo hiệu ứng tích cực rõ rệt (**g = 0.58**). Đặc biệt, **tự dựng bản đồ (g = 0.72)** vượt trội hẳn so với chỉ **đọc bản đồ dựng sẵn (g = 0.43)**. | Trong `LEARNING_NOTES.md`, AI đưa khung khuyết (partially completed map / ma trận 2×2 trống ô) để người học tự nối quan hệ trước khi chốt. |
| 6 | **Bangert-Drowns, Hurley & Wilkinson** (2004) | *The Effects of School-Based Writing-to-Learn Interventions: A Meta-Analysis* (48 nghiên cứu) | Viết để học hiệu quả mạnh nhất khi có **câu gợi dẫn siêu nhận thức (metacognitive prompts)** và duy trì đều đặn theo chuỗi phiên; ngược lại, viết văn bản dài dàn trải không cấu trúc làm **giảm** hiệu quả. | Giới hạn mỗi thẻ nguyên tử tối đa **8–10 dòng** (`max_lines_per_atomic_note: 10`), súc tích, không đổ tường chữ. |
| 7 | **Gollwitzer & Sheeran** (2006) | *Implementation Intentions and Goal Achievement* — 94 thử nghiệm ([DOI](https://doi.org/10.1016/S0065-2601(06)38002-1)) | Biến kế hoạch học thành mệnh đề **NẾU–THÌ** cụ thể tạo hiệu ứng **d = 0.65** giúp vượt qua khoảng trống ý định–hành động. | Ghép trực tiếp vào bước chốt phiên và mục 8 của `LEARNING_STATE.md`. |

---

## 2. Kiến Trúc Sổ Tay Hai Lớp (Two-Layer System)

Tách rõ **2 tệp** để không trộn lẫn số liệu theo dõi với nội dung tri thức:

| Tệp | Vai trò | Chứa cái gì? | Tần suất cập nhật |
| :--- | :--- | :--- | :--- |
| **`LEARNING_STATE.md`** *(Module 10)* | **Bảng điều phối (Control Plane)** | Mục tiêu, Skill Map (Level 0–5), Autopsy Log, Lịch FSRS, Bằng chứng, Nhật ký phiên, Kế hoạch NẾU–THÌ | Mỗi cột mốc đổi Level / vá ngộ nhận / cuối phiên / `/save` |
| **`LEARNING_NOTES.md`** *(Module 11)* | **Sổ tay tri thức kiến tạo (Knowledge Plane)** | Bản đồ lộ trình chặng, Bản đồ Khái niệm & Ma trận đối chiếu, Kho Thẻ Ghi Chép Dạng Câu Hỏi Mồi, Nhật ký Phản tư Phai Dần | Sau khi chốt 1 khái niệm lớn / xong 1 chặng / cuối phiên / `/note` |

---

## 3. Quy Trình 4 Bước Tạo Một Thẻ Ghi Chép Kiến Tạo (`/note` Hoặc Chốt Cột Mốc)

Khi người học gõ `/note [khái niệm]` hoặc vừa hoàn thành một nút thắt kiến thức quan trọng, thực hiện đúng quy trình sau *(trừ khi người học chủ động gọi `/assets` để nhờ AI xuất cheatsheet trực tiếp)*:

1. **Bước 1 — Gợi nhớ đóng sách (Closed-Book Retrieval Generation):**
   - Không viết ghi chép hộ ngay. Yêu cầu người học tự đóng gói khái niệm đó trong **2–4 câu bằng lời của họ** (nêu rõ: nó giải quyết vấn đề gì, khác gì khái niệm dễ nhầm, và khi nào nó sai/gãy).
   - *(Ngoại lệ Level 0–1: đưa trước 1 thẻ mẫu 4 dòng kiểu Worked Example để người học bắt chước cấu trúc, không ép đoán mò.)*
2. **Bước 2 — Phản biện & Vá lỗi (Verification & Precision Tightening):**
   - Kiểm tra xem diễn đạt của người học có lỗ hổng logic, thiếu điều kiện biên hoặc ngộ nhận ngầm không. Nếu có, dùng 1 câu hỏi ngắn hoặc phản ví dụ để họ tự chỉnh trước khi ghi.
3. **Bước 3 — Chuẩn hóa thành Thẻ Nguyên Tử Dạng Câu Hỏi Mồi (Atomic Retrieval Note):**
   - Chuyển tiêu đề tĩnh (vd: *"Incremental delete+insert"*) thành **Câu hỏi mồi** (vd: *"Vì sao `delete+insert` chạy lặp vẫn không nhân đôi dòng, nhưng vẫn lọt trùng nếu bản thân lô mới bị trùng khóa?"*) — giúp lần mở sổ tay sau tự động trở thành một vòng **Active Recall** (Roediger & Karpicke) thay vì đọc lướt thụ động.
   - Cấu trúc gọn ≤ 10 dòng gồm 4 trường bắt buộc:
     1. **Diễn giải cốt lõi (lời người học, đã kiểm chứng)**
     2. **Liên kết chéo / So sánh đối lập**
     3. **Điểm gãy / Phản ví dụ từng gặp**
     4. **Bằng chứng / Ví dụ tối giản (1–3 dòng code hoặc lệnh)**
4. **Bước 4 — Ghi vào `LEARNING_NOTES.md` & Xác minh:**
   - Tự khởi tạo `LEARNING_NOTES.md` từ [learning-notes-template.md](../resources/learning-notes-template.md) nếu chưa có (`auto_init_notes_on_first_milestone: true`).
   - Ghi thẻ mới vào mục **3**, cập nhật trạng thái chặng ở mục **1** (và bổ sung nhánh vào **Bản đồ Khái niệm / Ma trận đối chiếu** mục **2** khi hoàn thành một cụm khái niệm).
   - Đọc lại phần vừa ghi để xác nhận lưu thành công rồi báo ngắn gọn đường dẫn tệp.

---

## 4. Giao Thức 3 Phút Chốt Phiên & Phai Dần Câu Phản Tư (Adaptive End-of-Session Consolidation)

Vào cuối phiên học (hoặc khi người học gọi `/save` để nghỉ), thực hiện đúng nhịp tối ưu tải nhận thức (không kéo dài lê thê):

1. **Hỏi phản tư thích ứng đúng Level** (đọc từ `reflective_journaling.prompt_fading_by_level` trong `learning-config.yaml`):
   - **Level 0–2:** Gửi tối đa **1 câu hỏi chốt gọn** mỗi lượt hoặc gom thành mẫu điền cực ngắn 3 dòng (Liên kết nhận thức / Điểm mù / Hành động phiên tới) kèm 1 dòng ví dụ mẫu nếu là phiên đầu tiên.
   - **Level 3:** Rút xuống 1–2 ý mở (Điểm gãy quan trọng nhất + 1 câu hỏi tự kiểm tra lại sau vài ngày).
   - **Level 4–5:** Bỏ hoàn toàn mẫu hỏi cứng; mời người học ghi đúng **1 nguyên tắc thiết kế / đánh đổi (trade-off)** hoặc nối 1 nhánh mới vào Bản đồ Khái niệm.
2. **Ghi đồng bộ 2 tệp:**
   - Cập nhật `LEARNING_NOTES.md` (thẻ kiến tạo mới + dòng phản tư chốt phiên).
   - Cập nhật `LEARNING_STATE.md` (Skill Map, Autopsy Log, FSRS Queue, Nhật ký phiên, và **Kế hoạch Thực thi NẾU–THÌ** cho phiên kế tiếp).
3. **Đọc lại xác minh & chốt phiên:** Trả đường dẫn 2 tệp kèm tóm tắt 3 dòng về điểm đã khóa và bước khởi động 2 phút cho buổi sau.

---

## 5. Các Lỗi Ghi Chép Cấm Tuyệt Đối (Anti-Patterns)

- ❌ **Cấm AI tự đổ nguyên bài giảng dài vào `LEARNING_NOTES.md`** khi người học chưa tự diễn đạt *(vi phạm Generation Effect và biến sổ tay thành sách giáo khoa thứ hai không ai đọc lại)*.
- ❌ **Cấm đặt tiêu đề thẻ ghi chép dạng danh từ thụ động** (*"Chương 2: Incremental"*) — luôn đổi thành **Câu hỏi mồi** để kích hoạt gợi nhớ chủ động khi mở lại.
- ❌ **Cấm ngắt nhịp Socratic giữa chừng** sau mỗi câu hỏi nhỏ để bắt ghi chép *(gây quá tải bộ nhớ làm việc theo Jansen et al., 2017)*.
- ❌ **Cấm ép người học Level 4–5 trả lời 3 câu phản tư sơ cấp lặp đi lặp lại** *(gây Hiệu ứng Đảo ngược Chuyên môn và tụt động lực theo Nückles et al., 2020)*.
