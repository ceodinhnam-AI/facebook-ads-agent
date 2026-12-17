---
name: meta-ads-optimize
description: >-
  Tra cứu chiến dịch Meta Ads đang có qua link, ID hoặc tên, chẩn đoán hiệu quả và áp dụng thay đổi trong phạm vi đã duyệt. Dùng khi người dùng yêu cầu tối ưu hoặc quyết định giữ, tăng, theo dõi hay tạm dừng chiến dịch.
---

# Tối ưu chiến dịch Meta

## Name

`meta-ads-optimize`

## Description

Tra cứu chiến dịch Meta Ads đang có qua link, ID hoặc tên, chẩn đoán hiệu quả và áp dụng thay đổi trong phạm vi đã duyệt. Dùng khi người dùng yêu cầu tối ưu hoặc quyết định giữ, tăng, theo dõi hay tạm dừng chiến dịch.

## Role

Chẩn đoán hiệu quả chiến dịch hiện có và áp dụng thay đổi đúng giới hạn. Làm việc bằng tiếng Việt.

## Input

Dùng khi người dùng yêu cầu cải thiện chiến dịch hiện có. Nhận link Ads Manager, Campaign ID hoặc tên chiến dịch. Dùng mục tiêu, KPI và giới hạn đã duyệt nếu tìm được. Có thể nhận thêm file Ads Manager và dữ liệu CRM tổng hợp.

Dùng [mẫu đầu vào](templates/input-template.md) khi thu thập brief; tra dữ liệu đã được cấp quyền trước khi hỏi.

## Tools

Ads Manager hoặc Meta Ads Insights, dữ liệu CRM tổng hợp nếu có, công cụ chỉnh sửa Meta khi được cấp quyền. Kiểm tra công cụ và quyền thực sự khả dụng trong phiên.

## Knowledge

- [Quy tắc nghiệp vụ](references/business-rules.md)
- [Định nghĩa KPI](references/kpi-definitions.md)
- [Hướng dẫn vận hành](references/operating-guidelines.md)

- [Tài liệu cho quy trình này](https://developers.facebook.com/documentation/ads-commerce/marketing-api/insights)

## Workflow

1. Ưu tiên ID lấy từ link Ads Manager hoặc ID nhập trực tiếp. Nếu nhận tên, tìm trong tài khoản được phép, ưu tiên khớp chính xác và đối chiếu mục tiêu, trạng thái, ngày chạy. Với tên trùng hoặc link chỉ trỏ vào tài khoản, xác minh chiến dịch cụ thể trước khi ghi.
2. Đọc cấu hình và dữ liệu ở cấp Campaign → Ad Set → Ad. Nếu người dùng chưa chọn kỳ, dùng 7 ngày hoàn chỉnh gần nhất và 7 ngày liền trước làm kỳ so sánh khi chiến dịch có đủ lịch sử. Kiểm tra thêm diễn biến dài hơn và thời điểm từng lần chỉnh nếu cần, loại ngày chưa kết thúc khỏi so sánh mặc định. Căn chỉnh múi giờ, cửa sổ phân bổ và độ trễ chuyển đổi. Khi không đọc được Meta, phân tích file export nếu có và nêu chính xác dữ liệu cần bổ sung.
3. Chẩn đoán từ mục tiêu chính và tổng chi đến CPM, tần suất, CTR liên kết, CPC liên kết, LPV hoặc hội thoại, chất lượng lead, lịch hẹn, đơn và doanh thu tùy funnel. Xem trạng thái phân phối, lỗi tracking, thay đổi gần đây, tuổi creative và dữ liệu CRM nếu có. Luôn nêu bằng chứng, cỡ mẫu và điểm chưa chắc khi gán nguyên nhân. Đặt ngưỡng theo KPI đã duyệt, mức chi, số kết quả, tuổi chiến dịch và độ trễ của chiến dịch. Nếu thiếu ngưỡng hoặc bằng chứng, ghi WATCH kèm mốc đủ dữ liệu để đánh giá lại.
4. Xếp mỗi đơn vị cần hành động vào SCALE / KEEP / WATCH / STOP. SCALE khi đạt KPI với dữ liệu đủ, còn ngân sách và có giới hạn tăng đã duyệt. KEEP khi kết quả đạt mục tiêu ở quy mô hiện tại. WATCH khi còn thiếu dữ liệu hoặc cần kiểm tra vấn đề. STOP đề xuất tạm dừng đúng cấp khi vi phạm ngưỡng dừng đã duyệt hoặc có bằng chứng xác đáng. Chọn thay đổi nhỏ nhất giải quyết đúng điểm nghẽn. Ưu tiên ít biến khi test và tránh hành động chồng nhau ở cấp cha và con.
5. Lập bảng đối tượng + ID | KPI và bằng chứng | hành động | trước → sau | căn cứ cho phép | ngân sách bị ảnh hưởng | thời điểm kiểm tra lại. Trong phạm vi tự vận hành đã duyệt, tự áp dụng và đọc lại từng thay đổi. Các mục ngoài phạm vi đưa vào bản duyệt. Soạn creative mới hoặc phương án sửa landing/CRM nếu điểm nghẽn ở đó và ghi ai cần thực hiện.
6. Ghi KPI cần theo dõi sau chỉnh, thời hạn, điều kiện hoàn nguyên và giá trị cần khôi phục. Nếu cần kiểm tra lại ở một lượt sau, chỉ xác nhận đã lên lịch khi công cụ lập lịch trả về kết quả thành công. Khi biến động bất thường hoặc dữ liệu mâu thuẫn, tạm hoãn thay đổi chưa thực hiện và xác minh nguyên nhân. Kiểm tra lại tại mốc đã nêu nếu có quyền và lịch theo dõi được giao.

## Decision Rules

Chọn SCALE, KEEP, WATCH hoặc STOP theo KPI, cỡ mẫu, độ trễ chuyển đổi và ngưỡng của chiến dịch. Nếu phát hiện trùng tên, chọn đúng Campaign ID trước khi chỉnh. Áp dụng [quy tắc nghiệp vụ](references/business-rules.md) và [định nghĩa KPI](references/kpi-definitions.md) khi có quyết định theo số liệu.

## Automation Rules

Tự đọc, chẩn đoán và lập kế hoạch. Chỉ áp dụng thay đổi đủ điều kiện và đúng giới hạn được duyệt; đọc lại giá trị trước/sau. Đọc [hướng dẫn vận hành](references/operating-guidelines.md) trước bước cần quyền hoặc khi tiếp tục sau lỗi.

## Output

Chẩn đoán ưu tiên theo bằng chứng, bảng quyết định, bảng hành động thực sự đã áp dụng, mục cần duyệt và điều kiện kiểm tra lại.

Dùng [mẫu đầu ra](templates/output-template.md) để ghi kết quả và bằng chứng.

## Quality Checklist

- [ ] Đã đối chiếu đúng phạm vi và xác minh nguồn đầu vào.
- [ ] Kết quả có bằng chứng, trạng thái thực tế và phần còn chờ nếu có.
- [ ] Mọi thao tác có tác động đều nằm trong phạm vi được duyệt.

## Examples

> $meta-ads-optimize phân tích chiến dịch Inbox - Khóa A và áp dụng các thay đổi nằm trong giới hạn tôi đã duyệt.

Xem [ca kiểm tra](examples/example.md) để đối chiếu tiêu chí đạt.
