# animASCIauto

Animasi logo ASCII futuristik di terminal — logo muncul efek hologram, berputar 3D, kena glitch, sampai **video yang diputar langsung jadi ASCII** di terminal.

> Dibuat pakai Bash + Python3, tanpa library tambahan. Satu file script, semua pengaturan ada di bagian atasnya.

---

## Fitur

### Logo ASCII (`logo*.txt`)
- **Efek masuk:** `hologram` (laser + dekripsi), `matrix` (hujan digital), `sebar` (partikel dari segala arah), atau `acak` (gonta-ganti)
- **Putar 3D tebal** dengan perspektif, kemiringan, dan dinding samping bergradasi warna (`MODE=3d`), atau putar gepeng, atau geser
- **Glitch** saat berputar dan saat ganti logo — bisa diatur jeda, lama, dan kekuatannya
- Warna 256 (`WARNA_LOGO`, `WARNA_PUTAR`, `WARNA_EFEK`, `WARNA_GLITCH`, dst.) — kode 0–255
- Logo otomatis dirapikan dan diperkecil mengikuti ukuran terminal, dan digambar ulang kalau terminal di-resize
- Urutan logo bisa urut nomor atau acak, bisa loop terus atau berhenti setelah 1× putaran

### Video → ASCII
- Taruh file video di folder yang sama, video ikut diputar bergantian dengan logo sesuai nama file
- Format yang didukung: `mp4 mkv mov webm avi gif 3gp` (butuh `ffmpeg`)
- Gaya `ascii` (huruf ` .:-=+*#%@`) atau `blok` (kotak warna, lebih tajam)
- Warna `asli` (warna video), `hijau` (gaya matrix), atau `putih`; mode truecolor 24-bit atau 256 warna
- Boleh batasi durasi per video, atur kecerahan, FPS, dan suara (`ffplay`)

### Lainnya
- Pasang ke `~/.bashrc` biar animasi jalan tiap buka terminal (`--pasang` / `--hapus`)
- Tekan tombol apa saja untuk keluar di tengah animasi
- Pengaturan per-logo: ukuran, jeda, putar, warna, tebal, efek masuk bisa beda tiap file

---

## Struktur Folder

```
animASCIauto/
├── logorun2.sh                  ← script utama (logo + video ASCII) ★ pakai ini
├── logo1.txt                    ← contoh logo ASCII
├── logo3.txt
├── logo4.txt
├── logo5.txt
├── logo6.txt
├── logo7.txt
├── logo8.txt                    ← contoh isi teks / quote
├── PART15seedance2.6.mp4        ← contoh video yang diputar jadi ASCII
└── autoascci/                   ← versi lama (logo saja, tanpa video)
    ├── logo.sh
    ├── logorun.sh
    └── log2.sh
```

---

## Requirements

| Kebutuhan | Keterangan |
|---|---|
| Bash | Hampir semua Linux/macOS punya |
| Python 3 | Wajib. Mesin animasinya ditulis pakai Python |
| FFmpeg | Hanya untuk fitur video → ASCII (+ `ffplay` kalau mau suara) |
| Terminal | Minimal mendukung 256 warna. Truecolor lebih bagus |

**Termux:**
```bash
pkg install python ffmpeg
```

**Ubuntu/Debian:**
```bash
sudo apt install python3 ffmpeg
```

**macOS:**
```bash
brew install python3 ffmpeg
```

---

## Cara Pakai

```bash
git clone https://github.com/vynnxidn/animASCIauto.git
cd animASCIauto
bash logorun2.sh
```

### Opsi

| Perintah | Fungsi |
|---|---|
| `bash logorun2.sh` | Jalankan animasi (tekan tombol apa saja = keluar) |
| `bash logorun2.sh --pasang` | Pasang ke `~/.bashrc` (jalan tiap buka terminal) |
| `bash logorun2.sh --hapus` | Lepas dari `~/.bashrc` |
| `bash logorun2.sh --ukur` | Lihat ukuran terminal (kolom × baris) |
| `bash logorun2.sh --daftar` | Lihat daftar logo & video yang terbaca |

### Pasang ke `.bashrc`

```bash
bash logorun2.sh --pasang
# buka terminal baru untuk melihatnya
bash logorun2.sh --hapus    # untuk melepasnya lagi
```

---

## Tambah Logo Sendiri

1. Taruh file teks ASCII di folder ini, namanya harus cocok pola `logo*.txt`
   (contoh: `logo9.txt`, `logo10.txt`)
2. Urutan tampil mengikuti nomor di nama file
3. Edit logo aslinya langsung — spasi di depan tiap baris akan dirapikan otomatis

## Tambah Video Sendiri

1. Taruh file video di folder ini (format: `mp4 mkv mov webm avi gif 3gp`)
2. Video akan tampil bergantian dengan logo, urut berdasarkan nama file
3. Pastikan `ffmpeg` sudah terpasang, kalau tidak videonya dilewati

---

## Konfigurasi

Semua pengaturan ada di bagian atas `logorun2.sh`.

> ⚠️ **Penting:** jangan pakai spasi di kiri/kanan tanda `=`
> ✅ `JEDA_LOGO=1.5` ❌ `JEDA_LOGO = 1.5`

### Logo & Urutan

| Variabel | Default | Keterangan |
|---|---|---|
| `DIR_LOGO` | folder script | Folder tempat file logo & video |
| `POLA` | `logo*.txt` | Pola nama file logo |
| `ACAK` | `0` | `1` = urutan acak |
| `MULAI_DARI` | `1` | Mulai dari logo ke berapa |
| `ULANG` | `1` | `0` = loop terus, `1` = sekali putaran, `2` = dua kali |
| `LOGO_BAWAAN` | `0` | `1` = logo bawaan di dalam script ikut ditampilkan |

### Waktu & Kecepatan

| Variabel | Default | Keterangan |
|---|---|---|
| `LAMA_MASUK` | `0.33` | Lama efek muncul (detik) |
| `LAMA_HILANG` | `0.33` | Lama efek hilang sebelum logo berikutnya |
| `JEDA_LOGO` | `1.5` | Logo diam sebelum berputar |
| `LAMA_PUTAR` | `0` | Lama berputar sebelum ganti logo (`0` = tanpa putar) |
| `KECEPATAN` | `2.0` | Kecepatan semua animasi (`2` = dua kali lebih cepat) |
| `KECEPATAN_PUTAR` | `1.8` | Kecepatan putar |
| `FPS` | `60` | Frame per detik (turunkan kalau patah-patah) |
| `MODE` | `3d` | `3d` = putar 3D tebal, `putar` = putar gepeng, `geser` = jalan |

### Efek Masuk & 3D

| Variabel | Default | Keterangan |
|---|---|---|
| `MASUK` | `hologram` | `hologram` / `matrix` / `sebar` / `acak` |
| `KILAT` | `1` | Kilatan terang saat logo selesai terbentuk |
| `TEBAL` | `8` | Ketebalan logo 3D dalam kolom (`0` = gepeng) |
| `PERSPEKTIF` | `0.25` | Bagian jauh mengecil (`0`–`0.6`) |
| `MIRING` | `0.12` | Kemiringan logo |
| `KARAKTER_SISI` | _(kosong)_ | Huruf dinding samping, contoh `"#"` |

### Glitch

| Variabel | Default | Keterangan |
|---|---|---|
| `JEDA_GLITCH` | `0.9` | Jeda antar glitch (detik) |
| `LAMA_GLITCH` | `0.2` | Lama tiap glitch |
| `KEKUATAN_GLITCH` | `4` | Jumlah garis glitch (`0` = mati) |
| `GLITCH_PINGGIR` | `60` | Kepadatan garis ke pinggir layar (0–100) |
| `GLITCH_GANTI` | `0.7` | Glitch saat ganti logo (`0` = mati) |

### Ukuran & Warna

| Variabel | Default | Keterangan |
|---|---|---|
| `UKURAN` | `100` | Ukuran logo, persen dari layar (10–100) |
| `PERBESAR` | `0` | `1` = logo kecil boleh diperbesar |
| `WARNA_LOGO` | `46` | Warna logo diam |
| `WARNA_PUTAR` | `51` | Warna saat berputar |
| `WARNA_EFEK` | `39 45 51 99` | Warna saat menyebar/berkumpul |
| `WARNA_GLITCH` | `201 196 51 231` | Warna glitch |

### Video → ASCII

| Variabel | Default | Keterangan |
|---|---|---|
| `VIDEO` | `1` | `1` = putar video juga, `0` = logo saja |
| `EKSTENSI_VIDEO` | `mp4 mkv mov webm avi gif 3gp` | Format video yang dibaca |
| `GAYA_VIDEO` | `ascii` | `ascii` = huruf, `blok` = kotak warna |
| `WARNA_VIDEO` | `asli` | `asli` / `hijau` / `putih` |
| `TRUECOLOR` | `0` | `1` = jutaan warna, `0` = 256 warna |
| `FPS_VIDEO` | `15` | Frame video per detik |
| `LAMA_VIDEO` | `0` | Batas detik per video (`0` = sampai habis) |
| `TERANG` | `1.2` | Kecerahan video |
| `SUARA` | `0` | `1` = putar suara juga (butuh `ffplay`) |
| `HURUF` | ` .:-=+*#%@` | Dari gelap ke terang |

### Pengaturan Khusus Per Logo

Satu baris per logo di variabel `KHUSUS` — pilihannya: `ukuran`, `jeda`, `putar`, `warna`, `tebal`, `masuk`.

```bash
KHUSUS="
logo8.txt  jeda=9
# logo3.txt tebal=14 warna=46 masuk=matrix
"
```

Baris yang diawali `#` tidak aktif.

---

## Versi Lama

Folder [`autoascci/`](autoascci/) berisi versi sebelumnya yang hanya memainkan logo (tanpa video ASCII):

- `logo.sh` — versi awal: menyebar → berkumpul → berputar + glitch
- `logorun.sh` — tambah efek masuk futuristik + putar 3D
- `log2.sh` — varian efek menyebar/berkumpul

Pakai `logorun2.sh` di folder utama untuk versi terbaru.

---

## Troubleshooting

| Masalah | Solusi |
|---|---|
| `logo: butuh python3` | Install Python 3 (lihat Requirements) |
| Video dilewati, `pasang ffmpeg dulu` | Install ffmpeg: `pkg install ffmpeg` (Termux) / `sudo apt install ffmpeg` |
| Warna kacau / tidak akurat | Set `TRUECOLOR=1`, atau pakai terminal yang mendukung truecolor |
| Animasi patah-patah | Turunkan `FPS` dan `FPS_VIDEO` |
| Logo kepotong / tidak pas | Sesuaikan `UKURAN`, atau jalankan `--ukur` untuk cek ukuran terminal |
| Tidak ada logo yang tampil | Cek nama file cocok `logo*.txt`, lalu lihat hasilnya dengan `--daftar` |

---

## Credit

Dibuat oleh **vynnxidn** — VYNXIDN PROJECT

`WELCOME TO VYNXIDN PROJECT`

---

## Tags

#asciiart #asciianimation #terminalanimation #videotoascii #ascii #terminal #bash #python3 #ffmpeg #cli #termux #linux #animation #logoanimation #glitchart #hologram #matrix #textart #asciibanner #shellscript #opensource #github #viral
