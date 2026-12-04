# Reinstall / Recovery Checklist — GAMESTICK M8

**Kesimpulan singkat:** repo ini belum bisa memberikan firmware/OS resmi GAMESTICK M8 yang terverifikasi, dan belum ada backup aktual dari console kamu. Untuk reinstall aman, butuh **backup asli** atau **firmware/recovery resmi yang cocok persis dengan board/version kamu**. Jangan flash image pihak ketiga ke kartu/internal storage tanpa verifikasi model dan backup.

## Apa yang dibutuhkan kalau harus install ulang

1. **Backup asli kartu**
   - `backups/<STAMP>/` file-level snapshot.
   - `images/*.img` raw full-card image + SHA-256 checksum.
   - `manifests/<STAMP>.sha256`.
   - Copy backup di tempat lain; jangan satu-satunya copy di kartu yang akan di-restore.
2. **Identitas console**
   - Nama model di kotak dan PCB, mis. `GAMESTICK M8`, `M8-4LAYOUT-V1.2`, `SEGAM M8 V6`, `M8 Pro`, `M8G`, `M8 Lite`, `TechBrix M8`, dll.
   - Versi firmware/system, release, tanggal build, board revision, serial number kalau ada.
   - Lihat template [console/HARDWARE-ID.md](console/HARDWARE-ID.md).
3. **Dokumentasi resmi**
   - Manual resmi disimpan di `console/manuals/`.
   - Firmware resmi disimpan di `console/firmware/`.
   - Recovery instructions/image resmi disimpan di `console/recovery/`.
   - Sumber resmi disimpan di `sources/OFFICIAL.md` kalau kamu menemukannya.
4. **Pengaturan non-secret**
   - Bahasa, controller mapping, emulator settings, folder layout, audio/video, perubahan game database disimpan di `console/settings/` dan `console/notes/`.
   - Jangan simpan Wi-Fi password, token, private key, atau secret.
5. **Kartu baru / target**
   - Kapasitas cukup; kartu berkualitas; filesystem sesuai restore; unmount semua partisi sebelum `dd`/flash.
   - Kalau raw image dibuat dari kartu lebih kecil, restoring ke kartu lebih besar bisa butuh expand partition sesuai panduan resmi; repo ini tidak otomatis memperbesar partition.
6. **Tool**
   - Lihat [sources/TOOLS.md](sources/TOOLS.md): `dd`, Win32DiskImager, USB Image Tool, balenaEtcher, Raspberry Pi Imager, USBImager, DiskGenius, `rsync`, `sha256sum`, GameStick firmware creator kalau panduan resmi membutuhkan.

## Restore yang paling aman kalau hanya kartu hilang

Kalau console masih normal dan kamu punya backup kartu, **tidak perlu flashing internal console**.

### Opsi A — restore full raw image

1. Simpan backup lama.
2. Verifikasi `.img` dengan checksum; kalau checksum image tersimpan di `manifests/`, simpan/cek juga checksum image.
3. Colok kartu baru/kosong.
4. Periksa `lsblk`; pastikan target bukan disk sistem.
5. Unmount partisi target.
6. Tulis image dengan balenaEtcher/Win32DiskImager/USB Image Tool atau `dd` yang kamu kuasai. **Salah target menghancurkan data target.**
7. Sync/unmount benar.
8. Colok kartu ke console dan test.
9. Jangan membuang kartu lama sampai hasil restore terverifikasi.

Lihat [RESTORE.md](RESTORE.md).

### Opsi B — restore file-level snapshot

1. Siapkan kartu dengan filesystem yang sesuai.
2. Salin **isi dalam** `backups/<STAMP>/` ke root kartu, bukan folder `<STAMP>` itu sendiri.
3. Verifikasi checksum snapshot.
4. Unmount dan test di console.

## Reinstall sistem console / firmware

**Jangan mencoba ini sebagai langkah pertama.** Kalau console tidak boot, kartu korup, atau kamu ingin reinstall sistem:

1. Backup kartu asli sebelum mengubah apa pun.
2. Cari instruksi resmi untuk **model + board + versi firmware kamu**.
3. Kalau tidak ada instruksi resmi, cari apakah full original SD image yang kamu sendiri backup bisa di-restore. Itu lebih aman daripada image unknown.
4. Kalau memakai image pihak ketiga, verifikasi sumber, model, board revision, firmware version, instruksi flashing, recovery mode, dan warning dari sumber. Catat risiko. **Jangan pakai image DirtyWave M8Firmware untuk game stick M8; itu untuk produk DirtyWave M8 yang berbeda.**
5. Kalau panduan berbicara soal `/dev/mtd`, `mtd`, `flashcp`, `fastboot`, `adb`, `dd` ke internal storage, hanya jalankan kalau sumber resmi memang menjamin target dan kamu punya recovery/backup. Kesalahan bisa membuat console **brick**.
6. Setelah restore, rebuild database game kalau perlu, kembalikan setting, test game.

## Koreksi penting soal "sistem di SD card"

Spesifikasi produk yang kamu tempel menyebut **System Linux + Flash internal 128MB + TF Card sampai 128GB**, tapi **tidak menjelaskan partisi boot secara eksplisit**. Pencarian community menunjukkan ada model M8 mirip yang menyimpan file sistem/boot di kartu SD dan bisa restore full `.img`, tetapi itu **tidak sama** dengan metode resmi untuk GAMESTICK M8 kamu dan tidak membuktikan internal flash tidak perlu backup.

Kesimpulan aman:

- Backup **full raw kartu** tetap wajib.
- Jangan berasumsi sistem hanya di internal flash.
- Jangan berasumsi sistem bisa diinstall ulang hanya dengan file resmi yang belum diverifikasi.
- Backup dokumentasi + firmware resmi + pengaturan + kartu.

## Sumber pencarian

Lihat [sources/FIRMWARE-OS-SEARCH.md](sources/FIRMWARE-OS-SEARCH.md) dan [sources/UNVERIFIED-THIRD-PARTY.md](sources/UNVERIFIED-THIRD-PARTY.md). Tidak ada `.img` unknown yang diunduh atau disimpan sebagai firmware resmi.
