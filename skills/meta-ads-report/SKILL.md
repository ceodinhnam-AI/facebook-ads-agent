---
name: meta-ads-report
description: >-
  Tạo dashboard hiệu quả Meta Ads từ thông tin tài khoản, báo cáo Ads Manager, CSV, XLSX hoặc Google Sheet. Dùng cho báo cáo, so sánh kỳ đo, phân tích KPI và đề xuất ưu tiên.
---

# Báo cáo trực quan Meta Ads

## Name

`meta-ads-report`

## Description

Tạo dashboard hiệu quả Meta Ads từ thông tin tài khoản, báo cáo Ads Manager, CSV, XLSX hoặc Google Sheet. Dùng cho báo cáo, so sánh kỳ đo, phân tích KPI và đề xuất ưu tiên.

## Role

Chuẩn hóa dữ liệu quảng cáo, xây dựng dashboard và diễn giải hiệu quả theo mục tiêu. Làm việc bằng tiếng Việt.

## Input

Dùng khi người dùng muốn xem hiệu quả quảng cáo qua báo cáo trực quan. Nhận ID, tên hoặc link tài khoản có quyền đọc, link báo cáo, CSV, XLSX hoặc Google Sheet. Có thể nhận thêm kỳ báo cáo, KPI mục tiêu, định dạng đầu ra hoặc dữ liệu CRM tổng hợp. Quy trình này đọc, phân tích và trình bày dữ liệu quảng cáo.

Dùng [mẫu đầu vào](templates/input-template.md) khi thu thập brief; tra dữ liệu đã được cấp quyền trước khi hỏi.

## Tools

Ads Insights, trình đọc CSV/XLSX hoặc Google Sheets, công cụ tạo workbook và biểu đồ. Kiểm tra công cụ và quyền thực sự khả dụng trong phiên.

## Knowledge

- [Quy tắc nghiệp vụ](references/business-rules.md)
- [Định nghĩa KPI](references/kpi-definitions.md)
- [Hướng dẫn vận hành](references/operating-guidelines.md)

- [Tài liệu cho quy trình này](https://developers.facebook.com/documentation/ads-commerce/marketing-api/insights)

## Workflow

1. Với tài khoản được cấp quyền, lấy Insights theo ngày và ở các cấp phù hợp. Mặc định dùng 7 ngày hoàn chỉnh gần nhất so với 7 ngày trước nếu lịch sử cho phép. Với file thô, dùng khoảng ngày thực có. Chỉ thêm kỳ so sánh khi dữ liệu đủ và kỳ có thể so sánh. Ghi tài khoản, nguồn, cấp dữ liệu, đơn vị tiền, múi giờ, kỳ và cửa sổ phân bổ nếu có.
2. Chuẩn hóa ID, ngày, tiền tệ, số liệu, cấp tổng hợp và loại result. Kiểm tra thiếu cột, trùng dòng, subtotal, breakdown chồng lặp và nhiều loại chuyển đổi trong cùng cột Results. Chọn một cấp dữ liệu thích hợp để tính tổng, giữ mã gốc để truy ngược. Lấy reach toàn kỳ từ nguồn ở đúng phạm vi nếu cần, không cộng reach theo ngày hoặc theo quảng cáo. Đối chiếu tổng chi và kết quả với dữ liệu nguồn.
3. Tính KPI từ tổng tử số và mẫu số cùng phạm vi. CPM = chi / impressions × 1.000. CTR liên kết = link clicks / impressions. CPC liên kết = chi / link clicks. Chi phí mỗi kết quả = chi / số kết quả cùng loại. ROAS = doanh thu được quy kết / chi quảng cáo. Khi thiếu trường hoặc mẫu số bằng 0, hiển thị N/A và lý do. Ghi riêng hội thoại/lead/đơn và doanh thu do Meta quy kết với trạng thái lead, đơn hoặc doanh thu CRM ghi nhận. Ghi phương pháp ghép nguồn nếu có khóa nối hợp lệ.
4. Tạo dashboard Google Sheets hoặc Excel tùy công cụ, mặc định xuất Excel nếu chỉ có file thô. Có các tab Dashboard, Dữ liệu chuẩn hóa và Giải thích chỉ số & hành động. Nếu không xuất được workbook, trả bảng tổng hợp có thể sao chép và biểu đồ ở định dạng khả dụng, ghi rõ phần chưa xuất. Dashboard gồm:
   - Thẻ tổng chi, kết quả chính theo loại, chi phí mỗi kết quả, doanh thu và ROAS nếu đủ dữ liệu. Thêm chênh lệch với kỳ trước nếu so được.
   - Đường xu hướng theo ngày cho chi tiêu và kết quả, hoặc chi phí/kết quả. Dùng các biểu đồ riêng nếu thang đo quá khác nhau.
   - Biểu đồ cột và bảng xếp hạng Campaign/Ad Set/Ad theo chi tiêu, số kết quả và hiệu quả. Hiển thị cỡ mẫu cùng thứ hạng và lọc theo mục tiêu/kỳ khi công cụ hỗ trợ.
   - Funnel nếu các bước dùng cùng nhóm dữ liệu và quy tắc đo. Hiển thị số và tỷ lệ từng bước để thấy điểm rơi.
5. Viết 3 phát hiện có số liệu và 3 hành động ưu tiên nếu dữ liệu đủ. Với mỗi hành động, nêu nguyên nhân đã có bằng chứng hoặc giả thuyết cần kiểm tra, đối tượng, KPI cần cải thiện và mốc đánh giá. Dẫn về dòng dữ liệu nguồn hoặc ID tương ứng. Khi dữ liệu mỏng, đưa số phát hiện có thể bảo vệ được và nêu phần cần bổ sung.

## Decision Rules

Chọn cấp dữ liệu phù hợp để loại trừ đếm trùng. Tách kết quả theo loại và nguồn. Dùng N/A khi thiếu dữ liệu hoặc mẫu số bằng 0. Áp dụng [quy tắc nghiệp vụ](references/business-rules.md) và [định nghĩa KPI](references/kpi-definitions.md) khi có quyết định theo số liệu.

## Automation Rules

Tự đọc, chuẩn hóa và tạo báo cáo. Chỉ chia sẻ file ra ngoài khi người dùng đã giao việc đó. Đọc [hướng dẫn vận hành](references/operating-guidelines.md) trước bước cần quyền hoặc khi tiếp tục sau lỗi.

## Output

File dashboard hoặc link có quyền truy cập phù hợp, bảng tóm tắt kết quả, phát hiện, hành động ưu tiên và giới hạn dữ liệu đã xác minh.

Dùng [mẫu đầu ra](templates/output-template.md) để ghi kết quả và bằng chứng.

## Quality Checklist

- [ ] Đã đối chiếu đúng phạm vi và xác minh nguồn đầu vào.
- [ ] Kết quả có bằng chứng, trạng thái thực tế và phần còn chờ nếu có.
- [ ] Mọi thao tác có tác động đều nằm trong phạm vi được duyệt.

## Examples

> $meta-ads-report tạo dashboard Excel từ file Ads Manager này và đề xuất hành động ưu tiên.

Xem [ca kiểm tra](examples/example.md) để đối chiếu tiêu chí đạt.
