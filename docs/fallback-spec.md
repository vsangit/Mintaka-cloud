# Mintaka: chế độ dự phòng khi máy SAS_GROUP tắt (bản nháp v0.1)

## Mục tiêu
Khi máy SAS_GROUP mất điện hoặc tắt, Mintaka trên cloud vẫn:
- đọc được trí nhớ, nhật ký quyết định và danh sách việc;
- trả lời anh, chạy morning brief và heartbeat ở mức hạn chế;
- ghi việc cần làm vào hàng đợi để máy xử lý khi bật lại.

Không làm trong chế độ này: render nặng, thao tác ERP, sửa CDE, gửi ra ngoài lần đầu.

## Nguồn sự thật
- Repository GitHub riêng tư (tên và chủ sở hữu chờ anh chốt). Chỉ chứa markdown của vault và hàng đợi.
- File nặng (bản vẽ, render) vẫn ở Google Drive, không đưa vào repo.

## Cấu trúc repo đề xuất
```
README.md                 # quy tắc chế độ dự phòng, đọc đầu tiên
MEMORY.md                 # mục lục trí nhớ (giống trên máy)
memory/                   # ghi chú khách, dự án, kênh
decisions/                # nhật ký quyết định
queue/
  pending.md              # việc chờ máy xử lý
  done.md                 # việc đã xử lý, máy ghi lại
lock.json                 # ai đang được ghi: "machine" hoặc "cloud"
```

## Quy tắc ghi (tránh ghi đè)
1. Tại một thời điểm chỉ một bên được ghi vào vault. Bên kia chỉ đọc.
2. Máy đang hoạt động giữ `lock.json = machine`. Cloud chỉ ghi khi lock là `cloud` hoặc máy đã báo offline.
3. Cloud chuyển lock sang `cloud` khi máy không phản hồi quá 15 phút (heartbeat).
4. Khi máy bật lại, máy đồng bộ hàng đợi, đánh dấu `done.md`, rồi trả lock về `machine`.
5. Mọi thay đổi có commit với thông điệp rõ ràng, để có thể hoàn tác.

## Luồng khi mất điện
1. Heartbeat cloud không thấy máy quá 15 phút → cloud vào chế độ dự phòng, báo anh một lần.
2. Morning brief ghi rõ "chạy trên cloud, thiếu dữ liệu ERP và máy", không giả vờ đủ dữ liệu.
3. Yêu cầu mới của anh được ghi vào `queue/pending.md` kèm thời điểm và ngữ cảnh.
4. Việc không cần máy (trả lời, soạn nháp, tra trí nhớ) được làm ngay.

## Luồng khi máy bật lại
1. Tác vụ "khởi động phiên sau khi bật máy" kéo repo về.
2. Máy đọc `queue/pending.md`, xử lý, ghi `done.md`.
3. Máy lấy lại lock và báo anh tóm tắt những gì đã làm trong lúc mất điện.

## Ràng buộc an toàn
- Lịch đăng công khai Nhiên Corner lúc 19h30: không chạy trong chế độ dự phòng cho đến khi anh quyết định (giữ, tạm dừng hay sửa).
- Không đổi lịch, không xoá, không ghi đè CDE trong chế độ dự phòng.
- Thông tin gia đình và công việc tách hai thư mục, như luật hiện có.

## Việc còn mở
- Tên repo và chủ sở hữu (ví dụ `mintaka-vault` dưới tài khoản anh).
- Tác vụ đồng bộ trên máy SAS_GROUP (cần chạy trên máy, em không tự cài được từ phiên này).
- Lịch Nhiên Corner: anh quyết định.
