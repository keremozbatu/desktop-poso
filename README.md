# Dashboard Hidrologi PLTA Poso (desktop)

Tampilan layar lebar dengan widget interaktif untuk Danau Poso: elevasi, cadangan air, inflow/outflow, prakiraan hujan per stasiun ARR, simulasi elevasi, dan RAE vs aktual.

- Data: Sheet "00. Input Data Hidrologi" lewat Apps Script (cadangan: snapshot di `poso-model.js`)
- Hujan prakiraan: Open-Meteo, total 07:00–07:00 WITA
- Model: hujan–limpasan Danau Poso, sama dengan HydrologyApp (`hidrologi-poso`)

Widget bisa digeser (⋮⋮), diubah lebarnya (↔), dan disembunyikan; tata letak tersimpan di browser. Data diperbarui otomatis tiap 15 menit.

## Kamar Pixel Poso (wallpaper Windows)

Folder [`kamar-pixel/`](kamar-pixel/) berisi wallpaper desktop pixel art untuk [Lively Wallpaper](https://livelywallpaper.net/): kamar dengan aksen PLTA dan hidrologi, kelinci, serta widget harian (jam & curah hujan, kalender libur Indonesia + jadwal, tugas, pomodoro, jurnal, sticky note).

- Paket siap impor: `kamar-pixel/windows/Paket Kamar Pixel Poso v03 2026-11-28.zip`
- Cara pasang: `kamar-pixel/windows/paket/BACA DULU.txt` (wajib nyalakan **Disk cache** di Lively)
- Membuat ulang ZIP: `bash kamar-pixel/windows/buat-paket.sh`
