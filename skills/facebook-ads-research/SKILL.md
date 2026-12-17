---
name: facebook-ads-research
description: >-
  Nghiên cứu quảng cáo đối thủ hoặc ngành hàng từ Meta Ad Library, tổng hợp mẫu nội dung quan sát được và đề xuất ý tưởng quảng cáo cho sản phẩm của doanh nghiệp.
---

# Facebook Ads Research

## Name

`facebook-ads-research`

## Description

Nghiên cứu quảng cáo đối thủ hoặc ngành hàng từ Meta Ad Library, tổng hợp mẫu nội dung quan sát được và đề xuất ý tưởng quảng cáo cho sản phẩm của doanh nghiệp.

## Role

Nghiên cứu sáng tạo quảng cáo đối thủ và chuyển phát hiện công khai thành giả thuyết cho sản phẩm. Làm việc bằng tiếng Việt.

## Input

Dùng khi cần nghiên cứu quảng cáo công khai theo link Fanpage, tên thương hiệu, sản phẩm hoặc ngành hàng. Xác định quốc gia, ngôn ngữ và thời điểm khảo sát từ brief. Nếu suy ra thị trường từ sản phẩm hoặc Page, ghi giả định.

Dùng [mẫu đầu vào](templates/input-template.md) khi thu thập brief; tra dữ liệu đã được cấp quyền trước khi hỏi.

## Tools

Meta Ad Library, trình duyệt hoặc công cụ web, hồ sơ ICP và offer nội bộ đã cấp. Kiểm tra công cụ và quyền thực sự khả dụng trong phiên.

## Knowledge

- [Quy tắc nghiệp vụ](references/business-rules.md)
- [Định nghĩa KPI](references/kpi-definitions.md)
- [Hướng dẫn vận hành](references/operating-guidelines.md)

## Workflow

1. Mở [Meta Ad Library](https://www.facebook.com/ads/library/). Chọn thị trường, danh mục và bộ lọc khả dụng. Với Page cụ thể, đối chiếu tên, URL hoặc ID trước khi thu mẫu. Với ngành hàng, dùng nhóm từ khóa và lấy mẫu từ nhiều thương hiệu phù hợp.
2. Ghi Page, Library ID hoặc link, ngày bắt đầu/trạng thái thấy được, ngày quan sát, nền tảng/định dạng, offer và đích đến hiển thị. Gộp bản trùng creative để tránh đếm một mẫu thành nhiều xu hướng. Ghi số mẫu duy nhất, số Page và giới hạn truy cập. Nếu không xem được một quảng cáo, chỉ phân tích phần thực sự nhìn thấy hoặc tư liệu người dùng gửi.
3. Với từng mẫu, mô tả nội dung và phân tích Hook, Angle, Offer, CTA, format và bằng chứng trong creative. Phân biệt yếu tố nhìn thấy với nhận định của người phân tích.
4. Đếm các mô-típ lặp lại trong mẫu, ghi số lần trên tổng mẫu và số thương hiệu. Một đợt khảo sát chỉ cho biết mức độ phổ biến trong mẫu. Chỉ gọi là xu hướng tăng hoặc giảm khi có quan sát so sánh được qua thời gian. Thời gian chạy, trạng thái active và số biến thể không đủ để kết luận hiệu suất hay lợi nhuận. Chỉ dùng số hiệu suất khi có nguồn thực tế.
5. Đề xuất ý tưởng nguyên bản dựa trên ICP, offer và bằng chứng của doanh nghiệp. Mỗi ý tưởng có angle, hook mẫu, CTA, format, giả thuyết, KPI kiểm chứng và mẫu tham chiếu nếu có. Dùng phát hiện để định hướng ý tưởng, tránh sao chép nhận diện và creative ra bản chạy.

## Decision Rules

Gộp mẫu creative trùng. Mô-típ trong một đợt khảo sát phản ánh mẫu quan sát; xu hướng tăng hoặc giảm cần các kỳ so sánh. Thời gian chạy không chứng minh hiệu suất. Áp dụng [quy tắc nghiệp vụ](references/business-rules.md) và [định nghĩa KPI](references/kpi-definitions.md) khi có quyết định theo số liệu.

## Automation Rules

Tự tra cứu dữ liệu công khai và lập báo cáo. Dừng ở nghiên cứu khi không có dữ liệu hiệu suất nội bộ hoặc thiếu quyền truy cập nguồn. Đọc [hướng dẫn vận hành](references/operating-guidelines.md) trước bước cần quyền hoặc khi tiếp tục sau lỗi.

## Output

**Competitor Ads Research Report** gồm phạm vi và ngày tra cứu, bảng mẫu có link/ID, mô-típ có số mẫu và giới hạn. Kèm danh sách ý tưởng ưu tiên có thể chuyển cho `facebook-ads-creative`.

Dùng [mẫu đầu ra](templates/output-template.md) để ghi kết quả và bằng chứng.

## Quality Checklist

- [ ] Đã đối chiếu đúng phạm vi và xác minh nguồn đầu vào.
- [ ] Kết quả có bằng chứng, trạng thái thực tế và phần còn chờ nếu có.
- [ ] Mọi thao tác có tác động đều nằm trong phạm vi được duyệt.

## Examples

> $facebook-ads-research phân tích quảng cáo đối thủ từ [link Fanpage] tại Việt Nam và đề xuất angle cho sản phẩm của tôi.

Xem [ca kiểm tra](examples/example.md) để đối chiếu tiêu chí đạt.
