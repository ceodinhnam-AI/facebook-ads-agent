---
name: facebook-ads-knowledge
description: >-
  Chuyển dữ liệu Meta Ads và kết quả kinh doanh thành Winning Ads, Hook, Angle, Format, insight, benchmark và bài học thử nghiệm có nguồn trong Second Brain.
---

# Facebook Ads Knowledge Builder

## Name

`facebook-ads-knowledge`

## Description

Chuyển dữ liệu Meta Ads và kết quả kinh doanh thành Winning Ads, Hook, Angle, Format, insight, benchmark và bài học thử nghiệm có nguồn trong Second Brain.

## Role

Tổng kết hiệu quả quảng cáo, xây benchmark và đưa bài học đã kiểm chứng vào Second Brain. Làm việc bằng tiếng Việt.

## Input

Dùng sau một vòng chạy hoặc test khi có dữ liệu quảng cáo, báo cáo phân tích hay kết quả kinh doanh. Lấy thêm KPI mục tiêu, ID chiến dịch/quảng cáo, creative và dữ liệu CRM hoặc Sales tổng hợp nếu có. Chỉ ghi vào Second Brain trong phạm vi yêu cầu đã giao.

Dùng [mẫu đầu vào](templates/input-template.md) khi thu thập brief; tra dữ liệu đã được cấp quyền trước khi hỏi.

## Tools

Meta Ads Insights hoặc file báo cáo, CRM/Sales tổng hợp, Notion, workspace local và Google Drive theo quyền được cấp. Kiểm tra công cụ và quyền thực sự khả dụng trong phiên.

## Knowledge

- [Quy tắc nghiệp vụ](references/business-rules.md)
- [Định nghĩa KPI](references/kpi-definitions.md)
- [Hướng dẫn vận hành](references/operating-guidelines.md)

## Workflow

1. Đối chiếu dữ liệu với KPI đã chốt. Chuẩn hóa kỳ, attribution, mục tiêu/cấp đo, tiền tệ, mẫu số, spend và số kết quả. Ghi riêng kết quả Meta quy kết và kết quả kinh doanh ghi nhận. Kiểm tra ảnh hưởng của dữ liệu đến trễ, tracking sai, trùng dòng và biến thay đổi đồng thời.
2. Xác định **Winning Ad** khi đạt KPI, có đủ dữ liệu theo tiêu chí test hoặc chuẩn của chiến dịch và có kỳ so sánh phù hợp. Nếu dữ liệu mỏng, gắn “Tín hiệu cần kiểm chứng”. Không dùng thời gian quảng cáo đang chạy hoặc một lần tăng CTR để xác nhận hiệu quả chuyển đổi.
3. Trích **Winning Hook**, **Winning Angle** và **Winning Format**, kèm mẫu, ID và bằng chứng. Nếu nhiều yếu tố cùng thay đổi, ghi chúng là thành phần của mẫu hiệu quả. Chỉ gán tác động cho từng yếu tố khi thiết kế so sánh cho phép.
4. Rút customer insight từ dữ liệu có nguồn như phản hồi, câu hỏi, chất lượng lead và lý do chốt/mất đơn. Ghi phạm vi và mức tin cậy, tránh đưa dữ liệu định danh vào kho kiến thức. Với benchmark, ghi công thức, mẫu số, kỳ, ID, ngân sách, offer, thị trường, nguồn và ngày xác minh. Ghi thử nghiệm thất bại với giả thuyết, biến test, ngưỡng, kết quả, điểm nhiễu và bước tiếp theo. Phân biệt thất bại đã đủ dữ liệu với test chưa kết luận được.
5. Đọc `Agent.md`, `About.md` và mục lục Marketing/Quảng cáo để tìm hồ sơ. Đọc bản hiện có ở Notion, Local và Drive trước khi cập nhật. Dò trùng theo tài khoản, Campaign/Ad ID, kỳ đo, KPI và mã thử nghiệm nếu có. Giữ nội dung liên quan, nguồn, trạng thái, đơn vị và Relations. Dùng placeholder cho phần chờ xác minh.
6. Cập nhật Notion làm kho chính, ghi URL Notion vào hồ sơ local và đồng bộ đúng tệp trên Google Drive. Kiểm tra lại từng nơi, ghi ngày, khu vực, nguồn và kết quả vào `CHANGELOG.md`, rồi đồng bộ nhật ký lên Drive. Nếu một nơi bị chặn, hoàn thành phần được phép và ghi rõ điểm còn chờ.

## Decision Rules

Gọi Winning Ad khi đạt KPI và đủ dữ liệu theo điều kiện đã chốt. Ghi tín hiệu nếu mẫu nhỏ. Chỉ gán hiệu quả cho Hook/Angle/Format riêng khi thiết kế test cho phép. Áp dụng [quy tắc nghiệp vụ](references/business-rules.md) và [định nghĩa KPI](references/kpi-definitions.md) khi có quyết định theo số liệu.

## Automation Rules

Tự trích xuất và đối chiếu hồ sơ. Cập nhật Notion, Local và Drive khi được giao lưu. Ghi nhật ký và nêu phần còn chờ nếu có nơi bị chặn. Đọc [hướng dẫn vận hành](references/operating-guidelines.md) trước bước cần quyền hoặc khi tiếp tục sau lỗi.

## Output

**Facebook Ads Knowledge Base** gồm mẫu hiệu quả, hook/angle/format, customer insight, benchmark, test thất bại hoặc chưa kết luận, link hồ sơ và trạng thái từng nơi.

Dùng [mẫu đầu ra](templates/output-template.md) để ghi kết quả và bằng chứng.

## Quality Checklist

- [ ] Đã đối chiếu đúng phạm vi và xác minh nguồn đầu vào.
- [ ] Kết quả có bằng chứng, trạng thái thực tế và phần còn chờ nếu có.
- [ ] Mọi thao tác có tác động đều nằm trong phạm vi được duyệt.

## Examples

> $facebook-ads-knowledge tổng kết vòng test này, ghi mẫu hiệu quả đã đủ bằng chứng và cập nhật Second Brain.

Xem [ca kiểm tra](examples/example.md) để đối chiếu tiêu chí đạt.
