# Console / System Backup

Folder ini untuk dokumentasi dan backup **console**, terpisah dari backup kartu SD.

## Subfolder

- `firmware/` — firmware resmi atau dump yang **terverifikasi aman**; jangan masukkan file tidak jelas sumbernya.
- `recovery/` — instruksi recovery resmi, recovery image, atau tool resmi.
- `manuals/` — manual, PDF, screenshot, link arsip.
- `settings/` — catatan konfigurasi non-secret; jangan simpan password/Wi-Fi key/token.
- `notes/` — catatan kondisi console, versi firmware, layout kartu, dan perubahan.
- `HARDWARE-ID.md` — template model/board/firmware/kartu untuk reinstall.

## Status sistem GAMESTICK M8

Menurut spesifikasi user: **System Linux**, **Flash 128MB**, **TF Card sampai 128GB**. Daftar itu tidak menjelaskan partisi boot secara eksplisit. Ada sinyal dari pencarian community bahwa model M8 mirip menyimpan file sistem/boot di kartu SD, tapi itu **tidak diverifikasi untuk GAMESTICK M8 kamu**; backup raw kartu tetap wajib, dan internal flash tidak otomatis aman diasumsikan tidak perlu backup.

**Belum ada klaim backup sistem console lengkap.** Repo ini membuat backup kartu dan dokumentasi; backup firmware internal hanya kalau ada sumber resmi atau metode aman yang terdokumentasi. Jangan mencoba `dd`, `mtd`, `flashcp`, `fastboot`, `adb`, atau script unknown untuk menulis internal storage hanya untuk "backup" tanpa panduan resmi.
