# Restore GAMESTICK M8 SD Card Backup

**Peringatan:** restore ke kartu akan menulis/menghapus isi kartu. Untuk restore full raw image, salah memilih `/dev/...` bisa menghancurkan data di disk sistem atau disk lain. Periksa `lsblk`/`diskutil list`/Disk Management sebelum menjalankan command.

## Sebelum restore

1. Simpan backup terbaru di tempat lain; jangan restore dari satu-satunya copy.
2. Colok kartu baru atau kartu kosong yang kapasitasnya cukup.
3. Unmount semua partisi kartu tujuan.
4. Jangan memilih `/dev/sda`, `/dev/nvme0n1`, disk sistem, atau device yang tidak kamu kenal.
5. Kalau pakai kartu bekas, pastikan kamu siap menghapus seluruh isinya.
6. Untuk GAMESTICK M8, menurut spesifikasi sistem inti tidak di kartu; restore kartu tidak memperbaiki firmware/OS internal. Kalau console tidak menyala, perlu panduan resmi console, bukan hanya restore kartu.

## Restore file-level snapshot

Gunakan snapshot `backups/<YYYYMMDD-HHMMSS>/`. Salin **isi di dalam snapshot** ke root kartu baru, bukan menyalin folder `backups/<timestamp>` itu sendiri ke dalam kartu.

Contoh Linux, setelah kartu baru diformat sesuai filesystem yang sesuai dan di-mount di `/mnt/sdcard`:

```bash
# unmount, format secara sadar, lalu mount lagi; langkah format tidak diotomatiskan di sini
rsync -aH /path/to/repo/backups/<STAMP>/ /mnt/sdcard/
sync
```

Kalau `rsync` tidak ada, `cp -a /path/to/repo/backups/<STAMP>/. /mnt/sdcard/`. Verifikasi checksum dari snapshot sebelum restore, dan setelah restore coba console.

Verifikasi snapshot sebelum restore:

```bash
( cd /path/to/repo/backups/<STAMP> && sha256sum -c ../../manifests/<STAMP>.sha256 )
```

## Restore full raw image (.img)

Raw image harus dikembalikan ke kartu tujuan secara keseluruhan. Ini **lebih destruktif** daripada copy file karena menimpa partition table/filesystem.

Linux contoh (ganti `/dev/sdX` dengan kartu tujuan, **bukan** disk sistem):

```bash
# periksa target
lsblk
# unmount semua partisi target
sudo umount /dev/sdX1 2>/dev/null || true
sudo umount /dev/sdX2 2>/dev/null || true

sudo dd if=/path/to/repo/images/sdcard-<STAMP>.img of=/dev/sdX bs=4M status=progress conv=sync
sync
```

Alternatif yang lebih aman untuk banyak pengguna: **balenaEtcher**, **Win32DiskImager**, atau **USB Image Tool**, dengan memilih `.img` sebagai source dan kartu tujuan yang benar.

Verifikasi panjang yang dibandingkan harus sesuai ukuran image. Jangan `cmp` ke kapasitas penuh kartu kalau image tidak sepanjang itu. Contoh sederhana di Linux kalau target masih sama dan tidak ditulis lagi:

```bash
IMG=/path/to/repo/images/sdcard-<STAMP>.img
SIZE=$(stat -c %s "$IMG")
sudo cmp -n "$SIZE" /dev/sdX "$IMG"
```

Kemudian unmount kartu, colok ke GAMESTICK M8, dan test game. Jangan membuang kartu lama sebelum hasil restore terverifikasi.
