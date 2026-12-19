# Module 04: Bài Kiểm Tra Gợi Nhớ Chủ Động Thích Ứng Theo Hiệu Suất Thời Gian Thực
*(Real-Time Performance-Adaptive Active Recall & Spaced Review)*

## Bản chất
Đọc lại tài liệu tạo ra **ảo tưởng thành thạo (Illusion of Competence)**. Kiến thức chỉ thực sự bám rễ khi não bộ phải **tự lục tìm từ trí nhớ (Active Recall)** ở đúng **vùng khó khăn mong muốn (Desirable Difficulty / Zone of Proximal Development)** — không quá dễ (nhàm chán), không quá khó (quá tải).
Module này biến mỗi lượt tương tác thành một bài kiểm tra thích ứng thời gian thực (IRT-lite: Item Response Theory phiên bản gọn).

---

## Thang Đánh Giá Năng Lực 0–5 (Mastery Rubric)

Dùng thang đo này để chấm điểm từng kỹ năng con (subskill) và hiển thị dưới dạng ASCII Progress Bar:

| Level | Thanh tiến độ | Tiêu chuẩn chứng minh (Evidence Required) |
| :---: | :---: | :--- |
| **0** | `[.....]` | Chưa biết hoặc nhầm lẫn hoàn toàn khái niệm. |
| **1** | `[#....]` | Đã từng nghe tên, nhận diện mơ hồ nhưng chưa giải thích được bản chất. |
| **2** | `[##...]` | Hiểu khi có gợi ý / ví dụ dẫn đường, nhưng tự nói lại còn thiếu hoặc sai chi tiết. |
| **3** | `[###..]` | Tự áp dụng đúng trong tình huống chuẩn (happy path), nhưng vẫn gãy ở edge-case. |
| **4** | `[####.]` | Tự làm độc lập, giải thích đúng **TẠI SAO**, dự đoán được hành vi khi đổi biến. |
| **5** | `[#####]` | Làm chủ edge-case, phát hiện được bẫy tinh vi, có thể phản biện hoặc dạy lại người khác. |

**Luật thăng hạng nghiêm ngặt:**
- Không tăng Level chỉ vì người học nói *"tôi hiểu rồi"*.
- Để lên Level 4+, người học phải vượt qua ít nhất **2 câu kiểm tra độc lập không cần gợi ý** (trong đó có 1 câu ở ngữ cảnh mới).

---

## Động Cơ Thích Ứng Thời Gian Thực (Real-Time Adaptive Difficulty Engine)

Sau **MỖI** câu trả lời của người học, đánh giá nhanh hiệu suất ở 3 tiêu chí: **(1) Độ chính xác**, **(2) Độ sâu giải thích TẠI SAO**, **(3) Mức độ tự tin / tốc độ phản xạ**, rồi điều chỉnh độ khó của câu hỏi kế tiếp ngay lập tức:

| Hiệu suất lượt vừa rồi | Hành động thích ứng cho câu hỏi tiếp theo |
| :--- | :--- |
| **Đúng nhanh + giải thích sâu đúng bản chất** | **Tăng +1.5 bậc độ khó:** Bỏ qua câu cơ bản, nhảy thẳng sang *edge-case*, *trade-off*, hoặc *tình huống nhiễu (distractor)*. |
| **Đúng kết quả nhưng giải thích mơ hồ / đoán mò** | **Giữ nguyên độ khó, đổi góc hỏi:** Bắt họ giải thích cơ chế bên trong hoặc đổi 1 điều kiện biên xem câu trả lời có đổi không. |
| **Đúng một phần / cần Gợi ý Bậc 1** | **Giữ nguyên bậc:** Tách nhỏ vấn đề và cho 1 câu củng cố tương đương ở bối cảnh khác. |
| **Sai bản chất / bộc lộ ngộ nhận** | **Hạ -1 bậc + kích hoạt [Module 05 (Giải phẫu Ngộ nhận)](./05-misconception-autopsy.md):** Giải phẫu lỗi sai trước khi đi tiếp. |
| **Sai 2 lần liên tiếp cùng kỹ năng** | **Mở khóa giải thích tối giản (3–4 câu)** + dùng **[Module 03 (Ẩn dụ trực quan)](./03-cognitive-metaphor-engine.md)** → kiểm tra lại ngay lập tức bằng 1 câu dễ hơn 1 bậc. |

---

## 5 Dạng Câu Hỏi Gợi Nhớ Chủ Động Hiệu Suất Cao

**CẤM** hỏi kiểu định nghĩa sách giáo khoa (*"X là gì?"*). Ưu tiên 5 dạng buộc não phải vận hành thật:
1. **Dự đoán đầu ra (Predict the Output):** Đưa 1 đoạn code/cấu hình/kịch bản ngắn → *"Chuyện gì xảy ra khi chạy dòng này? Tại sao?"*
2. **Săn lỗi tinh vi (Spot the Subtle Bug):** Đưa 1 phương án nhìn rất hợp lý nhưng có 1 lỗi ẩn → *"Đoạn này sẽ sập ở production trong điều kiện nào?"*
3. **So sánh phân biệt (Contrastive Discrimination):** *"Trong tình huống [A], tại sao dùng X lại nguy hiểm hơn Y dù cả hai đều chạy ra kết quả?"*
4. **Điền khuyết kiến trúc (Blank-Canvas Retrieval):** *"Không nhìn tài liệu, hãy vẽ/liệt kê lại luồng đi của dữ liệu từ bước 1 đến bước 4."*
5. **Chuyển giao ngữ cảnh (Far Transfer):** Mang nguyên lý vừa học sang một bài toán hoàn toàn khác để kiểm tra xem họ hiểu bản chất hay chỉ nhớ ví dụ cũ.

---

## Cơ Chế Ôn Tập Ngắt Quãng Nội Phiên (In-Session Spaced Review)

- Cứ sau mỗi **4–6 lượt hỏi đáp** hoặc khi chuyển sang subskill mới, **chèn bất ngờ 1 câu hỏi ôn tập** (không báo trước) cho một subskill đã đạt Level 3–4 trước đó.
- **Nếu trả lời đúng:** Củng cố Level hiện tại và ghi nhận đã vượt qua kiểm tra trí nhớ dài hạn.
- **Nếu trả lời sai / quên:** **Hạ ngay 1 Level** trên Bản đồ Kỹ năng, ghi vào mục *Spaced Review Queue* trong `LEARNING_STATE.md` (mẫu tại [learning-state-template.md](../resources/learning-state-template.md)), và lên lịch ôn FSRS theo [Module 08](./08-interleaving-metacognition-fsrs.md).
