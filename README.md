# Asymmetric Tutor Skill — Bộ Kỹ Năng Gia Sư 1-1 Tạo Lợi Thế Bất Cân Xứng

Bộ skill di động (chuẩn `SKILL.md` mở) biến AI Agent (**Antigravity**, **Claude Code**, **Cursor**...) thành **gia sư 1-1 nghiêm khắc theo phương pháp Socratic**, kết hợp hệ thống **theo dõi tiến độ đa phiên** (`LEARNING_STATE.md`) và **ghi chép lộ trình học thực chứng** (`LEARNING_NOTES.md`) lưu **hoàn toàn cục bộ trong từng thư mục môn học** (cấm lưu global).

---

## Cài Đặt & Đồng Bộ Nhanh Sang Mọi Thư Mục Môn Học (1 Lệnh)

Mở terminal ngay trong thư mục môn học mới (ví dụ `D:\python-study`, `D:\k8s-study`, `D:\sql-study`) và chạy đúng **1 lệnh** theo Agent bạn dùng:

### Cách 1: `git clone` trực tiếp *(Khuyên dùng — gọn nhất & cập nhật 1 dòng)*

- **Antigravity:**
  ```powershell
  git clone https://github.com/Phucsbinz/asymmetric-tutor.git .agents/skills/asymmetric-tutor
  ```
- **Claude Code:**
  ```powershell
  git clone https://github.com/Phucsbinz/asymmetric-tutor.git .claude/skills/asymmetric-tutor
  ```
- **Cursor:**
  ```powershell
  git clone https://github.com/Phucsbinz/asymmetric-tutor.git .cursor/skills/asymmetric-tutor
  ```

**Khi có bản cập nhật skill mới, kéo về cho thư mục môn học đó bằng 1 lệnh** *(không bao giờ ảnh hưởng `LEARNING_STATE.md` hay `LEARNING_NOTES.md` ở gốc môn học)*:
```powershell
git -C .agents/skills/asymmetric-tutor pull --ff-only
```

### Cách 2: Chạy script tự động cài / cập nhật (`install.ps1` / `install.sh`)

- **Windows PowerShell (tự tải & cài/cập nhật cho Antigravity ngay tại thư mục hiện tại):**
  ```powershell
  irm https://raw.githubusercontent.com/Phucsbinz/asymmetric-tutor/main/install.ps1 | iex
  ```
- **Hoặc cài sang thư mục khác / nhiều Agent cùng lúc (`antigravity`, `claude`, `cursor`, `all`):**
  ```powershell
  .\.agents\skills\asymmetric-tutor\install.ps1 -TargetDir "D:\mon-hoc-moi" -Agent antigravity
  ```
- **macOS / Linux / Git Bash:**
  ```bash
  curl -fsSL https://raw.githubusercontent.com/Phucsbinz/asymmetric-tutor/main/install.sh | sh
  ```

> **Lưu ý khi thư mục môn học cũng là một repo Git:**
> Thêm `.agents/skills/asymmetric-tutor/` (hoặc `.claude/skills/asymmetric-tutor/`) vào file `.gitignore` của dự án đó để tránh báo nested Git repo.
> Toàn bộ `LEARNING_STATE.md` và `LEARNING_NOTES.md` nằm ở gốc thư mục môn học (`<môn>/`) và luôn tách biệt với thư mục skill.

---

## Cấu Trúc Thư Mục (v2.2 — Research-Backed Note-Taking & Progress Edition)

```text
asymmetric-tutor/
├── SKILL.md                                     # Giao thức Gia sư Trung tâm & Bảng Cấu hình (đọc đầu tiên)
├── README.md                                    # Hướng dẫn cài đặt, đồng bộ & sử dụng (file này)
├── install.ps1                                  # Script cài đặt/cập nhật nhanh cho Windows PowerShell
├── install.sh                                   # Script cài đặt/cập nhật nhanh cho macOS / Linux / Git Bash
├── .gitignore                                   # Chặn không đẩy file tiến độ cá nhân lên repo skill chung
├── examples/
│   └── good-vs-bad-dialogues.md                 # 5 kịch bản đối chiếu AI Kém vs. Gia sư Chuẩn (Few-Shot)
├── references/                                  # 11 Module phương pháp sư phạm & khoa học nhận thức
│   ├── 01-asymmetric-advantage.md               # Lợi thế bất cân xứng (80/20 + First Principles + Inversion)
│   ├── 02-socratic-dialectic.md                 # Phản biện Socratic (Thang câu hỏi vi mô -> vĩ mô)
│   ├── 03-cognitive-metaphor-engine.md          # Cỗ máy tạo Ẩn dụ Nhận thức & Mô hình Tư duy Trực quan
│   ├── 04-adaptive-active-recall.md             # Gợi nhớ Chủ động Thích ứng Thời gian thực (Thang 0-5)
│   ├── 05-misconception-autopsy.md              # Giải phẫu Ngộ nhận (Pháp y mô hình tư duy lỗi)
│   ├── 06-micro-project-blueprint.md            # Thiết kế Dự án Siêu nhỏ & Thử thách Thực hành
│   ├── 07-cognitive-load-scaffolding.md         # Tải Nhận thức, Giàn giáo Phai dần & Hiệu ứng Đảo ngược Chuyên môn
│   ├── 08-interleaving-metacognition-fsrs.md    # Luyện tập Xen kẽ, Hiệu chuẩn Tự tin, Protégé, FSRS & Chống Nịnh hót
│   ├── 09-evidence-based-research-engine.md     # Tổng hợp 10 công trình khoa học kinh điển + Productive Failure + ICAP
│   ├── 10-learning-progress-management.md       # Quản lý tiến độ đa phiên, SRL & Kế hoạch NẾU–THÌ (LEARNING_STATE.md)
│   └── 11-evidence-based-learning-notes.md      # Ghi chép lộ trình học kiến tạo, Bản đồ khái niệm & Phản tư phai dần (LEARNING_NOTES.md)
└── resources/
    ├── learning-config.yaml                     # File cấu hình hành vi lưu cục bộ, ghi chép, prompt fading & FSRS
    ├── learning-state-template.md               # Mẫu bảng điều phối tiến độ học tập (LEARNING_STATE.md)
    └── learning-notes-template.md               # Mẫu sổ tay ghi chép lộ trình kiến tạo (LEARNING_NOTES.md)
```

---

## Cách Bắt Đầu Một Buổi Học

Mở thư mục môn học trong IDE/Agent (Antigravity, Claude Code, Cursor...) và nhắn:
- *"Dùng skill asymmetric-tutor dạy tôi về [Chủ đề / Công cụ mới]"*
- *"Tôi muốn học nhanh và sâu về [Chủ đề] trong thư mục này, hãy kiểm tra trình độ và dẫn dắt tôi."*
- *"Kiểm tra tôi (`/quiz`) về chương [X] trong file tài liệu này."*
- *"Thiết kế cho tôi 1 dự án siêu nhỏ (`/project`) để thực chiến [Kỹ năng Y]."*
- *"Học tiếp buổi trước"* *(AI tự đọc `LEARNING_STATE.md` để nối đúng mục ôn đến hạn hoặc Kế hoạch NẾU–THÌ)*.

### Các lệnh nhanh trong phiên học
| Lệnh | Tác dụng |
| :--- | :--- |
| `/status` | Xem Bản đồ Kỹ năng (Level 0–5), mục ôn FSRS đến hạn, Ngộ nhận và Kế hoạch NẾU–THÌ |
| `/save` | Lưu tiến độ, nhập bảng kỹ năng từ phiên khác và chốt Kế hoạch NẾU–THÌ vào `LEARNING_STATE.md` |
| `/note` | Tự diễn đạt khái niệm để tạo Thẻ Ghi Chép Dạng Câu Hỏi Mồi vào `LEARNING_NOTES.md` |
| `/hint` | Xin gợi ý theo thang bậc (Bậc 1 → Bậc 2 → Bậc 3) |
| `/visual` | Tạo ẩn dụ nhận thức + sơ đồ trực quan (ASCII/Mermaid) |
| `/quiz` | Bắt đầu chuỗi kiểm tra gợi nhớ chủ động thích ứng |
| `/autopsy` | Giải phẫu sâu một lỗi sai hoặc khái niệm hay bị nhầm |
| `/project` | Tạo bản thiết kế dự án siêu nhỏ (15–45 phút) |
| `/pf` | Kích hoạt chế độ Thất bại Có ích (Productive Failure — tự thiết kế trước khi học) |
| `/defend` | Chế độ Đảo Vai (Protégé / Design Review): tự bảo vệ kiến trúc trước phản biện |
| `/assets` | Tạo trực tiếp tài nguyên học tập (Flashcard FSRS/Anki, Cheatsheet, Concept Map) |
| `/direct` | Tạm tra cứu đáp án thẳng 1 lần rồi quay lại chế độ gia sư |

---

## Hệ Thống Lưu Tiến Độ & Ghi Chép Lộ Trình Học Cục Bộ (Hai Lớp)

Cấu hình chi tiết nằm tại [resources/learning-config.yaml](./resources/learning-config.yaml) với khóa cứng `scope: local_subject_root` và `forbid_global_storage: true` (**chỉ lưu cục bộ trong đúng 1 thư mục môn học, cấm tuyệt đối lưu global**):

1. **`<môn>/LEARNING_STATE.md`** *(Bảng điều phối — [Module 10](./references/10-learning-progress-management.md))*:
   - Tự tạo khi bắt đầu lộ trình học mới; lưu Skill Map (Level 0–5), Misconception Autopsy Log, lịch ôn FSRS, Bằng chứng bài làm, Nhật ký phiên và **Kế hoạch Thực thi NẾU–THÌ** (Implementation Intention).
   - Khi nhập bảng kỹ năng từ agent khác, gửi nguyên bảng kèm `/save`: gia sư giữ điểm đã báo, ghi nguồn và gắn nhãn `Chờ kiểm chứng` cho phần thiếu bằng chứng.
2. **`<môn>/LEARNING_NOTES.md`** *(Sổ tay tri thức kiến tạo — [Module 11](./references/11-evidence-based-learning-notes.md))*:
   - Không chép nguyên văn và không để AI đổ bài giảng dài. Lưu Bản đồ lộ trình chặng, Bản đồ Khái niệm / Ma trận đối chiếu do người học tự nối, **Thẻ Ghi Chép Dạng Câu Hỏi Mồi** (≤ 10 dòng/thẻ), và **Nhật ký Phản tư Phai Dần** theo Level (Level 0–2: 3 câu gợi dẫn → Level 3: 1–2 câu → Level 4–5: tự đúc kết trade-off).

---

## Tổng Hợp & Kế Thừa Từ Các Nguồn Mở & Khoa Học Nhận Thức

1. **`janestreet/agent_skills` (`socratic-tutor`)**: Intent Guard, phân rã 4–10 subskills, chẩn đoán đầu vào, thang đo Level 0–5, quy tắc 1 câu hỏi/lượt, ôn tập ngắt quãng và đánh giá tổng hợp.
2. **OpenAI Study Mode & Claude Learning Mode**: Quy tắc không làm hộ bài, thay đổi nhịp tương tác, và Chế độ Kép (Tutor nghiêm ngặt vs. Tạo tài nguyên học tập trực tiếp).
3. **`talhapythoneer/anti-sycophancy-prompt` & `izkreny/agentifico`**: Kỷ luật chống nịnh hót, chống đầu hàng sớm khi người học đòi đáp án, ví dụ đối chiếu Tốt/Xấu.
4. **`lyndonkl/claude` (`memory-retrieval-learning`) & FSRS**: Gợi nhớ chủ động có trọng số tự tin và lập lịch ôn tập chống đường cong quên lãng.
5. **`cyperx84/claude-skills-mental-models`**: Tư duy theo mô hình đa ngành (First Principles, Inversion) và cảnh báo điểm mù của mô hình.
6. **`github/awesome-copilot` (`mentoring-juniors`) & `RoundTable02/tutor-skills`**: Thang gợi ý phân bậc (Graded Hint Ladder) và lưu trạng thái học tập cục bộ theo từng thư mục môn học.
7. **Khoa học nhận thức & Ghi chép thực chứng**:
   - *Học & Dạy:* Bloom (1984), Bjork & Bjork (1994/2011), Kapur (2008/2016), Chi & Wylie (2014), Ericsson (1993), Sweller & Kalyuga (1988/2003), Roediger & Karpicke (2006), Dunlosky et al. (2013), Metcalfe (2017), Paivio (1990).
   - *Ghi chép lộ trình & Tự điều chỉnh:* Zimmerman (2002), Harkin et al. (2016), Gollwitzer & Sheeran (2006 — Implementation Intentions, d = 0.65), Fiorella & Mayer (2016 — Generative Learning SOI), Nückles et al. (2020 — Freiburg Self-Regulated Journal Writing & Prompt Fading), Jansen, Lakens & IJsselsteijn (2017 — Cognitive Costs & Benefits of Note-Taking), Mueller & Oppenheimer (2014) / Miyatsu et al. (2018) / Morehead et al. (2019), Schroeder et al. (2018 — Concept Mapping Meta-Analysis, g = 0.72), Bangert-Drowns et al. (2004 — Writing-to-Learn Meta-Analysis).
