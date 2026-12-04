# Backup / Flashing / Recovery Tools

Tool dipilih berdasarkan hasil pencarian dan panduan umum; **tidak semua tool cocok untuk semua model**. Jangan jalankan command flashing ke internal storage tanpa panduan resmi. Link tool bukan bagian backup kamu; simpan kalau kamu butuh, verifikasi source.

## Backup kartu

- Repo ini: `scripts/backup-sdcard.sh`, `scripts/make-disk-image.sh`, `scripts/verify-backup.sh`.
- Linux `dd` — raw image; sangat destruktif kalau `of=` salah. Periksa `lsblk`, unmount, jangan pilih disk sistem.
- `lsblk`, `findmnt`, `df`, `mount`, `umount` — identifikasi kartu.
- `rsync`, `cp`, `sha256sum`, `cmp` — snapshot file-level + verifikasi.
- `git` / Git LFS — repo/dokumentasi; image kartu besar lebih cocok penyimpanan terpisah/private remote/LFS.

## Flashing / restore kartu atau image pihak ketiga

- **balenaEtcher** — flash `.img`; sumber terkenal; tetap pilih target benar.
  - https://etcher.balena.io/
- **USBImager** — tool sederhana flash image; disebut hasil pencarian; verifikasi source.
  - https://github.com/bztsrc/usbimager
- **Win32DiskImager** — Windows; disebut panduan M8/GameStick; verifikasi source dan target.
- **USB Image Tool** — Windows; disebut panduan M8/GameStick; verifikasi source dan target.
- **Raspberry Pi Imager** — flash image; disebut panduan community; verifikasi source dan target.
- **DiskGenius** — disk backup/partition tool; disebut panduan community untuk backup boot partition; verifikasi penggunaan resmi.
- **Game Stick Tool V0.2b** — backup/restore tool community untuk `SEGAM_066_EM` M8/M15; bukan official.
  - https://ko-fi.com/s/513df2b902
- **GameStick firmware creator** — video tutorial community; bukan firmware binary resmi.
  - https://youtube.com/watch?v=VqK-GZ4N5Ew
- **gamestick-fans/firmware-adb-enabler** — community firmware image untuk enable ADB; bukan reinstall OS lengkap.
  - https://codeberg.org/gamestick-fans/firmware-adb-enabler

## Recovery console internal

Hanya kalau panduan resmi model kamu meminta:

- **recovery mode resmi**
- **ADB/fastboot resmi**
- **mtd/flashcp** kalau panduan resmi menyebut partisi internal + backup
- **dd ke block device internal** kalau target pasti + backup + recovery + sumber cocok

**Jangan menjalankan command internal flashing hanya berdasarkan hasil search.**
