# Hướng dẫn sử dụng

## Chuẩn bị một chiến dịch Messenger

Gọi `$facebook-ads-agent`, gửi link bài, mục tiêu **hội thoại Messenger**, ngân sách tổng hoặc ngày, tiền tệ và lịch. Gửi Account/Page nếu hệ thống có nhiều lựa chọn. Agent chuẩn bị cấu hình Campaign → Ad Set → Ad và mẫu chat; xác minh bài gốc, đích đến và ngân sách. Khi duyệt, xác định phạm vi tạo và phát hành. Lấy ID từng tầng để theo dõi. Kiểm tra impressions trước khi xác nhận đã phân phối.

## Tối ưu một chiến dịch có sẵn

Gọi `$meta-ads-optimize` với Campaign ID hoặc link. Agent đọc kỳ dữ liệu, trạng thái phân phối, KPI và lần thay đổi gần nhất. Để bật tự tối ưu, chỉ định tài khoản, đối tượng, hành động, ngưỡng đủ dữ liệu, mức chỉnh tối đa/lần và tổng, khoảng nghỉ và thời hạn. Mọi mục ngoài giới hạn quay về bản duyệt.

## Tạo dashboard

Gọi `$meta-ads-report` và gửi CSV, XLSX, Google Sheet hoặc ID tài khoản có quyền đọc. Chỉ định kỳ và KPI nếu có. Dashboard thể hiện phạm vi nguồn, chi tiêu, kết quả, xu hướng và việc ưu tiên. Khi thiếu doanh thu hoặc mẫu số bằng 0, KPI liên quan hiển thị N/A.

## Giám sát và tổng kết

Với `$facebook-ads-monitoring`, cung cấp tài khoản, lịch, múi giờ, ngưỡng và kênh nhận. Xác nhận lịch bằng trạng thái của bộ lập lịch. Sau một kỳ, dùng `$facebook-ads-knowledge` để tổng kết KPI, Winning Ads, test thất bại và benchmark. Giao rõ việc đồng bộ Second Brain nếu cần.

Khi làm riêng một bước, xem biểu mẫu vào/ra kèm mỗi `SKILL.md`. Với một chiến dịch trực tiếp, bắt đầu ở quyền đọc để xác nhận đúng tài sản trước.
