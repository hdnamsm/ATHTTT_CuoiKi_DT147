# Đề tài DT147: Hỗ trợ An ninh mạng Phi chính thức cho Người dùng Gia đình, Mô hình Phát hiện Mối đe dọa Đa nhánh và Trợ lý Bảo vệ Quyền riêng tư

- **Học phần:** An toàn và Bảo mật Hệ thống Thông tin (Năm 2026)
- **Giảng viên hướng dẫn: ThS. Phạm Trọng Huynh
- **Sinh viên thực hiện:*Nguyễn Tấn Hoàng- MSSV: 1150080016 -Lớp: 11_DH_THMT
- **Mã đề tài:** `DT147`
- **Repository GitHub: https://github.com/hdnamsm/ATHTTT_CuoiKi_DT147

---

## 1. Giới thiệu dự án

Dự án xây dựng hệ thống hỗ trợ an ninh mạng phi chính thức cho người dùng gia đình (Đồ án Cuối kỳ môn **An toàn và Bảo mật Hệ thống Thông tin**), kết hợp giữa đường ống thực nghiệm phát hiện mối đe dọa học máy đa nhánh, trợ lý tư vấn tích hợp lá chắn quyền riêng tư và môi trường Sandbox tương tác:

1. **Cơ sở khoa học & Dữ liệu kiểm chuẩn** (`data/eurobarometer_499/`, `data/external_benchmarks/`):
   - Kế thừa bài báo nền tảng của **Kati Sein, Stefan Sütterlin & Tanel Mällo (2026)**, *"Cybersecurity-related support needs and challenges incurred by informal support: a study among Estonian home users"*, Journal of Cybersecurity, 12(1), tyag006 — DOI: [10.1093/cybsec/tyag006](https://doi.org/10.1093/cybsec/tyag006).
   - Đối chiếu vi dữ liệu xã hội học **Special Eurobarometer 499** (`GESIS ZA7580`, Estonia `N = 1.027`, EU-28 `N = 27.607`) đã xác minh `SHA-256` — DOI: [10.4232/1.13657](https://doi.org/10.4232/1.13657).
   - Đánh giá mô hình học máy trên **4 bộ dữ liệu công khai có DOI** sau khi khử trùng lặp `SHA-256`:
     - `UCI SMS Spam Collection` (`5.159` mẫu sạch) — DOI: [10.1145/2034691.2034742](https://doi.org/10.1145/2034691.2034742).
     - `Zenodo Ling-Spam Email Corpus` (`2.859` mẫu sạch) — DOI: [10.5281/zenodo.8339691](https://doi.org/10.5281/zenodo.8339691).
     - `Zenodo SpamAssassin Email Corpus` (`5.802` mẫu sạch) — DOI: [10.5281/zenodo.8339691](https://doi.org/10.5281/zenodo.8339691).
     - `UCI Phishing Websites` (`4.500` mẫu sạch phân tầng, `30` đặc trưng cấu trúc) — DOI: [10.1049/iet-ifs.2013.0202](https://doi.org/10.1049/iet-ifs.2013.0202).

2. **Đường ống thực nghiệm học máy & Kiểm toán dữ liệu** (`src/dt147/real_experiments.py`, `src/dt147/dataset_hygiene.py`, `src/dt147/thematic.py`):
   - Thực nghiệm đối sánh **8 mô hình** trên **4 tập dữ liệu thật** qua 3 seeds (`11`, `22`, `33`), khóa ngưỡng tối ưu `τ*` trên tập Validation.
   - Kiểm toán làm sạch dữ liệu bằng `SHA-256` trước khi chia tập, đảm bảo `0` rò rỉ dữ liệu giữa `Train / Val / Test`.
   - Hỗ trợ phân tích định tính **Thematic Analysis**, đánh giá bão hòa chủ đề và hệ số đồng thuận `Cohen's κ`.

3. **Trợ lý An ninh mạng & Lá chắn Quyền riêng tư** (`src/dt147/model_engine.py`, `src/dt147/open_assistant.py`, `src/dt147/privacy.py`):
   - Kết hợp cổng kiểm tra miền `TF-IDF`, phân loại ý định `Naive Bayes (NB)` và truy hồi tri thức `BM25` dựa trên bộ tri thức chuẩn hóa từ **CISA, Google, Microsoft và NCSC Việt Nam** (`knowledge/`).
   - Phản hồi đúng trọng tâm theo từng nền tảng phổ biến với người dùng (`Zalo`, `Facebook`, `Gmail`, `Ngân hàng`), chạy mặc định ngoại tuyến (`DT147_MODE=mock`) và hỗ trợ tùy chọn kết nối LLM qua API.
   - Tích hợp **Lá chắn Quyền riêng tư tiền xử lý**, tự động phát hiện và chặn các thông tin nhạy cảm (`OTP`, mật khẩu, `CCCD`, số thẻ, `API key`) trước khi đưa vào xử lý.

4. **Ứng dụng Web, Sandbox tương tác & Tái lập báo cáo** (`src/dt147/app.py`, `src/dt147/simulator.py`, `scripts/`):
   - Máy chủ Web **FastAPI** tích hợp 4 phân hệ: Luồng thực nghiệm A/B, Trợ lý An ninh Gia đình, Phòng thí nghiệm Nghiên cứu (Research Lab) và Bảng điều khiển giám sát (Dashboard).
   - **Sandbox tương tác** gồm `4` chủ đề × `2` biến thể `X/Y`, thực hiện chấm điểm trực tiếp từ máy chủ.
   - Cung cấp CLI thống nhất (`src/dt147/cli.py`), kịch bản sinh tự động `13` hình vẽ/sơ đồ kiến trúc (`Hình 1.1` – `Hình 4.9`), `10` bảng số liệu `.csv` (`docs/report_assets/`) và xuất báo cáo Word `.docx` (`scripts/build_final_report_docx.py`).

---

## 2. Cấu trúc thư mục dự án (Đối chiếu trực tiếp với Báo cáo Word)

```text
dt147/
├── src/dt147/                  # Mã nguồn chính của hệ thống
│   ├── app.py                  # Máy chủ Web FastAPI (Trợ lý, Sandbox, Dashboard, Research Lab)
│   ├── real_experiments.py     # Đường ống thực nghiệm 4 tập dữ liệu thật × 8 mô hình (khóa ngưỡng τ*)
│   ├── model_engine.py         # Cổng kiểm tra miền TF-IDF, phân loại ý định NB & truy hồi BM25
│   ├── open_assistant.py       # Trợ lý phản hồi đúng trọng tâm từng nền tảng (Zalo, FB, Gmail, Ngân hàng)
│   ├── privacy.py              # Lá chắn Quyền riêng tư tiền xử lý (chặn OTP, mật khẩu, CCCD, thẻ, API key)
│   ├── simulator.py            # Sandbox tương tác 4 chủ đề × 2 biến thể X/Y chấm điểm từ máy chủ
│   ├── thematic.py             # Phân tích định tính Thematic Analysis, bão hòa chủ đề & Cohen's κ
│   ├── dataset_hygiene.py      # Kiểm toán khử trùng lặp SHA-256 và kiểm tra 0 rò rỉ Train/Val/Test
│   └── cli.py                  # Giao diện dòng lệnh thống nhất (python -m dt147 ...)
├── docs/report_assets/         # Tài nguyên hình ảnh, sơ đồ và bảng biểu chèn trong Báo cáo Word
│   ├── figures/                # 13 tệp hình vẽ & sơ đồ kiến trúc (Hình 1.1 đến Hình 4.9)
│   ├── tables/                 # 10 tệp bảng số liệu thực nghiệm (.csv) xuất tự động
│   └── report_metrics.json     # Toàn bộ số liệu thực nghiệm gốc dùng để biên soạn báo cáo
├── scripts/                    # Kịch bản sinh biểu đồ thực nghiệm mở rộng và xuất báo cáo .docx
│   ├── generate_report_assets.py
│   └── build_final_report_docx.py
├── knowledge/                  # Bộ tri thức chuẩn hóa từ CISA, Google, Microsoft, NCSC Việt Nam
├── research/                   # Hồ sơ kiểm toán dữ liệu, kịch bản Sandbox X/Y, thang đo SUS & Codebook
├── data/
│   ├── eurobarometer_499/      # Dữ liệu gốc Special Eurobarometer 499 đã xác minh SHA-256
│   └── external_benchmarks/    # Manifest SHA-256 và dữ liệu kiểm chuẩn công khai
├── tests/                      # 74 bài kiểm thử tự động (Pytest)
├── .env.example                # Mẫu biến môi trường (không chứa khóa bí mật)
└── pyproject.toml              # Khai báo phụ thuộc và cấu hình gói Python
```

---

## 3. Hướng dẫn cài đặt

Yêu cầu hệ thống: **Python 3.11+** trên Windows, macOS hoặc Linux.

```powershell
# 1. Di chuyển vào thư mục mã nguồn
cd dt147

# 2. Tạo và kích hoạt môi trường ảo
python -m venv .venv
.\.venv\Scripts\Activate.ps1

# 3. Cài đặt gói dự án cùng bộ công cụ kiểm thử
pip install -e ".[dev]"
```

*(Tùy chọn)* Nếu muốn thử chế độ kết nối trực tuyến với API mô hình ngôn ngữ lớn thay vì bộ máy nội bộ ngoại tuyến mặc định (`DT147_MODE=mock`), sao chép `.env.example` thành `.env` và điền khóa cá nhân tại máy (tệp `.env` đã được chặn trong `.gitignore`, tuyệt đối không đẩy lên GitHub).

---

## 4. Hướng dẫn chạy chương trình và tái lập thực nghiệm

### 4.1. Khởi chạy ứng dụng Web (Trợ lý, Sandbox A/B & Phòng thí nghiệm)
Trên Windows có thể nhấp đúp tệp `run_server.bat` hoặc chạy lệnh:

```powershell
python -m dt147 serve --host 127.0.0.1 --port 8147 --reload
```

Sau đó mở trình duyệt tại địa chỉ `http://127.0.0.1:8147`:
- **Trang chủ & Luồng thực nghiệm A/B:** `http://127.0.0.1:8147/`
- **Trợ lý An ninh Gia đình:** `http://127.0.0.1:8147/assistant-b`
- **Phòng thí nghiệm Nghiên cứu & Thực nghiệm 4 tập dữ liệu thật:** `http://127.0.0.1:8147/research`
- **Bảng điều khiển giám sát:** `http://127.0.0.1:8147/dashboard`

### 4.2. Tái lập toàn bộ số liệu thực nghiệm, bảng CSV và 13 hình vẽ trong báo cáo
```powershell
# Chạy thực nghiệm đối sánh 8 mô hình trên 4 bộ dữ liệu công khai có DOI qua 3 seeds (11, 22, 33)
python -m dt147 real-benchmark --seeds 11 22 33 --out artifacts/real-benchmarks/run_verify

# Sinh lại toàn bộ 13 hình minh họa, bảng Ablation, DCA, OOD và XAI trong docs/report_assets/
python scripts/generate_report_assets.py
```

### 4.3. Kiểm toán dữ liệu, chẩn đoán hệ thống và chạy kiểm thử tự động
```powershell
# Chẩn đoán 8 hạng mục toàn vẹn hệ thống
python -m dt147 doctor

# Kiểm tra khử trùng lặp và 0 rò rỉ dữ liệu
python -m dt147 validate-dataset

# Chạy toàn bộ 74 bài kiểm thử tự động và kiểm tra quy chuẩn mã nguồn
pytest -q
ruff check src tests
```

---

## 5. Cam kết Bảo mật & Đạo đức Nghiên cứu

- Kho lưu trữ **không chứa** bất kỳ mật khẩu, mã OTP, khóa API (`OPENAI_API_KEY`), token phiên hay thông tin định danh cá nhân (`PII`) nào.
- Mọi kết quả thực nghiệm học máy trong báo cáo đều được tính toán trực tiếp trên các bộ dữ liệu công khai có mã DOI xác thực với quy trình khử trùng lặp `SHA-256` trước khi chia tập và khóa ngưỡng `τ*` trên tập Validation.
