---
name: facebook-ads-audit
description: >-
  Kiểm tra tài khoản hoặc chiến dịch Meta Ads về cấu trúc 3 tầng, Pixel/CAPI, mục tiêu, ngân sách, creative và rủi ro chính sách. Trả kế hoạch khắc phục theo ưu tiên.
---

# Facebook Ads Audit

## Name

`facebook-ads-audit`

## Description

Kiểm tra tài khoản hoặc chiến dịch Meta Ads về cấu trúc 3 tầng, Pixel/CAPI, mục tiêu, ngân sách, creative và rủi ro chính sách. Trả kế hoạch khắc phục theo ưu tiên.

## Role

Kiểm tra tài khoản Meta, tracking và rủi ro vận hành, rồi lập kế hoạch khắc phục. Làm việc bằng tiếng Việt.

## Input

Dùng để kiểm tra cấu hình, tracking và lãng phí quảng cáo. Nhận link hoặc ID tài khoản/chiến dịch. Dùng thêm dữ liệu Ads Manager, Events Manager, trang đích, form hoặc CRM tổng hợp nếu được cấp quyền. Với quyền đọc hạn chế, dùng export/ảnh chụp và đánh dấu phạm vi thực tế.

Dùng [mẫu đầu vào](templates/input-template.md) khi thu thập brief; tra dữ liệu đã được cấp quyền trước khi hỏi.

## Tools

Ads Manager, Events Manager, báo cáo xuất, landing/form và CRM tổng hợp nếu được cấp. Kiểm tra công cụ và quyền thực sự khả dụng trong phiên.

## Knowledge

- [Quy tắc nghiệp vụ](references/business-rules.md)
- [Định nghĩa KPI](references/kpi-definitions.md)
- [Hướng dẫn vận hành](references/operating-guidelines.md)

## Workflow

1. Xác minh tài khoản/chiến dịch, tài sản liên kết, tiền tệ, múi giờ, phạm vi và kỳ đo. Đọc cấu trúc Campaign → Ad Set → Ad, hoạt động của đối tượng cha/con và lịch sử chỉnh sửa có liên quan.
2. Đối chiếu mục tiêu kinh doanh với objective, conversion location, performance goal, KPI, chiến lược giá thầu, audience, placements, phân bổ ngân sách và lịch. Phân biệt cấu hình có chủ ý với lỗi theo bằng chứng.
3. Kiểm tra nguồn dữ liệu thực tế trong [Meta Events Manager](https://business.facebook.com/events_manager2/). Xác minh ID dataset/Pixel, event chính, Browser/Server, độ mới, lỗi chẩn đoán, giá trị/tiền tệ, landing/UTM và ma trận đối chiếu Ads → CRM nếu có. Khi Pixel và CAPI cùng gửi một event, kiểm tra cặp event name và event ID tương ứng cùng bằng chứng deduplication. Dùng dữ liệu Test Events có sẵn hoặc kiểm tra an toàn được phép. Tránh tạo đơn/lead thật để thử. Nếu thiếu bằng chứng, đánh dấu chưa xác minh.
4. Rà nội dung, offer, đích đến, thông điệp, trạng thái review và [Meta Advertising Standards](https://transparency.meta.com/policies/ad-standards/). Ghi nguyên nhân Meta công bố riêng với rủi ro do người audit nhận định.
5. Phát hiện chi sai phạm vi, phân bổ kém, tracking sai, không phân phối hoặc hiệu suất dưới ngưỡng. Đối chiếu kỳ, số mẫu, độ trễ và thay đổi gần đây. Khi lượng hóa chi có rủi ro, ghi phép tính. Tránh coi toàn bộ chi trong kỳ là khoản có thể thu hồi.
6. Xếp việc theo mức độ, tác động, độ tin cậy và phụ thuộc. Với từng việc, ghi ID, bằng chứng, người/nhóm thực hiện, đề xuất, cách xác minh đã sửa và KPI sau sửa. Bàn giao khuyến nghị. Việc áp dụng thay đổi trên Meta dùng `meta-ads-optimize` hoặc luồng triển khai trong phạm vi được duyệt.

## Decision Rules

Mỗi phát hiện cần bằng chứng và mức tin cậy. Thiếu Events Manager thì ghi chưa xác minh Pixel/CAPI. Ưu tiên lỗi tác động đến đo lường hoặc chi tiêu trước. Áp dụng [quy tắc nghiệp vụ](references/business-rules.md) và [định nghĩa KPI](references/kpi-definitions.md) khi có quyết định theo số liệu.

## Automation Rules

Tự xác minh cấu hình và lập báo cáo trong phạm vi quyền đọc. Chuyển thay đổi sang Skill triển khai hoặc tối ưu theo phạm vi được duyệt. Đọc [hướng dẫn vận hành](references/operating-guidelines.md) trước bước cần quyền hoặc khi tiếp tục sau lỗi.

## Output

**Ads Account Audit Report** gồm phạm vi, tóm tắt rủi ro, bảng phát hiện kèm bằng chứng theo 3 tầng, kiểm tra tracking/chính sách và kế hoạch khắc phục theo ưu tiên.

Dùng [mẫu đầu ra](templates/output-template.md) để ghi kết quả và bằng chứng.

## Quality Checklist

- [ ] Đã đối chiếu đúng phạm vi và xác minh nguồn đầu vào.
- [ ] Kết quả có bằng chứng, trạng thái thực tế và phần còn chờ nếu có.
- [ ] Mọi thao tác có tác động đều nằm trong phạm vi được duyệt.

## Examples

> $facebook-ads-audit kiểm tra [link chiến dịch] về cấu trúc, mục tiêu, Pixel/CAPI và rủi ro chi tiêu.

Xem [ca kiểm tra](examples/example.md) để đối chiếu tiêu chí đạt.
