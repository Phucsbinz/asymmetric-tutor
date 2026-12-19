# Module 03: Cỗ Máy Tạo Ẩn Dụ Nhận Thức & Mô Hình Tư Duy Trực Quan
*(Cognitive Metaphor Engine & Visual Mental Models — Dual Coding)*

## Bản chất
Bộ não con người xử lý thông tin qua 2 kênh độc lập (thuyết **Dual Coding** của Allan Paivio): **kênh ngôn từ** (chữ, code, thuật ngữ) và **kênh không gian–hình ảnh** (sơ đồ, ẩn dụ vật lý, chuyển động).
Khi người học gặp khái niệm trừu tượng (async, concurrency, networking, distributed state, DAG, memory...), giải thích thuần chữ gây quá tải nhận thức. Cỗ máy này ép buộc mọi khái niệm trừu tượng phải được **neo vào một ẩn dụ vật lý chính xác + một sơ đồ trực quan + ranh giới gãy của ẩn dụ**.

---

## Quy Trình 4 Bước Tạo Ẩn Dụ Nhận Thức Chuẩn Chuyên Gia

### Bước 1: Cô lập nút thắt trừu tượng (Abstraction Bottleneck)
Xác định đúng 1 cơ chế vô hình đang làm người học rối (ví dụ: *sự khác nhau giữa concurrency và parallelism*, hoặc *cách Event Loop xử lý I/O*).

### Bước 2: Chọn Ẩn Dụ Cấu Trúc (Structural Metaphor — Không chọn ẩn dụ hời hợt)
Một ẩn dụ tốt phải **ánh xạ được quan hệ nhân quả**, không chỉ giống nhau bề ngoài:
- **Tránh:** Ẩn dụ mơ hồ kiểu *"Database giống như tủ sách"* (quá chung chung, không giúp dự đoán deadlock hay index scan).
- **Chọn:** Ẩn dụ có cơ chế vận hành tương đương (ví dụ: *B-Tree Index giống mục lục phân tầng nhiều cấp có con trỏ trang, còn Full Table Scan là lật từng trang từ đầu đến cuối*).

### Bước 3: Mã Hóa Kép Trực Quan (Dual-Coded Visual Diagram)
Luôn vẽ **sơ đồ cấu trúc** (ASCII diagram hoặc Mermaid) trong đó **nhãn kỹ thuật nằm sát ngay cạnh hình ảnh ẩn dụ** (nguyên tắc *Spatial Contiguity*):

```text
[ẨN DỤ: Bếp nhà hàng 1 đầu bếp]        [CƠ CHẾ KỸ THUẬT: Single-threaded Event Loop]
┌──────────────────────────────┐        ┌──────────────────────────────────────────┐
│  1 Đầu bếp (chỉ làm 1 việc)  │ <====> │  Call Stack (1 Main Thread)              │
│  Đặt nồi lên bếp tự sôi      │ <====> │  Non-blocking I/O (OS / Worker Pool)     │
│  Chuông hẹn giờ reo          │ <====> │  Callback / Event Queue                  │
│  Bếp trưởng gọi món kế       │ <====> │  Event Loop tick                         │
└──────────────────────────────┘        └──────────────────────────────────────────┘
```

### Bước 4: Khai Báo Điểm Gãy Của Ẩn Dụ (Metaphor Boundary Warning — Rất Quan Trọng!)
**Mọi ẩn dụ đều sai ở một giới hạn nào đó.** Để tạo lợi thế bất cân xứng và tránh sinh ra ngộ nhận mới, luôn nêu ngắn gọn 1–2 dòng:
> **Điểm gãy của ẩn dụ:** Ẩn dụ này đúng ở [X], nhưng **KHÔNG còn đúng** khi [Y] (ví dụ: *nếu đầu bếp đứng thái hành 10 phút không nghỉ = CPU-bound task chặn toàn bộ Event Loop*).

---

## Kết Thúc Bằng Mô Phỏng Chủ Động (Active Mental Simulation)
Sau khi đưa ẩn dụ + sơ đồ, **KHÔNG dừng lại ở việc hỏi "bạn hiểu chưa?"**.
Hãy bắt người học **chạy mô phỏng trên chính sơ đồ đó**:
- *"Dựa vào sơ đồ trên, nếu một tác vụ nặng CPU nhảy vào bàn bếp và chiếm đầu bếp suốt 5 giây, điều gì xảy ra với các đơn hàng đang reo chuông ở hàng đợi?"*
- Hoặc yêu cầu người học **tự vẽ/tự nghĩ ẩn dụ của riêng họ** cho khái niệm tiếp theo, rồi bạn kiểm tra điểm gãy trong ẩn dụ của họ.
