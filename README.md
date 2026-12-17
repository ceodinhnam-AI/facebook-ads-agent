# Facebook Ads Agent · NP DIGITAL MEDIA

Bộ điều phối Facebook Ads cho Codex gồm **1 Agent và 9 Skill chuyên môn**. Mỗi Skill có 12 mục, quy tắc nghiệp vụ, định nghĩa KPI, hướng dẫn vận hành, biểu mẫu và ví dụ.

## Bắt đầu

1. Clone repo hoặc giải nén ZIP, rồi mở thư mục repo trong Codex. Để dùng trực tiếp mà không cài, yêu cầu Codex đọc [Agent](AGENTS.md) và gọi Skill tương ứng từ `skills/`.
2. Để dùng từ mọi workspace trên Windows, chạy lệnh dưới đây tại thư mục repo. Lệnh mặc định cài các Skill còn thiếu. Nếu đã có Skill cùng tên, lệnh giữ phiên bản hiện tại và báo trạng thái.
3. Mở phiên Codex mới nếu Skill chưa xuất hiện. Chạy thử bằng file báo cáo hoặc yêu cầu chuẩn bị cấu hình. Kết nối Meta và cấp quyền đọc trước khi thử với tài khoản thật.

```powershell
pwsh -NoProfile -File ./scripts/install-skills.ps1
```

> $facebook-ads-agent chuẩn bị chạy [link bài] để lấy tin nhắn Messenger, tổng 3.000.000 VND trong 7 ngày. Gửi cấu hình để tôi duyệt trước khi tạo trên Meta.

Có thể dùng plugin đi kèm trong Codex hỗ trợ plugin cục bộ. Xem [cài đặt và kết nối](docs/CAI-DAT-VA-KET-NOI.md) để chọn một cách cài và cấu hình quyền.

## Chọn Skill

| Việc cần làm | Skill |
| --- | --- |
| Vận hành một chiến dịch từ brief đến tổng kết | [facebook-ads-agent](skills/facebook-ads-agent/SKILL.md) |
| Nghiên cứu quảng cáo công khai của đối thủ | [facebook-ads-research](skills/facebook-ads-research/SKILL.md) |
| Dự báo ngân sách và Media Plan | [facebook-ads-budget-planner](skills/facebook-ads-budget-planner/SKILL.md) |
| Viết copy, tạo banner và kịch bản, lập test A/B | [facebook-ads-creative](skills/facebook-ads-creative/SKILL.md) |
| Kiểm tra cấu hình, Pixel/CAPI và rủi ro | [facebook-ads-audit](skills/facebook-ads-audit/SKILL.md) |
| Thiết lập Campaign, Ad Set, Ad và mẫu Messenger | [meta-ads-launch](skills/meta-ads-launch/SKILL.md) |
| Theo dõi ngưỡng KPI và phân phối | [facebook-ads-monitoring](skills/facebook-ads-monitoring/SKILL.md) |
| Chẩn đoán và tối ưu chiến dịch hiện có | [meta-ads-optimize](skills/meta-ads-optimize/SKILL.md) |
| Làm dashboard từ tài khoản hoặc file thô | [meta-ads-report](skills/meta-ads-report/SKILL.md) |
| Tổng kết benchmark và lưu bài học | [facebook-ads-knowledge](skills/facebook-ads-knowledge/SKILL.md) |

[Quy trình và bàn giao](docs/QUY-TRINH-VAN-HANH.md) · [Hướng dẫn sử dụng](docs/HUONG-DAN-SU-DUNG.md) · [Plugin và công cụ](docs/CAI-DAT-VA-KET-NOI.md)

## Kiểm tra gói

```powershell
pwsh -NoProfile -File ./scripts/verify-package.ps1
```

Repo đóng gói hướng dẫn Agent, manifest plugin và Skill. Các kết nối Meta, kho tri thức, công cụ ảnh và lịch chạy dùng quyền được cấp trên môi trường thực thi. Việc phát hành quảng cáo và gửi cảnh báo cần phạm vi cho phép phù hợp.
