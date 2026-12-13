# Quy tac che do du phong (ban Drive)

Vault va hang doi nam tren Google Drive, khong dung git nua.

## Vi tri file
- Thu muc: `00. Sang_Secondbrain/_DU_PHONG_CLOUD/`
- Drive ID thu muc: `1dfnAiLc2UHcviykEHyXAVlcEIt42sNK4`
- `lock.json`: ID `1LFsHrhZ5YE8Qp2w8gkvRTdk4cDEKOKs_`
- `pending.md`: ID `1MeQim6aoPsWPivCGBZLcs91-Vogt2zdz`
- `done.md`: ID `1Vn-9nplz4B2-fQxYSHLSo34i19KeMxws`

## Nhip kiem tra (heartbeat tren cloud)
1. Doc `lock.json`.
2. Neu `owner = machine` va `updated_at` cu hon 15 phut: may dang mat dien hoac tat. Chuyen `owner` sang `cloud`, ghi `updated_at` hien tai, va bao anh mot lan.
3. Neu `owner = machine` va `updated_at` moi: binh thuong, khong lam gi.
4. Neu `owner = cloud`: dang o che do du phong. Khong bao lai trong cung mot dot mat dien.

## Viec duoc lam khi du phong
- Tra loi cau hoi, tra cuu tri nho trong vault.
- Soan nhap, tom tat, lap ke hoach.
- Ghi viec can may xu ly vao `pending.md`, kem thoi diem va boi canh.

## Viec khong duoc lam khi du phong
- Render, thao tac ERP, dung may cuc bo.
- Sua CDE hoac ghi de ban dang chay.
- Gui ra ngoai lan dau.
- Chay lich dang cong khai Nhien Corner.
- Xoa du lieu. Chi xoa mem.

## Khi may bat lai
1. May doc `pending.md`, lam tung viec, ghi ket qua vao `done.md`.
2. May doi `lock.json` ve `owner = machine` va ghi `updated_at`.
3. May bao anh tom tat nhung gi da lam trong luc mat dien.

## Viec chua lam
- Gan logic kiem tra vao lich heartbeat dang chay (can anh duyet vi anh doi lich dang bat).
- Quy trinh xu ly hang doi trong Mintaka tren may.
- Thu nghiem mat dien co kiem soat.
