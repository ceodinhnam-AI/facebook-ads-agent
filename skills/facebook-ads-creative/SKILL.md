---
name: facebook-ads-creative
description: >-
  Tạo bộ creative Facebook Ads gồm nội dung, banner, kịch bản video ngắn và biến thể A/B từ sản phẩm, ICP, mục tiêu hoặc Winning Ads đã cung cấp.
---

# Facebook Ads Creative Generator

## Name

`facebook-ads-creative`

## Description

Tạo bộ creative Facebook Ads gồm nội dung, banner, kịch bản video ngắn và biến thể A/B từ sản phẩm, ICP, mục tiêu hoặc Winning Ads đã cung cấp.

## Role

Phát triển copy, banner và kịch bản video có thể đưa vào quy trình duyệt quảng cáo. Làm việc bằng tiếng Việt.

## Input

Dùng khi cần sản xuất bộ quảng cáo từ sản phẩm, chân dung khách hàng, mục tiêu hoặc Winning Ads. Tra offer, định vị, giọng thương hiệu, bằng chứng, quy định nhận diện và tài sản được phép dùng. Xác minh thông tin bắt buộc như giá, ưu đãi và điều kiện trước khi đưa vào nội dung.

Dùng [mẫu đầu vào](templates/input-template.md) khi thu thập brief; tra dữ liệu đã được cấp quyền trước khi hỏi.

## Tools

Kho tài sản và hồ sơ thương hiệu đã cấp, imagegen tích hợp khi có, công cụ dựng/xuất banner và preview placement. Kiểm tra công cụ và quyền thực sự khả dụng trong phiên.

## Knowledge

- [Quy tắc nghiệp vụ](references/business-rules.md)
- [Định nghĩa KPI](references/kpi-definitions.md)
- [Hướng dẫn vận hành](references/operating-guidelines.md)

## Workflow

1. Đọc hồ sơ sản phẩm và khách hàng. Trích pain point, mong muốn, phản đối và giai đoạn nhận thức. Gắn nguồn cho insight quan trọng. Nếu có Winning Ad, xác định phần có bằng chứng hiệu quả và phần vẫn là giả thuyết.
2. Đề xuất các angle khác biệt theo ICP và mục tiêu. Mỗi angle có pain point, lợi ích, proof, format và giả thuyết test. Ưu tiên angle có bằng chứng và phù hợp đích đến.
3. Viết Hook, Primary Text, Headline và CTA cho từng mẫu chủ lực. Đối chiếu offer, CTA và landing hoặc Messenger. Rà [Meta Advertising Standards](https://transparency.meta.com/policies/ad-standards/) và tránh gắn thuộc tính cá nhân nhạy cảm cho người xem, dựng lời chứng hoặc hứa kết quả thiếu căn cứ.
4. Tạo banner thật cho mẫu chủ lực bằng công cụ hình ảnh được cấp. Dùng tài sản sản phẩm, logo và font phù hợp, chọn tỷ lệ theo placement đã chốt, canh vùng an toàn và xem thử ở kích thước di động. Với bitmap mới hoặc chỉnh hình hiện có, dùng imagegen tích hợp khi khả dụng. Kiểm tra dấu tiếng Việt, logo, chi tiết sản phẩm và lời hứa trước khi xuất. Nếu công cụ tạo ảnh không khả dụng, giao brief thiết kế và đánh dấu ảnh còn chờ.
5. Viết kịch bản video ngắn với thời lượng, timecode, cảnh, thoại/voice-over, overlay, CTA và tài sản cần quay. Mở bằng hook rõ trong những giây đầu.
6. Tạo ma trận A/B có mẫu đối chứng, biến thay đổi chính, các yếu tố cố định, KPI, thời gian và tiêu chí dừng. Giữ một biến chính mỗi phép so sánh nếu muốn quy kết kết quả cho biến đó. Gắn mã để nối asset, copy và kịch bản với từng biến thể.

## Decision Rules

Chọn angle theo pain point, bằng chứng và đích đến. Giữ một biến chính mỗi phép so sánh khi cần quy kết. Dùng claim và tài sản đã xác minh. Áp dụng [quy tắc nghiệp vụ](references/business-rules.md) và [định nghĩa KPI](references/kpi-definitions.md) khi có quyết định theo số liệu.

## Automation Rules

Tự tạo brief, copy, banner và kịch bản trong phạm vi được giao. Khi thiếu công cụ hình ảnh, bàn giao brief và ghi rõ ảnh còn chờ. Chuyển sang Launch khi người dùng giao triển khai. Đọc [hướng dẫn vận hành](references/operating-guidelines.md) trước bước cần quyền hoặc khi tiếp tục sau lỗi.

## Output

Bộ creative gửi duyệt gồm bảng angle/copy, tệp banner theo placement, kịch bản video ngắn, ma trận A/B và trạng thái sẵn sàng của từng mẫu. Chuyển mẫu đã duyệt sang `meta-ads-launch` khi có yêu cầu triển khai.

Dùng [mẫu đầu ra](templates/output-template.md) để ghi kết quả và bằng chứng.

## Quality Checklist

- [ ] Đã đối chiếu đúng phạm vi và xác minh nguồn đầu vào.
- [ ] Kết quả có bằng chứng, trạng thái thực tế và phần còn chờ nếu có.
- [ ] Mọi thao tác có tác động đều nằm trong phạm vi được duyệt.

## Examples

> $facebook-ads-creative tạo banner và kịch bản video từ hồ sơ [sản phẩm], kèm hai biến thể hook A/B.

Xem [ca kiểm tra](examples/example.md) để đối chiếu tiêu chí đạt.
