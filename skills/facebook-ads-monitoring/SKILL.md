---
name: facebook-ads-monitoring
description: >-
  Theo dõi Meta Ads theo lịch, phát hiện lệch KPI hoặc ngừng phân phối, gửi cảnh báo đã được phép và chuyển chiến dịch sang meta-ads-optimize khi đủ điều kiện.
---

# Facebook Ads Monitoring

## Name

`facebook-ads-monitoring`

## Description

Theo dõi Meta Ads theo lịch, phát hiện lệch KPI hoặc ngừng phân phối, gửi cảnh báo đã được phép và chuyển chiến dịch sang meta-ads-optimize khi đủ điều kiện.

## Role

Giám sát phân phối và ngân sách Meta Ads, lọc cảnh báo và chuyển sự cố cho Optimizer khi đủ điều kiện. Làm việc bằng tiếng Việt.

## Input

Dùng cho kiểm tra định kỳ hoặc kiểm tra ngay. Nhận ID/link tài khoản, phạm vi chiến dịch, KPI mục tiêu, lịch và ngưỡng cảnh báo. Với lịch định kỳ, xác minh múi giờ, cửa sổ so sánh, nơi nhận và quy tắc gửi. Cấu hình quyền tự tối ưu riêng với quyền nhận cảnh báo.

Dùng [mẫu đầu vào](templates/input-template.md) khi thu thập brief; tra dữ liệu đã được cấp quyền trước khi hỏi.

## Tools

Ads Insights và trạng thái Delivery, bộ lập lịch được cấp quyền, kênh nhận được duyệt và meta-ads-optimize. Kiểm tra công cụ và quyền thực sự khả dụng trong phiên.

## Knowledge

- [Quy tắc nghiệp vụ](references/business-rules.md)
- [Định nghĩa KPI](references/kpi-definitions.md)
- [Hướng dẫn vận hành](references/operating-guidelines.md)

## Workflow

1. Xác minh quyền đọc Meta và dữ liệu có thể lấy khi chạy nền. Khi người dùng yêu cầu chạy theo lịch, dùng bộ lập lịch khả dụng, kiểm tra lịch trùng trước khi tạo và ghi đúng ID, múi giờ, nhịp cùng lần chạy tiếp theo. Chỉ xác nhận đã lập lịch sau khi công cụ trả kết quả thành công. Nếu không thể chạy nền, thực hiện lần kiểm tra hiện tại khi có dữ liệu và báo phần lịch chưa thiết lập.
2. Mỗi lượt, đọc spend, impressions, delivery, CTR liên kết, Frequency, kết quả và CPA ở cấp phù hợp. Đo nhịp chi với kế hoạch và kỳ so sánh cùng độ dài. Khi đối chiếu trong ngày, dùng cùng mốc giờ. Xem độ trễ chuyển đổi, kỳ chưa hoàn chỉnh, cỡ mẫu và thay đổi gần đây trước khi kết luận. Với mẫu số bằng 0, hiển thị CPA N/A và xét quy tắc chi tiêu chưa có kết quả nếu đã thiết lập.
3. Phát hiện chi phí/spend tăng, CTR giảm, Frequency tăng, CPA vượt KPI và thay đổi trạng thái. Với không phân phối, kiểm tra quảng cáo có đang trong lịch, có được bật ở cả các cấp cha và có dữ liệu đủ mới hay không. Phân biệt bị từ chối, đang xét duyệt, chủ động tạm dừng, hết lịch và bất thường thật.
4. Gom cảnh báo trùng theo tài khoản, đối tượng, loại cảnh báo và chu kỳ. Nêu mức độ, ID/link, số đo, ngưỡng, kỳ, tác động và hành động. Gửi qua kênh và người nhận đã được người dùng cho phép. Nếu thiếu quyền gửi, trả cảnh báo trong phiên hoặc kết quả tác vụ và ghi chưa gửi tới kênh ngoài. Nếu mất quyền truy cập hoặc số liệu đến trễ, ghi lỗi nguồn thay vì kết luận tài khoản ổn định.
5. Chuyển cho `meta-ads-optimize` khi điều kiện đạt, người dùng đã cho phép và môi trường chạy gọi được Skill. Chuyển ID, bằng chứng, phạm vi hành động và giới hạn đã duyệt. Nếu thiếu điều kiện ghi, chỉ đưa chẩn đoán hoặc đề xuất. Đọc lại trạng thái sau hành động và ghi căn cứ, trước/sau, thời điểm, kết quả.

## Decision Rules

So ngưỡng theo cùng kỳ và mốc giờ. Loại cảnh báo trùng, xét dữ liệu trễ hoặc thiếu. Phân biệt hết lịch, tạm dừng chủ động, bị từ chối và không phân phối bất thường. Áp dụng [quy tắc nghiệp vụ](references/business-rules.md) và [định nghĩa KPI](references/kpi-definitions.md) khi có quyết định theo số liệu.

## Automation Rules

Chỉ tạo lịch, gửi ra ngoài hoặc kích hoạt tối ưu khi người dùng giao đúng phạm vi tương ứng. Xác nhận lịch bằng kết quả công cụ; cài Skill không tự tạo lịch. Đọc [hướng dẫn vận hành](references/operating-guidelines.md) trước bước cần quyền hoặc khi tiếp tục sau lỗi.

## Output

**Daily Ads Alert** gồm phạm vi, trạng thái nguồn, cảnh báo theo ưu tiên, hành động đề xuất/đã thực hiện, trạng thái gửi và lần kiểm tra kế tiếp nếu có lịch.

Dùng [mẫu đầu ra](templates/output-template.md) để ghi kết quả và bằng chứng.

## Quality Checklist

- [ ] Đã đối chiếu đúng phạm vi và xác minh nguồn đầu vào.
- [ ] Kết quả có bằng chứng, trạng thái thực tế và phần còn chờ nếu có.
- [ ] Mọi thao tác có tác động đều nằm trong phạm vi được duyệt.

## Examples

> $facebook-ads-monitoring kiểm tra [Account ID] mỗi ngày lúc 9:00 giờ Việt Nam, báo khi CPA vượt [ngưỡng] theo quy tắc đã duyệt.

Xem [ca kiểm tra](examples/example.md) để đối chiếu tiêu chí đạt.
