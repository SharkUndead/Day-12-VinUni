# BÁO CÁO TỔNG KẾT TOÀN DIỆN - DAY 12: CLOUD INFRASTRUCTURE & DEPLOYMENT

**Sinh viên:** Nguyễn Duy Hiếu  
**Mã sinh viên:** 2A202600153  
**Học phần:** VinUni AI Project - Hạ tầng Cloud và Triển khai hệ thống AI  

---

## 1. Giới thiệu
Báo cáo này tổng kết quá trình học tập và thực hành trong học phần Day 12, từ việc xây dựng ứng dụng AI đơn giản tại Localhost cho đến khi triển khai một hệ thống AI Agent có khả năng mở rộng, bảo mật và đạt tiêu chuẩn Production trên Cloud.

---

## 2. Chi tiết các giai đoạn triển khai (6 Parts)

### Part 1: Từ Localhost đến Production (12-Factor App)
- **Vấn đề:** Các ứng dụng thường gặp lỗi "it works on my machine" do hardcode cấu hình và thiếu các cơ chế kiểm tra sức khỏe hệ thống.
- **Giải pháp:** Áp dụng các nguyên tắc 12-Factor:
    - Chuyển cấu hình (API Key, Port) sang biến môi trường (`.env`).
    - Triển khai endpoint `/health` để giám sát trạng thái.
    - Xử lý tín hiệu dừng (`Graceful Shutdown`) để không làm gián đoạn request của người dùng.

### Part 2: Docker - Đóng gói Container
- **Kỹ thuật:** Sử dụng Docker để đảm bảo môi trường chạy đồng nhất.
- **Tối ưu hóa:**
    - So sánh **Single-stage** (image nặng ~800MB) và **Multi-stage build** (image nhẹ ~160MB).
    - Sử dụng `python:3.11-slim` làm base image để giảm diện tích tấn công và tăng tốc độ deploy.
    - Quản lý đa dịch vụ với **Docker Compose**.

### Part 3: Tùy chọn Triển khai Cloud (Cloud Deployment)
- **Nền tảng thực hành:** Railway, Render và giới thiệu về Cloud Run (GCP).
- **Kỹ thuật:** 
    - Triển khai qua kết nối GitHub (Auto-deploy).
    - Sử dụng **Infrastructure as Code (IaC)** với file `render.yaml` để tự động hóa việc khởi tạo server và database.

### Part 4: API Gateway & Bảo mật
- **Lớp bảo vệ (Guardrails):**
    - **Authentication:** Triển khai API Key và JWT (JSON Web Token) để xác thực người dùng.
    - **Rate Limiting:** Giới hạn số lượng request/phút để chống spam.
    - **Cost Guard:** Theo dõi và giới hạn ngân sách (Budget) sử dụng LLM, bảo vệ tài chính cho dự án.

### Part 5: Mở rộng & Độ tin cậy (Scaling & Reliability)
- **Kiến trúc Stateless:** 
    - Loại bỏ việc lưu session trong bộ nhớ RAM của instance.
    - Sử dụng **Redis** làm database tập trung để lưu trữ lịch sử hội thoại (Session History).
- **Lợi ích:** Cho phép hệ thống scale lên nhiều instance (Replicas) mà người dùng vẫn duy trì được ngữ cảnh trò chuyện dù request được gửi đến bất kỳ instance nào.

### Part 6: Dự án Hoàn chỉnh (Lab Complete)
- **Tổng hợp:** Kết hợp tất cả các kỹ thuật trên vào một project duy nhất.
- **Tính năng bổ sung:**
    - **Structured Logging (JSON):** Log định dạng máy đọc được, phục vụ phân tích dữ liệu lớn.
    - **Nginx Load Balancer:** Cấu hình điều phối tải thực tế giữa các container.
    - **Production Readiness Check:** Vượt qua bộ tiêu chuẩn 20 tiêu chí kiểm tra độ sẵn sàng của ứng dụng.

---

## 3. Kết quả đạt được
- **Hệ thống hoàn chỉnh:** Một AI Agent có khả năng xử lý hội thoại đa lượt, bảo mật đa lớp và sẵn sàng chạy trên hạ tầng Cloud thực tế.
- **Chỉ số tối ưu:** 
    - Docker image size: `< 200MB`.
    - Production Readiness Score: `100%`.
    - Khả năng chịu tải: Có thể scale ngang không giới hạn nhờ Redis.

## 4. Kết luận
Qua 6 giai đoạn của Day 12, tôi đã nắm vững quy trình chuyển đổi một mô hình AI từ môi trường nghiên cứu sang một sản phẩm phần mềm thực thụ. Việc kết hợp giữa Docker, Redis và các giải pháp Cloud không chỉ giúp hệ thống ổn định mà còn tối ưu hóa chi phí vận hành và nâng cao trải nghiệm người dùng.

---
*Hà Nội, ngày 17 tháng 04 năm 2026*  
**Người thực hiện**  
**Nguyễn Duy Hiếu**
