# Firmware / OS Search Findings

Pencarian web dilakukan untuk query seperti `GAMESTICK M8 firmware`, `M8 Game Stick firmware update`, `GAMESTICK M8 original SD card image`, `M8 Game Stick recovery`, `GAMESTICK M8 user manual`, dan `M8 reinstall`. **Ini snapshot pencarian, bukan verifikasi sumber resmi.** Tidak ada file firmware/OS yang diunduh atau dimasukkan ke repo.

## Kondisi ketidakpastian

- User specs hanya menyebut `GAMESTICK M8`, `Linux`, `GB2`, `DDR3 256MB`, `Flash 128MB`, `TF Card max 128GB`, emulator `MAME/FC/GB/GBA/GBC/MD/SFC/PS1/ATARI`.
- Tidak ada board revision, serial, versi firmware, manual URL, atau sumber manufacturer.
- Hasil web campuran untuk **GameStick**, **M8 Game Stick Lite 4K**, **M8 Pro**, **M8G**, **SEGAM M8 V5/V6**, **M8-4LAYOUT-V1.2**, **TechBrix M8**, **VILCORN M8**, dan produk lain.
- Karena itu, link di bawah **tidak aman untuk langsung flashing**.

## Source yang mirip "official" tapi belum cocok

- **Mixitronic GameStick Console Operating System (Firmware)** — halaman produk menyebut download file setelah purchase, unzip, pakai Balena Etcher/Win32DiskImager. Perlu diperiksa apakah produknya `GameStick` yang kamu punya atau tidak.
  - https://mixitronics.com/en/products/sistema-operativo-para-consola-gamestick-archivo-para-descarga-1

## Community / unofficial / unknown

- `gamestick-fans/firmware-adb-enabler` — firmware image untuk mengaktifkan ADB, instruksi install update `GameStick-adb-enabler.img`; bukan reinstall OS lengkap dan bukan verifikasi model kamu.
  - https://codeberg.org/gamestick-fans/firmware-adb-enabler
- `GameStick-M8-V6-Toolkit` — tools untuk compatible **Game Stick Lite M8 v6**, bukan OS image resmi; model kamu harus dicocokkan.
  - https://github.com/andrade-anderson/GameStick-M8-V6-Toolkit
- `4kgamestick` — project recovery M8/4K lite; membutuhkan flashing image dan kondisi model tertentu; bukan verified untuk GAMESTICK M8.
  - https://github.com/shymaple/4kgamestick
- **Game Stick Tool V0.2b** — ko-fi tool untuk Game Stick M8/M15 (`SEGAM_066_EM`) backup/restore; perlu verifikasi model dan sumber.
  - https://ko-fi.com/s/513df2b902
- **GameStick firmware creator** — video tutorial membuat firmware image; bukan binary resmi.
  - https://youtube.com/watch?v=VqK-GZ4N5Ew
- **System recovery video M8 Pro** — video tutorial recovery; bukan paket official dan bukan model kamu secara pasti.
  - https://youtube.com/watch?v=kGHDhFbpcxE

## Third-party SD images / backups found

Semua ini **unverified third-party backup**, bukan backup kamu dan bukan firmware official. Jangan flash ke hardware kamu tanpa verifikasi model/board dan instruksi. Lihat [UNVERIFIED-THIRD-PARTY.md](UNVERIFIED-THIRD-PARTY.md).

- `M8-4LAYOUT-V1.2 FIRMWARE IMG` di Internet Archive; user mengatakan tidak ada firmware resmi untuk board revision ini dan membuat backup dengan `dd`; tidak sama pasti dengan `GAMESTICK M8`.
  - https://archive.org/details/gamestick_backup.img
- `M8-4LAYOUT-V1.2 microSD Image Backup` di Internet Archive.
  - https://archive.org/details/m8-4layout-v1-2-2025-07-microsd-backup
- `M8-4LAYOUT v1.2 2025.07 gamestick 4k lite backup` di Internet Archive.
  - https://archive.org/details/m8-4layout-v12-202507-gamestick-image-bkup
- `A8 ... M8 ... v6.0 gamestick backup 16GB` di Internet Archive.
  - https://archive.org/details/A8_20240923Rev1.0_M8_20240926_v6.0-gamestick-backup
- `M8 M8Pro v1.3 X9 20230223 release v2.0` system files di Internet Archive; model `M8 PRO`, bukan GAMESTICK M8.
  - https://archive.org/details/m8-m8pro-gamestick-systemfiles
- `M8 v9.0 ... game stick lite 4k backup` di Internet Archive; model `M8 Lite`, bukan GAMESTICK M8.
  - https://archive.org/details/m8-v9-20240430-emuelec-gamestick
- `M8G V8.0 ... game stick 4k lite backup` di Internet Archive; model `M8G`, bukan GAMESTICK M8.
  - https://archive.org/details/m8g-v8.0-20240706-mg99-bkup
- `M8 Pro ... backup` / `M8-Pro ... backup` di Internet Archive; model `M8 Pro`, bukan GAMESTICK M8.
  - https://archive.org/details/M8-Pro-Mini-gamebox-backup
  - https://archive.org/details/game-stick-2.0-m-8-pro-1.3-bkp
- `SEGAM ... backup` di Internet Archive/Reddit; model `SEGAM M8`, bukan GAMESTICK M8.
  - https://archive.org/details/SEGAM-M15-8001100_v8.0.2025-08-22.7z

## Manual results found

Manual results di manuals.plus/scribd/etc tidak membuktikan cocok untuk GAMESTICK M8 persis. Sebelum pakai, bandingkan screenshot hardware dan kontrol. Contoh hasil:

- `M8 GAME STICK LITE 4K Retro Games Console User Manual`
- `M8 4K Retro Game Stick User Manual`
- `Retro Game Console Stick M8 User Manual`
- `VILCORN M8 Game Stick Lite 4K ...`
- `Data Frog Y3 Arcade with M8 TV Stick ...`
- `TechBrix M8 Lite ...`

## DirtyWave warning

`DirtyWave/M8Firmware` di GitHub adalah firmware untuk **DirtyWave M8** (produk lain), bukan OS/firmware **M8 Game Stick**. Jangan pakai untuk reinstall console ini.

## Practical conclusion

Kalau console masih boot dan kamu punya kartu, **backup raw kartu kamu sendiri adalah sumber reinstall paling aman**. Kalau console tidak boot dan tidak ada backup, butuh **instruksi resmi + firmware cocok model** atau **image community yang terverifikasi untuk board revision sama**; repo ini tidak bisa menjamin itu.
