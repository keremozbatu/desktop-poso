# Dashboard Hidrologi PLTA Poso (desktop)

Tampilan layar lebar dengan widget interaktif untuk Danau Poso: elevasi, cadangan air, inflow/outflow, prakiraan hujan per stasiun ARR, simulasi elevasi, dan RAE vs aktual.

- Data: Sheet "00. Input Data Hidrologi" lewat Apps Script (cadangan: snapshot di `poso-model.js`)
- Hujan prakiraan: Open-Meteo, total 07:00–07:00 WITA
- Model: hujan–limpasan Danau Poso, sama dengan HydrologyApp (`hidrologi-poso`)

Widget bisa digeser (⋮⋮), diubah lebarnya (↔), dan disembunyikan; tata letak tersimpan di browser. Data diperbarui otomatis tiap 15 menit.
