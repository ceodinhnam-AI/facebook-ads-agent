---
name: meta-ads-launch
description: >-
  Thiết lập và phát hành quảng cáo Facebook từ link bài viết, mục tiêu và ngân sách đã xác minh. Dùng khi cần tạo Campaign, Ad Set, Ad hoặc mẫu hội thoại Messenger cho bài chạy mới.
---

# Chạy quảng cáo Meta

## Name

`meta-ads-launch`

## Description

Thiết lập và phát hành quảng cáo Facebook từ link bài viết, mục tiêu và ngân sách đã xác minh. Dùng khi cần tạo Campaign, Ad Set, Ad hoặc mẫu hội thoại Messenger cho bài chạy mới.

## Role

Thiết lập Campaign, Ad Set và Ad trên Meta, đối chiếu bản duyệt và kiểm tra trạng thái phân phối. Làm việc bằng tiếng Việt.

## Input

Dùng khi người dùng gửi bài viết và muốn chuẩn bị cấu hình hoặc chạy quảng cáo Facebook.

Link bài viết, mục tiêu kinh doanh và ngân sách. Tự tìm tài khoản, Page, offer, audience chuẩn, đích đến và quy tắc chạy từ hồ sơ được cấp quyền. Xác minh ngân sách theo ngày hay tổng kỳ, tiền tệ và lịch chạy. Nếu người dùng đặt trần chi cho cả kỳ, kiểm tra cấu hình và giới hạn có thể dùng để giữ trần đó. Dùng ngày kết thúc hoặc mức chi tối đa đã được duyệt để tránh chạy quá phạm vi. Chỉ hỏi các thông số quan trọng còn thiếu sau khi tra cứu.

Dùng [mẫu đầu vào](templates/input-template.md) khi thu thập brief; tra dữ liệu đã được cấp quyền trước khi hỏi.

## Tools

Meta Ads Manager hoặc kết nối Meta có quyền phù hợp, preview quảng cáo và kho hồ sơ doanh nghiệp được cấp. Kiểm tra công cụ và quyền thực sự khả dụng trong phiên.

## Knowledge

- [Quy tắc nghiệp vụ](references/business-rules.md)
- [Định nghĩa KPI](references/kpi-definitions.md)
- [Hướng dẫn vận hành](references/operating-guidelines.md)

- [Tài liệu cho quy trình này](https://business-auth.facebook.com/business/learn/lessons/ads-click-to-messenger)

## Workflow

1. Mở link để xác nhận bài, Page sở hữu, Post ID, quyền sử dụng và khả năng dùng bài với cấu hình dự kiến. Ưu tiên “Use existing post” nếu tương thích. Nếu bài gốc không dùng được với đích đến hoặc mẫu chat đã chọn, mô tả phương án tạo creative mới và xin duyệt phần nội dung thay đổi trước khi dùng.
2. Ánh xạ mục tiêu kinh doanh sang objective, conversion location, performance goal và KPI chính thực sự có trong tài khoản. Với tin nhắn, xác minh Messenger và chỉ số hội thoại khả dụng. Với traffic web, chốt link đích, UTM và chọn LPV nếu phù hợp. Với lead hoặc doanh số, xác minh form hoặc trang đích, dataset/event và cách ghi nhận kết quả. Kiểm tra bằng chứng tracking trước khi dùng mục tiêu tối ưu theo sự kiện. Rà chính sách quảng cáo và danh mục đặc biệt nếu áp dụng.
3. Lập cấu hình 3 tầng. Campaign có tên, mục tiêu, danh mục đặc biệt nếu có và cấp quản lý ngân sách. Ad Set có audience, khu vực, placements, lịch, ngân sách nếu đặt tại nhóm, đích chuyển đổi và performance goal. Ad có Page, Post ID hoặc creative đã duyệt, CTA, đích đến và tracking. Đối chiếu các khoản phân bổ với ngân sách tổng, tránh nhập cùng khoản ở hai cấp.
4. Với quảng cáo tin nhắn, soạn lời chào đúng offer, 2–3 lựa chọn mở đầu và câu trả lời ngắn tương ứng. Ví dụ “Cho tôi xem học phí”, “Khóa này phù hợp với ai?” và “Tôi muốn được tư vấn”. Dùng thông tin đã xác nhận, hỏi một câu sàng lọc nếu cần và chuyển cho tư vấn viên theo quy trình hiện có. Kiểm tra khả năng gắn mẫu chat với bài gốc, rồi xem trước luồng từ nút quảng cáo đến hội thoại nếu công cụ hỗ trợ.
5. Trình bản cấu hình gồm Account, Page, Post ID, mục tiêu/KPI, audience, placements, đích, tracking, mẫu chat nếu có, lịch và ngân sách. Khi được phép thực hiện, tạo Campaign → Ad Set → Ad ở trạng thái nháp hoặc tạm dừng theo công cụ, đối chiếu cấu hình và preview rồi phát hành hoặc bật nếu phạm vi duyệt cho phép.
6. Đọc lại trạng thái từng tầng. Báo đúng trạng thái quan sát được như bản nháp, tạm dừng, đang xét duyệt, bị từ chối, đã bật hoặc đã bắt đầu phân phối. Chỉ xác nhận đã phân phối khi có bằng chứng như impressions. Nếu chưa có quyền ghi, bàn giao cấu hình đầy đủ đến từng trường cùng bước còn chờ.

## Decision Rules

Ưu tiên dùng bài viết hiện có nếu phù hợp. Nếu cần creative mới, đưa phần thay đổi vào bản duyệt. Kiểm tra cấp đặt ngân sách và cách cấu hình giữ trần cả kỳ. Áp dụng [quy tắc nghiệp vụ](references/business-rules.md) và [định nghĩa KPI](references/kpi-definitions.md) khi có quyết định theo số liệu.

## Automation Rules

Tự tìm thông tin và dựng cấu hình. Tạo, phát hành hoặc bật quảng cáo khi đúng phạm vi phê duyệt. Đọc lại từng tầng sau thao tác. Đọc [hướng dẫn vận hành](references/operating-guidelines.md) trước bước cần quyền hoặc khi tiếp tục sau lỗi.

## Output

Bản cấu hình có thể triển khai, nội dung mẫu tin nhắn nếu dùng, ngân sách và lịch đã xác minh, link/ID của 3 tầng nếu đã tạo, trạng thái thực tế và việc cần theo dõi đầu tiên.

Dùng [mẫu đầu ra](templates/output-template.md) để ghi kết quả và bằng chứng.

## Quality Checklist

- [ ] Đã đối chiếu đúng phạm vi và xác minh nguồn đầu vào.
- [ ] Kết quả có bằng chứng, trạng thái thực tế và phần còn chờ nếu có.
- [ ] Mọi thao tác có tác động đều nằm trong phạm vi được duyệt.

## Examples

> $meta-ads-launch chuẩn bị chạy [link bài] để lấy tin nhắn Messenger, tổng 3.000.000 VND trong 7 ngày.

Xem [ca kiểm tra](examples/example.md) để đối chiếu tiêu chí đạt.
