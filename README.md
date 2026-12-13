# Mintaka Cloud: bản dự phòng

Repo này là bản dự phòng của vault Mintaka, chỉ chứa markdown và hàng đợi việc.
Đọc `docs/fallback-spec.md` để biết đầy đủ quy tắc.

## Quy tắc nhanh
1. Tại một thời điểm chỉ một bên được ghi: `lock.json` ghi `machine` hoặc `cloud`.
2. Cloud chỉ ghi khi máy không phản hồi quá 15 phút, và phải chuyển lock sang `cloud`.
3. Khi máy bật lại, máy xử lý `queue/pending.md`, chuyển việc sang `queue/done.md`, rồi trả lock về `machine`.
4. Lịch đăng công khai Nhiên Corner không chạy ở chế độ dự phòng cho đến khi anh Sang quyết định.
5. Không xoá, không ghi đè dữ liệu thật. Mọi thay đổi có commit rõ ràng.
