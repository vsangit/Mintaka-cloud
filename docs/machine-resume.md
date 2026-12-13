# Quy trinh cho Mintaka tren may SAS_GROUP khi bat lai

Dung khi may vua khoi dong lai sau mat dien. Ap dung cho phien Mintaka tren may, khong phai cloud.

## Buoc 1: kiem tra Drive
- Mo thu muc `00. Sang_Secondbrain/_DU_PHONG_CLOUD/` tren may.
- Doc `lock.json`. Neu `owner = cloud`, cloud dang giu quyen ghi.

## Buoc 2: xu ly hang doi
- Doc `pending.md`. Voi moi viec chua co dau "da xu ly":
  1. Doc boi canh (thoi diem, nguoi yeu cau, noi dung).
  2. Lam viec neu thuoc danh sach duoc phep (xem `docs/fallback-rules.md`).
  3. Neu viec can quyet dinh cua anh (tien, hop dong, gui ra ngoai, CDE, lich Nhien Corner): khong lam, ghi vao `done.md` la "cho anh quyet".
- Ghi ket qua vao `done.md` theo mau:
  ```
  ## [thoi diem] Ten viec
  - Trang thai: da lam / cho anh quyet / khong lam duoc (ly do)
  - Ket qua: ...
  ```

## Buoc 3: tra quyen ghi
- Cap nhat `lock.json`: `owner = machine`, `updated_at = thoi diem hien tai`.

## Buoc 4: bao anh
- Gui mot tin tom tat: so viec da lam, viec cho anh quyet, viec khong lam duoc.
- Khong bao lai neu khong co gi moi.

## Nguyen tac
- Khong xoa file trong `_DU_PHONG_CLOUD`. Chi them vao hoac danh dau trang thai.
- Neu hai ben cung ghi mot file, giu ban moi nhat va bao anh.
