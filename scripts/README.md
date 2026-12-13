# Cai dat dong bo vault tren may SAS_GROUP

1. Clone repo (mot lan): `git clone https://github.com/vsangit/Mintaka-cloud C:\MintakaCloud`
2. Dang nhap GitHub tren may de git push duoc (Git Credential Manager se hoi lan dau).
3. Mo `scripts\sync-vault.ps1`, sua ba muc co `TODO`: duong dan vault, duong dan repo, ten thu muc gia dinh.
4. Chay thu mot lan: `powershell -ExecutionPolicy Bypass -File C:\MintakaCloud\scripts\sync-vault.ps1`
   Kiem tra `C:\MintakaCloud\sync.log` va xem repo co commit moi khong.
5. Dang ky lich moi 10 phut:
   `schtasks /Create /TN "Mintaka-Sync-Vault" /TR "powershell -NoProfile -ExecutionPolicy Bypass -File C:\MintakaCloud\scripts\sync-vault.ps1" /SC MINUTE /MO 10 /F`

Luu y:
- Script chi dong bo file `.md`. Thu muc gia dinh bi loai khoi repo.
- Moi lan chay ghi `lock.json` voi `updated_at`. Cloud dua vao mốc này de biet may con hoat dong.
- Neu `lock.json` ghi `cloud`, script dung va ghi log. Anh xem `queue/pending.md` truoc khi cho may tiep tuc.
