# GAMESTICK M8 SD Card Backup

Repo lokal untuk backup **isi TF/SD card** GAMESTICK M8 supaya kalau kartu hilang, rusak, terformat, atau salah hapus file, masih ada salinan yang bisa dipulihkan.

## Catatan penting

- Menurut spesifikasi produk yang kamu share, **System: Linux**, **Flash: 128 MB**, dan **TF Card support sampai 128 GB**. Itu menunjukkan sistem inti/firmware tidak sama dengan kartu TF; repo ini membuat backup **isi kartu TF/SD**, bukan backup sistem internal console.
- Kalau kartu hilang, backup kartu tidak otomatis backup firmware/OS internal. Kalau kamu memodifikasi firmware/Linux di console, buat backup terpisah dari sistem/firmware kalau ada cara resmi; jangan asumsi kartu SD ini cukup.
- **Hanya backup game/ROM/file yang kamu punya secara legal.** Jangan upload ROM bajakan atau backup kartu yang berisi konten ilegal ke remote publik. Game built-in pada console bukan otomatis termasuk isi kartu SD; backup ini hanya untuk konten di kartu.
- Jangan pernah test restore ke kartu asli tanpa punya backup terbaru. Untuk restore full image, salah memilih `/dev/...` bisa **menghapus data di disk lain**.

## Yang sudah dicari

Pencarian menemukan panduan umum untuk M8 Game Stick yang menyarankan **clone kartu SD asli ke kartu baru** memakai tool seperti **Win32DiskImager** atau **USB Image Tool**. Ada juga image backup pihak ketiga untuk model mirip di Archive.org. Repo ini **tidak mengunduh atau memverifikasi image pihak ketiga**; sumber paling aman adalah backup sendiri dari kartu asli GAMESTICK M8 kamu.

## Struktur repo

```text
.
├── backups/                 # snapshot file-level, satu folder per timestamp
├── images/                  # raw disk image (.img) kalau dipakai
├── manifests/               # checksum SHA-256 untuk verifikasi
├── scripts/
│   ├── backup-sdcard.sh     # copy isi kartu + buat manifest
│   └── make-disk-image.sh   # raw image /dev/sdX -> .img
├── README.md
├── RESTORE.md
├── REINSTALL.md
├── COMPLETE-BACKUP.md
├── PACKAGE.md
├── sources/
│   ├── OFFICIAL.md
│   ├── FIRMWARE-OS-SEARCH.md
│   ├── UNVERIFIED-THIRD-PARTY.md
│   └── TOOLS.md
└── console/
```

`backups/`, `images/`, dan `manifests/` sengaja punya `.gitkeep`. Kalau ukuran backup besar (mis. kartu 32/64/128 GB), pertimbangkan penyimpanan terpisah, Git LFS, atau remote besar; jangan pakai GitHub publik untuk konten yang tidak boleh dibagikan.

## Backup file-level

Colok kartu **read-only kalau memungkinkan**, unmount dari console, lalu mount read-only di PC. Jalankan:

```bash
cd gamestick-m8-sd-backup
scripts/backup-sdcard.sh /path/to/sdcard
```

Contoh path mount yang umum, tapi sesuaikan dengan `lsblk`/`df`:

```bash
# Linux
scripts/backup-sdcard.sh /mnt/sdcard
scripts/backup-sdcard.sh /media/$USER/SDCARD

# macOS
scripts/backup-sdcard.sh /Volumes/SDCARD
```

Script membuat:

```text
backups/<YYYYMMDD-HHMMSS>/       # salinan isi kartu
manifests/<YYYYMMDD-HHMMSS>.sha256
```

Menggunakan `rsync -aH` kalau `rsync` ada; kalau tidak, `cp -a`. Kalau memungkinkan, gunakan Linux untuk menjaga symlink, izin, timestamp, dan nama file panjang. Kartu FAT32 biasanya tidak menyimpan izin Unix sempurna; ini tergantung filesystem kartu, bukan karena repo ini.

Verifikasi snapshot:

```bash
STAMP=<YYYYMMDD-HHMMSS>
( cd backups/$STAMP && sha256sum -c ../../manifests/$STAMP.sha256 )
```

## Backup full raw image (.img)

Raw image paling cocok kalau ingin menyimpan **seluruh kartu**, termasuk partition table/layout/filesystem, bukan hanya file. Kelemahannya ukurannya sama dengan kapasitas kartu dan butuh ruang disk kosong yang cukup.

Pastikan kamu memilih **block device kartu SD**, bukan folder mount dan bukan disk sistem. Periksa dulu:

```bash
lsblk
# atau di Linux:
findmnt
```

Contoh kalau kartu adalah `/dev/sdX` (**ganti X; jangan copy buta**):

```bash
# unmount semua partisi kartu dulu
sudo umount /dev/sdX1 2>/dev/null || true
sudo umount /dev/sdX2 2>/dev/null || true

scripts/make-disk-image.sh /dev/sdX images/sdcard-$(date +%Y%m%d-%H%M%S).img
```

Script meminta `sudo` untuk `dd`, menolak kalau source bukan block device, menolak output yang sudah ada, dan berusaha menolak kalau ada partisi kartu yang masih mounted. Tetap periksa `lsblk` sendiri sebelum menjalankan.

Verifikasi image terhadap kartu asli kalau kartu masih tersedia:

```bash
sudo cmp /dev/sdX images/sdcard-<timestamp>.img
```

Di macOS/Windows, tool seperti **USB Image Tool**, **Win32DiskImager**, **balenaEtcher**, atau `dd` yang kamu kuasai juga bisa dipakai; pastikan source/target benar.

## Backup ke git remote

Repo sudah `git init`. Setelah memilih remote **private** dan memastikan tidak ada konten ilegal/sensitif:

```bash
git add .
git commit -m "Backup GAMESTICK M8 SD card"
git remote add origin <REMOTE_URL>
git push -u origin master
```

Kalau branch bernama `main`, sesuaikan `git push -u origin main`. Untuk backup kartu besar, pertimbangkan penyimpanan objek terpisah atau Git LFS; git biasa bisa lambat untuk binary besar.

## Backup lengkap

Untuk checklist backup **console/system + kartu SD + game/ROM + pengaturan + dokumentasi + verifikasi + restore**, lihat [COMPLETE-BACKUP.md](COMPLETE-BACKUP.md). Folder `console/` memisahkan backup/dokumentasi console dari backup isi kartu. Backup sistem internal console hanya kalau ada metode resmi/aman; jangan asumsikan internal flash bisa di-dump.

## Restore

Lihat [RESTORE.md](RESTORE.md). Selalu simpan copy terbaru di tempat lain dan test kartu hasil restore di console sebelum membuang kartu lama.
