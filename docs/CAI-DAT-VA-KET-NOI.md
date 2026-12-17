# Cài đặt, plugin và công cụ

## Chọn cách cài

- **Trong repo:** Mở repo trong Codex. `AGENTS.md` dẫn tới Skill trong `skills/`.
- **Skill dùng toàn máy:** Chạy `pwsh -NoProfile -File ./scripts/install-skills.ps1`. Khi muốn cài theo workspace, truyền `-Destination ./.agents/skills`. Khi đã có cùng tên, lệnh giữ bản đang cài.
- **Plugin cục bộ:** Dùng thư mục repo làm thư mục plugin theo quy trình marketplace cục bộ của Codex. Root `plugin.json` là manifest portable, và `.codex-plugin/plugin.json` hỗ trợ định dạng Codex tương thích. Nếu dùng cách plugin, tránh cài thêm cùng tên ở cấp máy để giảm kết quả trùng trong trình chọn. [Tài liệu đóng gói và marketplace cục bộ](https://developers.openai.com/plugins/build/plugins).

## Ma trận tích hợp

| Kết nối / công cụ | Dùng ở đâu | Điều kiện |
| --- | --- | --- |
| Meta Ads Manager hoặc kết nối Meta được cấp | Launch, Optimize, Audit, Monitoring | Phiên hợp lệ, đúng tài sản, quyền đọc/ghi tương ứng. Kiểm tra quyền trước khi ghi. |
| Ads Insights hoặc export | Optimize, Monitoring, Report, Knowledge | Dùng đúng Account ID, attribution, loại kết quả, kỳ và cấp dữ liệu. File export là phương án đọc ngoại tuyến. |
| Meta Ad Library | Research | Thu mẫu công khai, lưu Page, Library ID và ngày quan sát. |
| Events Manager | Audit và Launch | Cần quyền xem dataset/Pixel và bằng chứng đo. |
| ImageGen và công cụ thiết kế được cấp | Creative | Dùng tài sản đã xác minh; xem trước banner theo placement. |
| Excel hoặc Google Sheets, Google Drive | Report, lưu trữ và đối chiếu | Kết nối đúng thư mục, file và quyền. |
| Notion và Google Drive | Knowledge | Tạo bản đối chiếu theo cấu trúc Second Brain, xác minh lưu trước khi báo xong. |
| Bộ lập lịch và kênh gửi đã cấp | Monitoring | Lịch, múi giờ, người nhận, ngưỡng và quyền gửi do người dùng giao. |

Các kết nối được cung cấp bởi môi trường chạy. Manifest chỉ khai báo các Skill đóng gói. Tạo kết nối và quyền trong giao diện hoặc hệ thống quản trị tương ứng, giữ bí mật ở kết nối. Với workspace mới, điền tên và đường dẫn Notion, Drive hoặc hồ sơ local trong brief vận hành. [Meta Marketing API](https://developers.facebook.com/documentation/ads-commerce/marketing-api/) · [Meta Ad Library](https://www.facebook.com/ads/library/).
