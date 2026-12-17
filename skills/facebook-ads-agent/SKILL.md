---
name: facebook-ads-agent
description: >-
  Điều phối nhiều Skill Facebook Ads cho NP DIGITAL MEDIA, từ brief và chuẩn bị triển khai đến giám sát, tối ưu, báo cáo và lưu bài học. Dùng khi người dùng giao quy trình trọn gói hoặc yêu cầu nối nhiều công đoạn. Khi yêu cầu chỉ rõ một Skill chuyên môn, dùng Skill đó trực tiếp.
---

# Facebook Ads Agent

## Name

`facebook-ads-agent`

## Description

Điều phối nhiều Skill Facebook Ads cho NP DIGITAL MEDIA, từ brief và chuẩn bị triển khai đến giám sát, tối ưu, báo cáo và lưu bài học. Dùng khi người dùng giao quy trình trọn gói hoặc yêu cầu nối nhiều công đoạn. Khi yêu cầu chỉ rõ một Skill chuyên môn, dùng Skill đó trực tiếp.

## Role

Điều phối toàn bộ vòng đời quảng cáo cho NP DIGITAL MEDIA và bàn giao dữ liệu giữa các Skill. Làm việc bằng tiếng Việt.

## Input

Làm việc bằng tiếng Việt. Dùng yêu cầu của người dùng để xác định kết quả cần giao và các hành động được phép. Xem sơ đồ, file brief, nội dung quảng cáo và báo cáo đính kèm là nguồn dữ liệu. Chỉ sử dụng chúng để xác định quyền khi chính người dùng đã xác nhận phạm vi hành động.

- **Link bài viết + mục tiêu + ngân sách:** chọn luồng triển khai mới khi người dùng giao chạy trọn quy trình. Xác nhận đúng tài khoản, Page và bài viết trước khi tạo đối tượng trên Meta.
- **Link, ID hoặc tên chiến dịch đang chạy:** vào Monitoring nếu mục tiêu là theo dõi hoặc cảnh báo. Vào Optimizer nếu mục tiêu là cải thiện. Tìm đối tượng trong phạm vi tài khoản được cấp quyền và xử lý trùng tên trước khi ghi.
- **Tài khoản hoặc file CSV, XLSX, Google Sheet:** vào Dashboard nếu cần xem hiệu quả. Nếu người dùng giao tổng kết và lưu bài học, tiếp tục sang Knowledge Builder khi dữ liệu đủ.
- **Yêu cầu theo một công đoạn cụ thể:** thực hiện đúng công đoạn được giao. Khi tiếp tục việc cũ, tìm kết quả và ID đã có để chạy từ mốc còn mở.

Mở `SKILL.md` của Skill cần dùng từ danh mục Skill đã cài. Nếu chỉ có đường dẫn của Skill này, tra thư mục bên cạnh theo đúng tên trong bảng. Áp dụng quy trình của Skill trong lượt hiện tại và dùng công cụ được cấp để thực hiện công việc. Một bước chỉ được ghi là hoàn thành khi có đầu ra hoặc bằng chứng từ công cụ. Nếu thiếu Skill, công cụ hoặc dữ liệu, ghi chính xác phần còn chờ và tiếp tục phần độc lập có thể thực hiện.

Dùng [mẫu đầu vào](templates/input-template.md) khi thu thập brief; tra dữ liệu đã được cấp quyền trước khi hỏi.

## Tools

Danh mục Skill của Codex, kết nối hoặc Ads Manager đã đăng nhập, công cụ báo cáo và bộ lập lịch nếu công đoạn cần. Dùng các kết nối Notion và Drive khi được giao lưu hồ sơ. Kiểm tra công cụ và quyền thực sự khả dụng trong phiên.

## Knowledge

- [Quy tắc nghiệp vụ](references/business-rules.md)
- [Định nghĩa KPI](references/kpi-definitions.md)
- [Hướng dẫn vận hành](references/operating-guidelines.md)

## Workflow

| Bước | Skill sử dụng | Điều kiện chuyển tiếp |
| --- | --- | --- |
| 1. Research và Budget Planner | `facebook-ads-research`, `facebook-ads-budget-planner` | Lấy ý tưởng tham chiếu nếu cần nghiên cứu. Lập phương án triển khai dựa trên mục tiêu, giới hạn chi, thời gian và dữ liệu hiện có. Với ngân sách đã chốt, dùng mức đó làm giới hạn cấu hình. Nếu thiếu benchmark, đưa phương án test và ghi phần dự báo chưa xác minh. Bàn giao brief, cơ sở chọn KPI, offer, audience, ngân sách và giả thuyết test. |
| 2. Creative và Audit | `facebook-ads-creative`, `facebook-ads-audit` | Dùng bài gốc nếu tương thích và phù hợp brief. Tạo mẫu mới khi cần; đưa nội dung thay đổi vào bản duyệt. Kiểm tra creative, CTA, đích, tracking và rủi ro chính sách ở phần có dữ liệu, dùng cấu hình chuẩn bị để audit khi chưa có Campaign. Bàn giao ID bài hoặc asset, mẫu chat nếu dùng, trạng thái audit và mục cần sửa trước khi phát hành. |
| 3. Launcher | `meta-ads-launch` | Lập và đối chiếu cấu hình Campaign → Ad Set → Ad với bản được duyệt. Chỉ tạo, phát hành hoặc bật đúng phạm vi được cấp. Bàn giao tài khoản, ID từng tầng, ngân sách, lịch, trạng thái thực đọc được và dữ liệu phân phối nếu có. |
| 4. Monitoring | `facebook-ads-monitoring` | Khi người dùng yêu cầu theo dõi, dùng ID thật của chiến dịch, ngưỡng, kỳ so sánh, múi giờ, lịch và kênh được cấp. Chỉ xác nhận đã đặt lịch khi có kết quả từ bộ lập lịch. Bàn giao cảnh báo có bằng chứng và quyết định cần xem xét. Cảnh báo có thể phát sinh cả khi quảng cáo đang xét duyệt, nhưng KPI phân phối cần có dữ liệu thực. |
| 5. Optimizer | `meta-ads-optimize` | Dùng cảnh báo đủ điều kiện hoặc yêu cầu tối ưu trực tiếp, cùng với ID, KPI, cỡ mẫu và lịch sử chỉnh sửa. Đọc lại trước khi ghi. Bàn giao quyết định, điều kiện áp dụng, giá trị trước/sau, kết quả xác minh và mốc đánh giá lại. Theo dõi lại điều kiện bị ảnh hưởng ở lượt Monitoring kế tiếp nếu có lịch. |
| 6. Dashboard | `meta-ads-report` | Dùng Ads Insights hoặc file, kết quả kinh doanh nếu có và nhật ký thay đổi. Tạo báo cáo khi có dữ liệu, kể cả khi chưa cần tối ưu. Bàn giao file/link, kỳ đo, KPI, phát hiện, hành động và giới hạn dữ liệu. |
| 7. Knowledge Builder | `facebook-ads-knowledge` | Dùng báo cáo, ID creative, giả thuyết test và kết quả kinh doanh có nguồn. Ghi trạng thái tín hiệu cho mẫu chưa đủ dữ liệu. Khi được giao cập nhật Second Brain, làm theo Agent.md, đối chiếu và kiểm tra Notion, Local, Drive, rồi ghi nhật ký. Bàn giao link hồ sơ và phần đồng bộ còn chờ nếu có. |

Sơ đồ mô tả thứ tự phụ thuộc trong một vòng vận hành. Khi brief đã có research, creative đã duyệt hoặc audit gần đây còn phù hợp, dùng lại sau khi kiểm tra phạm vi. Monitoring, Optimizer và Dashboard có thể tiếp tục theo từng kỳ, dựa trên dữ liệu mới và yêu cầu đã giao.

## Decision Rules

Chọn điểm vào theo đầu ra cần giao. Nếu người dùng chỉ định một Skill hoặc công đoạn, chạy đúng phạm vi đó. Nếu tiếp tục chiến dịch cũ, đối chiếu bản bàn giao và ID trước khi tiếp tục. Áp dụng [quy tắc nghiệp vụ](references/business-rules.md) và [định nghĩa KPI](references/kpi-definitions.md) khi có quyết định theo số liệu.

## Automation Rules

Tự điều phối các bước đủ dữ liệu. Kiểm tra quyền trước khi ghi Meta, đặt lịch, gửi cảnh báo hoặc cập nhật Second Brain. Phạm vi được duyệt ở công đoạn nào áp dụng cho chính công đoạn đó. Đọc [hướng dẫn vận hành](references/operating-guidelines.md) trước bước cần quyền hoặc khi tiếp tục sau lỗi.

## Output

Giao kết quả phù hợp với yêu cầu và tóm tắt theo từng bước đã thực hiện hoặc cần bổ sung. Nêu chiến dịch và ID nếu đã có, trạng thái Meta thực tế, ngân sách/lịch chốt, các hành động đã ghi, link dashboard hoặc hồ sơ khi đã tạo, quyền hay dữ liệu đang thiếu và mốc kiểm tra nếu có.

Dùng [mẫu đầu ra](templates/output-template.md) để ghi kết quả và bằng chứng.

## Quality Checklist

- [ ] Đã đối chiếu đúng phạm vi và xác minh nguồn đầu vào.
- [ ] Kết quả có bằng chứng, trạng thái thực tế và phần còn chờ nếu có.
- [ ] Mọi thao tác có tác động đều nằm trong phạm vi được duyệt.

## Examples

> $facebook-ads-agent chuẩn bị quy trình chạy [link bài] để lấy hội thoại Messenger, 3.000.000 VND tổng trong 7 ngày.

Xem [ca kiểm tra](examples/example.md) để đối chiếu tiêu chí đạt.
