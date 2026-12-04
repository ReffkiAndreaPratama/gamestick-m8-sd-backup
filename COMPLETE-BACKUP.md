# Complete GAMESTICK M8 Backup Checklist

Tujuan: simpan semua yang bisa diverifikasi supaya console, kartu, game, pengaturan, dan dokumentasi bisa dipulihkan. **Tidak semua layer bisa dibuat kalau tidak ada console/firmware source, dan repo ini tidak memalsukan backup sistem.**

## Layer backup

1. **Dokumentasi model & package**
   - Simpan spesifikasi, isi paket, serial number kalau ada, versi firmware, tanggal backup di `console/`.
   - Template isi paket: [PACKAGE.md](PACKAGE.md).
   - Spesifikasi sumber dari user: [console/GAMESTICK-M8-SPECS.md](console/GAMESTICK-M8-SPECS.md).
   - Manual resmi, PDF, gambar, atau link arsip simpan di `console/manuals/`.
2. **Sistem console / firmware**
   - Sistemnya Linux; spesifikasi menyebut **flash internal 128 MB**.
   - **Tidak ada klaim bahwa internal flash bisa di-dump** dengan `dd`, `mtd`, `flashrom`, USB, atau ADB. Menurut dokumen yang tersedia, metode resmi tidak disertakan.
   - Simpan **firmware resmi/recovery image** di `console/firmware/` kalau kamu mendapatkannya dari sumber resmi.
   - Simpan instruksi recovery resmi di `console/recovery/`.
   - Jangan menjalankan command flashing/reflash/dd ke internal storage tanpa dokumentasi resmi, boot recovery yang pasti, dan backup yang terverifikasi; salah target bisa membuat console **brick**.
   - Catat konfigurasi console di `console/settings/` dan screenshot/catatan di `console/notes/`, tapi jangan simpan password, token, Wi-Fi key, atau secret.
3. **SD/TF card**
   - **File-level snapshot**: `scripts/backup-sdcard.sh /mount/sdcard`.
   - **Full raw image**: `scripts/make-disk-image.sh /dev/sdX images/sdcard-...img` setelah `lsblk`, unmount, dan memastikan `/dev/sdX` adalah kartu.
   - Snapshot file-level + raw image adalah dua lapis; keduanya disimpan terpisah dari console.
4. **Game/ROM/file tambahan**
   - Hanya backup game/ROM yang kamu punya secara legal.
   - Catat folder layout, versi, dan sumber legal di `console/notes/`; checksum otomatis dibuat di `manifests/`.
   - Game built-in pada console bukan otomatis termasuk kartu; butuh backup sistem resmi kalau ingin disimpan juga.
5. **Pengaturan & controller**
   - Catat bahasa, mapping kontroler, emulator settings, folder game, audio/video settings, dan perubahan yang kamu buat di `console/settings/`.
   - Kalau kamu tahu file konfigurasi di kartu atau internal storage, pastikan tercakup di snapshot/image; kalau tidak tahu, jangan asumsikan.
6. **Verifikasi & offsite**
   - Verifikasi checksum: `scripts/verify-backup.sh backups/<STAMP>`.
   - Untuk raw image, bandingkan image dengan source kalau source masih tersedia; kalau image selesai ditulis, tidak ada verifikasi yang setara dengan hanya melihat file `.img` ada.
   - Simpan copy di **tempat terpisah** (disk lain + offsite/cloud private). Jangan simpan satu-satunya backup di kartu yang sedang di-backup.
   - Test restore ke kartu kosong dan test console. Baca [RESTORE.md](RESTORE.md).

## Reinstall / recovery lengkap

Lihat [REINSTALL.md](REINSTALL.md). Sumber firmware/OS dicatat di [sources/](sources/), termasuk source resmi yang belum ada, link pihak ketiga yang unverified, dan warning model mirip seperti **DirtyWave M8Firmware** yang tidak cocok. Tidak ada firmware/OS resmi yang diunduh atau diklaim cocok tanpa verifikasi model/board.

## Urutan restore kasar

1. Pulihkan/verifikasi console firmware **hanya memakai metode resmi** kalau memang diperlukan.
2. Siapkan kartu baru/cukup kapasitas.
3. Restore raw image full-card **atau** format sesuai filesystem lalu copy isi file-level snapshot ke root kartu.
4. Kembalikan pengaturan yang tidak tercakup kartu dari `console/settings/`.
5. Verifikasi checksum, unmount benar, colok console, test game.
6. Jangan membuang backup lama sampai hasil restore terverifikasi.

## Yang tidak bisa saya jamin

- Backup internal flash console kalau tidak ada metode resmi/akses root yang aman.
- Firmware update/recovery kalau sumbernya tidak diberikan.
- Kompatibilitas semua ROM/game.
- Preservasi izin filesystem pada kartu FAT32 yang tidak menyimpan Unix permissions.
- Kelegalan game/ROM yang kamu simpan; itu tanggung jawab pengguna.
