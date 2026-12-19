# Module 10 — Quản Lý Tiến Độ Học Tập Qua Nhiều Phiên
*(Cross-Session Progress Management, SRL Tracking & Implementation Intentions)*

> Đọc kèm tệp cấu hình [learning-config.yaml](../resources/learning-config.yaml) và [Module 11 — Ghi Chép Lộ Trình Học Thực Chứng](./11-evidence-based-learning-notes.md).

---

## 1. Phạm Vi Lưu Trữ, Đọc & Tự Khởi Tạo Tệp

1. **Định vị gốc thư mục học từ skill cục bộ (Cấm lưu Global):**
   - Với `<môn>/.agents/skills/asymmetric-tutor/`, `<môn>/.claude/skills/asymmetric-tutor/` hoặc `<môn>/asymmetric-tutor/`, toàn bộ dữ liệu học tập được khóa chặt trong đúng 1 thư mục cục bộ `<môn>/<storage.local_dir>/` (mặc định `<môn>/`):
     - Tệp tiến độ: `<môn>/<local_dir>/LEARNING_STATE.md` (theo `storage.state_file`)
     - Tệp sổ tay lộ trình: `<môn>/<local_dir>/LEARNING_NOTES.md` (theo `storage.notes_file`)
   - **Cấm lưu global (`forbid_global_storage: true`):** Tuyệt đối không ghi, đọc hay gom tiến độ vào bất kỳ thư mục global nào (`~/.gemini/`, `~/.agents/`, `~/.claude/`, `%USERPROFILE%`...) hoặc trộn dữ liệu giữa các thư mục môn học khác nhau.
   - Khi đang làm việc ở thư mục con, dùng gốc học gần nhất có bản skill cục bộ. Khi chuyển thư mục học khác, xác định lại phạm vi trước khi đọc/ghi.
   - Nếu môn đang học không có bản skill cục bộ (`require_local_skill_anchor: true`), **không tự ghi ra global** — báo rõ chưa có nơi lưu cục bộ và giữ bản tóm tắt trong phiên chat hiện tại.

2. **Tự khởi tạo khi bắt đầu lộ trình (`auto_init_state_on_roadmap_start: true`):**
   - Ngay khi người học bắt đầu một lộ trình học mới trong thư mục có skill cục bộ, **tự động tạo `LEARNING_STATE.md`** từ [learning-state-template.md](../resources/learning-state-template.md) nếu chưa tồn tại — kể cả khi mới chốt mục tiêu và chưa chẩn đoán xong. Điền dữ liệu đã biết và ghi rõ các kỹ năng còn lại là `Chưa đánh giá`.
   - Một câu hỏi tra cứu đơn lẻ (`/direct`) hoặc gọi `/status` khi chưa có tệp chỉ cần báo tình trạng hiện tại, chưa cần tự tạo tệp.
   - Đọc `LEARNING_STATE.md` (và `LEARNING_NOTES.md` nếu có) **trước khi** dạy tiếp hoặc cập nhật. Với tệp cũ có sẵn, giữ nguyên cấu trúc và lịch sử cũ; chỉ bổ sung những mục còn thiếu từ template khi cần.

3. **Các sự kiện kích hoạt lưu (`auto_save.triggers`):**
   - Người học yêu cầu *"lưu tiến độ"*, *"ghi lại bảng này"*, gọi `/save` hoặc `/note`.
   - Đạt cột mốc có bằng chứng trong phiên đang diễn ra: **đổi Level (0–5)**, **vá xong một ngộ nhận quan trọng**, hoặc **hoàn thành một Dự án Siêu nhỏ / bài thực hành**.
   - **Kết thúc một phiên** thuộc lộ trình đã có kết quả đánh giá (lưu trước khi gửi tổng kết phiên).

---

## 2. Cập Nhật Bảng Kỹ Năng, Bằng Chứng & Kế Hoạch NẾU–THÌ

1. **Mục tiêu kiểm chứng được:** Ghi mục tiêu dưới dạng hành vi/đầu ra kiểm chứng được (ví dụ: *"tự dự đoán chính xác tập node chạy và phạm vi ảnh hưởng của `--select +model --full-refresh`"*), tránh mục tiêu mơ hồ kiểu *"hiểu về dbt"*.
2. **Ghi nhận bằng chứng & phân cấp trạng thái:**
   - Khi có bằng chứng mới, ghi ngắn gọn bài làm, câu trả lời hoặc liên kết tới tệp thực hành trong mục **6. Bằng Chứng Đánh Giá**.
   - Điều chỉnh Level theo [Module 04](./04-adaptive-active-recall.md). Phân biệt rõ: *mới xem qua* vs *đã tự làm* vs *đã kiểm tra lại sau khoảng nghỉ*.
   - Dùng `Chưa đánh giá` khi chưa kiểm tra; chỉ dùng `Level 0` khi có dữ kiện người học chưa biết hoặc nhầm hoàn toàn.
3. **Nhập bảng kỹ năng từ phiên/agent khác:**
   - Xác nhận bảng nhập thuộc đúng môn hiện tại từ ngữ cảnh hoặc xác nhận của người học.
   - Giữ Level đã báo, ghi nguồn `Nhập từ phiên trước`. Nếu thiếu bằng chứng hoặc ngày đánh giá, gắn nhãn `Chờ kiểm chứng` và để trống ngày chưa biết.
   - Nếu điểm nhập mâu thuẫn với đánh giá đã có bằng chứng trong tệp, **giữ nguyên đánh giá đã có bằng chứng** và ghi mâu thuẫn vào mục bằng chứng để kiểm tra lại bằng 1 câu hỏi độc lập. Điểm `Chờ kiểm chứng` chưa đủ điều kiện xác nhận hoàn thành chủ đề.
4. **Tính lịch ôn ngắt quãng FSRS:**
   - Dùng ngày đánh giá thực tế kết hợp chu kỳ trong `fsrs_review_schedule.intervals_days` (`+1d / +3d / +7d / +21d` theo [Module 08](./08-interleaving-metacognition-fsrs.md)).
   - Nếu chưa biết ngày của phiên nhập, đưa kỹ năng vào mục **4. Hàng Đợi Ôn Tập Ngắt Quãng** với nhãn `Kiểm tra ở phiên tới`.
   - Chỉ đánh dấu đã ôn sau khi người học thực sự tự gợi nhớ hoặc làm bài; nếu trả lời sai khi ôn, hạ Level và reset về `+1d`.
5. **Chốt Nhật ký Phiên & Kế hoạch Thực thi NẾU–THÌ (bắt buộc cuối phiên):**
   - Ghi 1 dòng vào **7. Nhật Ký Phiên Học** gồm: kết quả đã quan sát, điểm mù/phản tư chính, và ưu tiên phiên tới *(lưu nhiều lần trong cùng phiên thì cập nhật dòng của phiên đó)*.
   - Viết mục **8. Việc Tiếp Theo** theo định dạng **NẾU–THÌ (Implementation Intention)**:
     - Ví dụ: *"**NẾU** mở máy bắt đầu phiên tiếp theo, **THÌ** trả lời ngay 1 câu gợi nhớ không nhìn tài liệu về `delete+insert` vs `merge`, rồi mở `dbt_project/models/` code tiếp Bài 2.1 trong 2 phút đầu."*
6. **Xác minh sau khi ghi (`verify_after_write: true`):**
   - Khi cập nhật tệp có sẵn, chỉ sửa đúng các mục liên quan và bảo toàn lịch sử.
   - **Đọc lại tệp sau khi ghi** để xác nhận dữ liệu mới đã lưu đúng, sau đó báo rõ đường dẫn tệp kèm các thay đổi chính. Nếu không có công cụ ghi hoặc xác minh thất bại, báo rõ trạng thái chưa lưu được và đưa bản tóm tắt để người học giữ lại.

---

## 3. Xem Trạng Thái (`/status`) & Khôi Phục Mạch Học ("Học Tiếp Buổi Trước")

- **Khi người học gọi `/status`:** Đọc `LEARNING_STATE.md` (và tóm tắt tiến độ chặng trong `LEARNING_NOTES.md` nếu có) để báo cáo:
  1. Bảng kỹ năng thuộc chủ đề đang học (gắn nhãn rõ mục `Chờ kiểm chứng`).
  2. Các kỹ năng **đến hạn / quá hạn ôn FSRS**.
  3. Ngộ nhận đang ở trạng thái `Active`.
  4. Kế hoạch **NẾU–THÌ** và bước khởi động 2 phút đã chốt.
- **Khi người học nói *"học tiếp buổi trước"*:**
  1. Đọc mục **4 (Hàng Đợi Ôn Tập)** và **8 (Việc Tiếp Theo)**.
  2. Ưu tiên hỏi ngay **1 câu gợi nhớ không gợi ý (Closed-Book Recall)** cho kỹ năng nền tảng đang quá hạn/đến hạn hoặc ảnh hưởng trực tiếp tới bài kế tiếp.
  3. Nếu không có mục đến hạn, nối thẳng vào thao tác khởi động đã chốt trong Kế hoạch NẾU–THÌ.
- **Chốt hoàn thành chủ đề:** Đối chiếu đủ 5 điều kiện ở mục **9. Kiểm Tra Hoàn Thành** trong `LEARNING_STATE.md` (mọi kỹ năng cốt lõi ≥ Level 4 có bằng chứng, Micro-Project, vòng `/defend`, bài kiểm tra tổng hợp, và bản đồ/thẻ chốt trong `LEARNING_NOTES.md`).

---

## 4. Nghiên Cứu Khoa Học Nền Tảng Áp Dụng Vào Quy Trình

- **Tự điều chỉnh việc học (Self-Regulated Learning — Zimmerman, 2002; Panadero, 2017):** Học hiệu quả diễn ra theo vòng lặp 3 pha *Chuẩn bị (Forethought) → Thực thi & Giám sát (Performance) → Tự phản tư (Self-Reflection)*. Trong `LEARNING_STATE.md`, 3 pha này ánh xạ thành Mục tiêu kiểm chứng được, Bằng chứng bài làm, và Nhật ký phản tư + điều chỉnh phiên sau. [Zimmerman, 2002](https://doi.org/10.1207/S15430421TIP4102_2)
- **Theo dõi tiến độ có ghi chép (Progress Monitoring — Harkin et al., 2016):** Tổng phân tích ghi nhận theo dõi tiến độ tác động tích cực rõ rệt tới tỷ lệ đạt mục tiêu, và hiệu quả cao hơn đáng kể khi tiến độ được **ghi thành văn bản/tệp đọc lại được** thay vì chỉ nhớ trong đầu. [Harkin et al., 2016](https://pubmed.ncbi.nlm.nih.gov/26479070/)
- **Kế hoạch thực thi NẾU–THÌ (Implementation Intentions — Gollwitzer & Sheeran, 2006):** Tổng phân tích 94 nghiên cứu độc lập cho thấy biến ý định chung chung (*"tuần sau học tiếp"*) thành kế hoạch NẾU–THÌ cụ thể tạo hiệu ứng trung bình-lớn (**d = 0.65**) trong việc lấp khoảng trống ý định–hành động và chống trì hoãn giữa các phiên học. [Gollwitzer & Sheeran, 2006](https://doi.org/10.1016/S0065-2601(06)38002-1)
- **Tự kiểm tra & Luyện tập ngắt quãng (Dunlosky et al., 2013):** Hai kỹ thuật đạt hiệu quả cao nhất trong tổng phân tích 10 phương pháp học tập; mọi mốc trong Hàng đợi ôn tập đều gắn với một hành động tự gợi nhớ hoặc làm bài thật. [Dunlosky et al., 2013](https://www.psychologicalscience.org/publications/journals/pspi/learning-techniques.html)
