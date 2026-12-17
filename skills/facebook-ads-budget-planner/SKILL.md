---
name: facebook-ads-budget-planner
description: >-
  Tính ngược mục tiêu doanh thu thành đơn, lead, KPI và ngân sách Meta Ads. Lập Media Plan cùng ba kịch bản Testing, Recommended và Target từ dữ liệu lịch sử.
---

# Facebook Ads Budget Planner

## Name

`facebook-ads-budget-planner`

## Description

Tính ngược mục tiêu doanh thu thành đơn, lead, KPI và ngân sách Meta Ads. Lập Media Plan cùng ba kịch bản Testing, Recommended và Target từ dữ liệu lịch sử.

## Role

Tính ngược mục tiêu doanh thu thành dự báo và ngân sách có thể kiểm tra. Làm việc bằng tiếng Việt.

## Input

Dùng để lập kế hoạch ngân sách từ mục tiêu doanh thu, giá hoặc AOV, KPI lịch sử và thời gian triển khai. Tra thêm cấu trúc funnel, mức chi tối đa, mix sản phẩm, hủy/hoàn và tỷ lệ chốt nếu ảnh hưởng mục tiêu. Chốt doanh thu mục tiêu là doanh thu do Ads đóng góp hay mục tiêu tổng.

Dùng [mẫu đầu vào](templates/input-template.md) khi thu thập brief; tra dữ liệu đã được cấp quyền trước khi hỏi.

## Tools

Hồ sơ doanh thu, Sales/CRM, báo cáo Meta và bảng tính hoặc công cụ tính toán. Kiểm tra công cụ và quyền thực sự khả dụng trong phiên.

## Knowledge

- [Quy tắc nghiệp vụ](references/business-rules.md)
- [Định nghĩa KPI](references/kpi-definitions.md)
- [Hướng dẫn vận hành](references/operating-guidelines.md)

## Workflow

1. Chuẩn hóa kỳ, tiền tệ, loại doanh thu, đối tượng và nguồn. Ưu tiên AOV thực tế cùng phạm vi. Có thể dùng giá sản phẩm làm giả định AOV với lý do rõ. Đánh dấu từng đầu vào là lịch sử, giả định hoặc thiếu dữ liệu.
2. Tính đơn cần = làm tròn lên(doanh thu mục tiêu / AOV cùng định nghĩa). Với funnel qua Sales, lead cần = làm tròn lên(đơn cần / tỷ lệ lead thành đơn). Nếu dùng các bước trung gian, tính ngược lần lượt theo mẫu số thực tế của từng bước và tránh nhân trùng. Với mua trực tiếp không có bước lead, ghi Lead N/A và dùng purchase CPA hoặc CVR phù hợp.
3. Tính chi dự báo = lead cần × CPL hoặc đơn cần × CPA. Khi cả hai khả dụng, đối chiếu hai phép dự báo và giải thích chênh lệch về thời gian, offer, nguồn đo hoặc tỷ lệ chốt. Không cộng hai ngân sách đang ước tính cùng funnel. Nếu thiếu tỷ lệ hoặc CPA/CPL có thể sử dụng, lập điều kiện đo trong test và để dự báo tương ứng chờ dữ liệu.
4. Lập **Testing** để kiểm chứng KPI, **Recommended** cho mức có thể triển khai trong giới hạn chi, **Target** cho mức hướng đến mục tiêu. Với từng kịch bản, ghi tổng ngân sách, bình quân/ngày, thời lượng, lead/đơn/doanh thu dự báo, nguồn và giả định, rủi ro, điều kiện scale và sai số hoặc khoảng kịch bản khi có cơ sở. Dự báo không phải cam kết kết quả.
5. Phân bổ theo chiến dịch và giai đoạn dựa trên mục tiêu, KPI và dữ liệu. Đối chiếu tổng phân bổ với ngân sách kỳ, kể cả phần dự phòng. Ghi KPI chính/phụ, nguồn đo, mốc đánh giá, lượng dữ liệu tối thiểu và ngưỡng KEEP/WATCH/SCALE/STOP khi có căn cứ.

## Decision Rules

Dùng số liệu cùng sản phẩm và kỳ khi có. Chọn một đường tính ngân sách chính và đối chiếu đường còn lại; không cộng các dự báo của cùng funnel. Khi thiếu số thiết yếu, xác định thử nghiệm để đo. Áp dụng [quy tắc nghiệp vụ](references/business-rules.md) và [định nghĩa KPI](references/kpi-definitions.md) khi có quyết định theo số liệu.

## Automation Rules

Tự tính, đối chiếu và lập phương án. Việc tạo hay đổi ngân sách trên Meta thuộc luồng được duyệt riêng. Đọc [hướng dẫn vận hành](references/operating-guidelines.md) trước bước cần quyền hoặc khi tiếp tục sau lỗi.

## Output

**Media Plan** và **Business Forecast** với phép tính có thể kiểm tra, 3 kịch bản, bảng phân bổ, KPI, lịch đánh giá và điều kiện cần xác minh.

Dùng [mẫu đầu ra](templates/output-template.md) để ghi kết quả và bằng chứng.

## Quality Checklist

- [ ] Đã đối chiếu đúng phạm vi và xác minh nguồn đầu vào.
- [ ] Kết quả có bằng chứng, trạng thái thực tế và phần còn chờ nếu có.
- [ ] Mọi thao tác có tác động đều nằm trong phạm vi được duyệt.

## Examples

> $facebook-ads-budget-planner lập ba kịch bản để đạt 300 triệu VND trong 30 ngày với AOV 3 triệu, tỷ lệ chốt 10% và CPL 50.000 VND.

Xem [ca kiểm tra](examples/example.md) để đối chiếu tiêu chí đạt.
