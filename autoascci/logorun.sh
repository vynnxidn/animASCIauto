#!/usr/bin/env bash
# =====================================================================
#  ANIMASI LOGO  :  muncul futuristik -> logo -> putar 3D + glitch
# ---------------------------------------------------------------------
#   bash logo.sh            jalankan (tekan tombol apa saja = keluar)
#   bash logo.sh --pasang   pasang ke ~/.bashrc
#   bash logo.sh --hapus    lepas dari ~/.bashrc
#   bash logo.sh --ukur     lihat ukuran terminal
#   bash logo.sh --daftar   lihat file logo yang terbaca
# =====================================================================
 
# Folder tempat skrip ini berada (jangan diubah)
DIR_SKRIP="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
 
# #####################################################################
# ##                  PENGATURAN - SILAKAN EDIT                      ##
# ##   Aturan: tanpa spasi di kiri/kanan tanda =   (JEDA_LOGO=2)     ##
# #####################################################################
 
# ---------- FILE LOGO ----------
DIR_LOGO="$DIR_SKRIP"        # folder logo. Contoh: DIR_LOGO="$HOME/logoku"
POLA="logo*.txt"             # nama file yang dibaca (logo1.txt, logo2.txt, ...)
ACAK=0                       # 0 = urut nomor, 1 = urutan acak
MULAI_DARI=1                 # mulai dari logo ke berapa
ULANG=0                      # 0 = loop terus, 1 = sekali putaran lalu keluar, 2 = dua kali
LOGO_BAWAAN=0                # 1 = logo asli di skrip ikut ditampilkan
 
# ---------- WAKTU (detik) ----------
LAMA_MASUK=2.8               # lama efek muncul (dari tiada jadi ada)
LAMA_HILANG=0.7              # lama efek hilang sebelum logo berikutnya
JEDA_LOGO=2.0                # logo diam sebelum berputar
LAMA_PUTAR=5.0               # lama berputar sebelum ganti logo (0 = tanpa putar)
 
# ---------- KECEPATAN ----------
KECEPATAN=1.0                # kecepatan SEMUA animasi (2 = dua kali lebih cepat)
KECEPATAN_PUTAR=1.8          # kecepatan putar (makin besar makin cepat)
FPS=30                       # frame per detik (turunkan kalau HP patah-patah)
MODE="3d"                    # 3d = putar 3D tebal, putar = putar gepeng, geser = jalan
 
# ---------- EFEK MASUK ----------
MASUK="acak"                 # hologram = laser + dekripsi, matrix = hujan digital,
                             # sebar = partikel dari segala arah, acak = gonta-ganti
KILAT=1                      # 1 = kilatan terang saat logo selesai terbentuk
 
# ---------- 3D ----------
TEBAL=8                      # ketebalan logo dalam kolom (0 = gepeng, 16 = tebal sekali)
PERSPEKTIF=0.25              # bagian yang jauh mengecil (0 = mati, maks 0.6)
MIRING=0.12                  # logo agak miring supaya sisi atas/bawah kelihatan (0 = tegak)
KARAKTER_SISI=""             # huruf untuk dinding samping, contoh "#" (kosong = ikut logo)
WARNA_BELAKANG=25            # warna muka belakang
WARNA_SISI="17 18 19 20 26"  # gradasi dinding samping: jauh -> dekat
 
# ---------- GLITCH ----------
JEDA_GLITCH=0.8              # jeda antar glitch (makin kecil makin sering)
LAMA_GLITCH=0.2              # lama tiap glitch
KEKUATAN_GLITCH=4            # jumlah garis glitch (0 = mati)
GLITCH_PINGGIR=60            # kepadatan garis ke pinggir layar, 0-100
GLITCH_GANTI=0.4             # glitch saat mau ganti logo (0 = mati)
 
# ---------- UKURAN ----------
UKURAN=90                    # ukuran logo, persen dari layar (10-100)
PERBESAR=0                   # 1 = logo kecil boleh diperbesar memenuhi UKURAN
 
# ---------- WARNA (kode 0-255) ----------
WARNA_LOGO=231               # logo diam (231 putih)
WARNA_PUTAR=51               # saat berputar (51 cyan, 46 hijau, 196 merah)
WARNA_EFEK="39 45 51 99"     # warna saat menyebar/berkumpul
WARNA_GLITCH="201 196 51 231"
 
# ---------- KHUSUS PER LOGO (opsional) ----------
# Satu baris per logo:  namafile  ukuran=..  jeda=..  putar=..  warna=..  tebal=..  masuk=..
KHUSUS="
# logo2.txt ukuran=60 jeda=4
# logo3.txt tebal=14 warna=46 masuk=matrix
"
 
# #####################################################################
# ##            BATAS PENGATURAN - di bawah ini mesin program        ##
# #####################################################################
 
SKRIP="$DIR_SKRIP/$(basename "${BASH_SOURCE[0]}")"
RC="$HOME/.bashrc"
 
hapus_blok() {
  [ -f "$RC" ] && sed -i.bak '/^# >>> logo-anim >>>$/,/^# <<< logo-anim <<<$/d' "$RC"
}
 
case "$1" in
  --pasang)
    # .bashrc menunjuk ke file ini, jadi hasil edit langsung berlaku
    hapus_blok
    {
      echo '# >>> logo-anim >>>'
      printf '[[ $- == *i* && -t 0 && -t 1 && -f %q ]] && bash %q\n' "$SKRIP" "$SKRIP"
      echo '# <<< logo-anim <<<'
    } >> "$RC"
    echo "Terpasang di $RC -> $SKRIP"
    exit 0 ;;
  --hapus)
    hapus_blok; echo "Sudah dilepas."; exit 0 ;;
  --ukur)
    echo "Lebar: $(tput cols) kolom, tinggi: $(tput lines) baris"; exit 0 ;;
esac
 
PY=$(command -v python3 || command -v python)
if [ -z "$PY" ]; then
  echo "logo: butuh python3 (Termux: pkg install python | Ubuntu: sudo apt install python3)"
  exit 1
fi
 
# Logo asli, dipakai kalau LOGO_BAWAAN=1 atau tidak ada file logo
IFS= read -r -d '' LOGO <<'LOGO_END'
                                                    _aL_
                                                    q@@@@
                                                    J@@@@
                                                    J@@@@
                                                    J@@@@
                                               i_   J@@@B    _
                                               I@p   `%F   _@@
                                               I@@@L     _g@@@
                                               ^B@@@B_ _g@@@@P
                                                 5@@@@B@@@@B`
                                          IL       M@@@@@BF      _g
                                          I@BL      J@@@@      _g@@
            aqu_        p__       s_      I@@@BL    J@@@@    _g@@@@      _u        _uF       __qp_
           {@@@@@p_     3@@gu      B@gL_  `M@@@@BL  J@@@@  _g@@@@BF   _g@@F     _q@@B     _q@@@@@@
            "%@@@@@@gL   E@@@L     J@@@@    `%@@@@B_J@@@@ g@@@@BF    2@@@B      @@@@F  _q@@@@@@BF`
               `5W@@@@L   @@@@,     B@@@E     `%@@@@W@@@@@@@@BF      @@@@F     i@@@F   g@@@@R"`
                  `f```   3@@@&     `@@@@_      `%@@@@@@@@@@F       i@@@B     _@@@B    ``"`
                      ___aq@@@@b_    %@@@E        `%@@@@@@F`       _@@@@F   _u@@@@BLa___
                =qq@@@@@@@@@@@@@@@gu_ @@@@L         J@@@@`         @@@@E__q@@@@@@@@@@@@@@@Bpm
                  `"R@@BWFff`?5B@@@@@B@@@@B         J@@@@         J@@@@W@@@@@@WF`"fFWWB@BF`
                                `^R@@@@@@@@L        J@@@@         @@@@@@@@BFF`
                              ___aqg@@@@@@@@Bp_     J@@@B     __qB@@@@@@@@pLL__
                      ___aqq@@@@@@@@@@@@@W@@@@@@q_   %@B"  _g@@@@@@@W@@@@@@@@@@@@qqLa___
                      `fR@@@@@@@BWFF"``   `T%B@@@@&       ~@@@@@WF`   ```f5WWB@@@@@@BF``
                          `f"``               `fffF        fFfF`               ``f"`
 
                         _gqqLa__            _uqq@p       ~q@qp__           ___aqqqu_
                      -q@@@@@@@@@@@gqLa____q@@@@@@F   __   %@@@@@BL____aqq@@@@@@@@@@@Bp-
                         ``f5WW@@@@@@@@@@@@@@@@W"`   @@@L   `5W@@@@@@@@@@@@@@@BWPf"``
                                 ``Z@@@@@@@BFF      J@@@@      `"R@@@@@@@E_``
                     ___       _ug@@@@@@@@@F        J@@@@         $@@@@@@@@Bp__       ___
                 __q@@@@@@gqLg@@@@@@BF@@@@E         J@@@@          @@@@FR@@@@@@guqq@@@@@@BL_
                "ffHWWB@@@@@@@@@@WF` ~@@@@`         J@@@@L         T@@@E  T%B@@@@@@@@@@BWWFfF
                        ```@@@@F`    @@@@F        g@@@@@@@B_        B@@@L    `E@@@E``
                 __qLa,   i@@@E     2@@@B       2@@@@@@@@@@@B_      J@@@@      B@@@L   auqL_
              _u@@@@@@`  _@@@B      @@@@F     2@@@@BN@@@@R@@@@b_     B@@@E     3@@@B   3@@@@@p__
           _q@@@@@@WF`   @@@@F     i@@@B    _@@@@@F`J@@@@ `W@@@@b_   J@@@@,     $@@@E   "WB@@@@@BL
           3@@@@R"`     i@BF`     _@WF`   .@@@@@F`  J@@@@   ?W@@@@b    `5BE      ?7B@,     `MW@@@B
            `"`        ~"`        "`      I@@@P`    J@@@@     "W@@@       `         `5        ```
                                          I@P`      Z@@@@_      "B@
                                          T"      _@@@@@@@b_      3
                                                _@@@@@F%@@@@L
                                               g@@@@F`  `W@@@B
                                               I@@R`      "B@@
                                               IBF   _@b_   M@
                                               "    J@@@@    `
                                                    J@@@@
                                                    J@@@@
                                                    J@@@@
                                                    J@@@@
                                                    ^B@@P
                                                      ``
LOGO_END
export LOGO DIR_LOGO POLA ACAK MULAI_DARI ULANG LOGO_BAWAAN LAMA_MASUK LAMA_HILANG \
  JEDA_LOGO LAMA_PUTAR KECEPATAN KECEPATAN_PUTAR FPS MODE JEDA_GLITCH LAMA_GLITCH \
  KEKUATAN_GLITCH GLITCH_PINGGIR GLITCH_GANTI UKURAN PERBESAR WARNA_LOGO WARNA_PUTAR \
  WARNA_EFEK WARNA_GLITCH KHUSUS MASUK KILAT TEBAL PERSPEKTIF MIRING KARAKTER_SISI \
  WARNA_BELAKANG WARNA_SISI
 
# ---------------- mesin animasi (Python) ----------------
exec "$PY" - "$1" <<'PY_END'
import os, sys, re, glob, math, random, time, select, signal, termios, tty
 
E = os.environ
def angka(n, bawaan):
    try: return float(E[n])
    except (KeyError, ValueError): return bawaan
 
CEPAT = max(0.05, angka("KECEPATAN", 1))
FPS = max(5, angka("FPS", 30))
W_LOGO, W_PUTAR = int(angka("WARNA_LOGO", 231)), int(angka("WARNA_PUTAR", 51))
W_EFEK = [int(v) for v in E.get("WARNA_EFEK", "").split()] or [51]
W_GLITCH = [int(v) for v in E.get("WARNA_GLITCH", "").split()] or [201]
W_BELAKANG = int(angka("WARNA_BELAKANG", 25))
W_SISI = [int(v) for v in E.get("WARNA_SISI", "").split()] or [19]
ACAKAN = "01<>[]{}/\\|=+*#%$&?"      # huruf acak untuk efek dekripsi
 
# ----- baca file logo -----
def rapikan(teks):
    teks = re.sub("\x1b\\[[0-9;?]*[a-zA-Z]", "", teks.lstrip("\ufeff"))
    b = [l.expandtabs(4).rstrip() for l in teks.replace("\r", "").split("\n")]
    b = ["".join(c if c.isprintable() else " " for c in l) for l in b]
    while b and not b[0].strip(): b.pop(0)
    while b and not b[-1].strip(): b.pop()
    if not b: return []
    pad = min(len(l) - len(l.lstrip()) for l in b if l.strip())
    b = [l[pad:] for l in b]
    lebar = max(map(len, b))
    return [l.ljust(lebar) for l in b]
 
def urut(p):
    return [(0, int(s), "") if s.isdigit() else (1, 0, s.lower())
            for s in re.split(r"(\d+)", os.path.basename(p)) if s]
 
khusus = {}
for l in E.get("KHUSUS", "").split("\n"):
    k = l.split()
    if k and not k[0].startswith("#"):
        khusus[k[0]] = dict(x.split("=", 1) for x in k[1:] if "=" in x)
 
folder = os.path.expanduser(E.get("DIR_LOGO", "."))
daftar = []
for f in sorted(glob.glob(os.path.join(glob.escape(folder), E.get("POLA", "logo*.txt"))), key=urut):
    try:
        with open(f, encoding="utf-8", errors="replace") as h:
            isi = rapikan(h.read())
    except OSError:
        continue
    if isi: daftar.append((os.path.basename(f), isi))
if int(angka("LOGO_BAWAAN", 0)) or not daftar:
    daftar.insert(0, ("(bawaan)", rapikan(E["LOGO"])))
 
if sys.argv[1] == "--daftar":
    print("Folder:", folder)
    for i, (n, a) in enumerate(daftar, 1):
        print("%3d. %s  (%d x %d)" % (i, n, len(a[0]), len(a)))
    sys.exit()
 
# ----- terminal -----
try:
    kb = os.open("/dev/tty", os.O_RDONLY)
    lama = termios.tcgetattr(kb)
except Exception:
    sys.exit(0)
 
def ukuran():
    try:
        c, r = os.get_terminal_size(sys.stdout.fileno())
        if c > 0 and r > 0: return c, r
    except OSError:
        pass
    return 80, 24
 
def bobot(c):
    if c == " " or c == "\u2800": return 0.0
    if c in "@W&$\u2588\u2593": return 1.0
    if c in "BNMRE%#\u2592": return 0.85
    if c in "`.,:\x27\x22^-_~\u2591": return 0.25
    return 0.55
 
def skala(src, persen):
    sw, sh = len(src[0]), len(src)
    p = min(100, max(10, persen)) / 100
    s = min(C * p / sw, max(1, R - 1) * p / sh)
    if s >= 1 and not int(angka("PERBESAR", 0)): return src
    w, h = max(1, int(sw * s)), max(1, int(sh * s))
    out = []
    for y in range(h):
        y0, y1 = y * sh // h, max(y * sh // h + 1, (y + 1) * sh // h)
        baris = ""
        for x in range(w):
            x0, x1 = x * sw // w, max(x * sw // w + 1, (x + 1) * sw // w)
            if s >= 1:
                baris += src[y0][x0]
                continue
            v = sum(bobot(src[j][i]) for j in range(y0, y1) for i in range(x0, x1))
            v /= (y1 - y0) * (x1 - x0)
            baris += " .:-=+*#%@"[min(9, int(v * 9 + 0.6))]
        out.append(baris)
    return out
 
class Logo:
    def __init__(self, nama, src):
        o = khusus.get(nama, {})
        def ambil(k, bawaan):
            try: return float(o[k])
            except (KeyError, ValueError): return bawaan
        self.src = src
        self.persen = ambil("ukuran", angka("UKURAN", 90))
        self.jeda = ambil("jeda", angka("JEDA_LOGO", 2))
        self.putar = ambil("putar", angka("LAMA_PUTAR", 5))
        self.warna = int(ambil("warna", W_PUTAR))
        self.tebal = max(0.0, ambil("tebal", angka("TEBAL", 8)))
        self.masuk = o.get("masuk", E.get("MASUK", "acak"))
        self.atur()
 
    def atur(self):
        self.ukur = ukuran()
        self.art = skala(self.src, self.persen)
        self.W, self.H = len(self.art[0]), len(self.art)
        self.OX, self.OY = (C - self.W) // 2, (R - self.H) // 2
        self.titik = {(self.OX + x, self.OY + y): ch
                      for y, l in enumerate(self.art) for x, ch in enumerate(l) if ch != " "}
        # data 3D: posisi relatif ke tengah, plus daftar titik tepi (jadi dinding)
        mx, my = (self.W - 1) / 2, (self.H - 1) / 2
        isi = set(self.titik)
        self.muka = [(x - self.OX - mx, y - self.OY - my, ch)
                     for (x, y), ch in self.titik.items()]
        self.tepi = [(x - self.OX - mx, y - self.OY - my, ch)
                     for (x, y), ch in self.titik.items()
                     if not {(x - 1, y), (x + 1, y), (x, y - 1), (x, y + 1)} <= isi]
 
def tampil(sel):
    baris = [[" "] * C for _ in range(R)]
    for (x, y), (ch, w) in sel.items():
        if 0 <= x < C and 0 <= y < R:
            baris[y][x] = "\x1b[38;5;%dm%s" % (w, ch)
    sys.stdout.write("\x1b[H" + "\n".join("".join(b) for b in baris) + "\x1b[0m")
    sys.stdout.flush()
 
class Keluar(Exception): pass
 
def tunggu():
    global C, R
    if select.select([kb], [], [], 1 / FPS)[0]:
        raise Keluar
    if ukuran() != (C, R):
        C, R = ukuran()
        sys.stdout.write("\x1b[2J")
 
def fase(durasi):
    durasi /= CEPAT
    mulai = time.time()
    while durasi > 0:
        t = time.time() - mulai
        yield min(1.0, t / durasi), t * CEPAT
        if t >= durasi: return
 
# ----- glitch -----
def glitch(sel, L):
    kuat = int(angka("KEKUATAN_GLITCH", 4))
    padat = angka("GLITCH_PINGGIR", 60) / 100
    for _ in range(kuat):
        y0 = L.OY + random.randrange(L.H)
        d = random.choice((-1, 1)) * random.randint(2, max(3, C // 6))
        w = random.choice(W_GLITCH)
        for y in range(y0, y0 + random.randint(1, 2)):
            kena = [(p[0], sel.pop(p)) for p in list(sel) if p[1] == y]
            if not kena: continue
            for x, (ch, _) in kena:
                sel[(x + d, y)] = (ch, w)
            xs = [x + d for x, _ in kena]
            for x in (range(0, min(xs)) if d < 0 else range(max(xs) + 1, C)):
                if random.random() < padat:
                    sel[(x, y)] = (random.choice("-=_~#"), w)
 
# ----- efek MASUK (dari tiada menjadi ada) -----
def masuk_hologram(L, lama):
    cx, cy = C // 2, L.OY + L.H // 2
    # 1. satu titik cahaya melebar jadi garis laser
    for t, _ in fase(lama * 0.2):
        r = int((L.W / 2 + 3) * t * t)
        sel = {(x, cy): ("=", random.choice((51, 87, 231))) for x in range(cx - r, cx + r + 1)}
        sel[(cx, cy)] = ("@", 231)
        tampil(sel); tunggu()
    # 2. laser membelah ke atas/bawah, logo terbentuk lalu "didekripsi"
    kunci = {p: random.uniform(0.35, 1.0) for p in L.titik}
    jauh = max(cy - L.OY, L.OY + L.H - cy) + 1
    for t, _ in fase(lama * 0.8):
        r = int(jauh * min(1, t / 0.6))
        sel = {}
        for (x, y), ch in L.titik.items():
            if abs(y - cy) > r: continue
            if t >= kunci[(x, y)]:
                sel[(x, y)] = (ch, W_LOGO)
            else:
                sel[(x, y)] = (random.choice(ACAKAN), random.choice(W_EFEK))
        if t < 0.65:
            for y in (cy - r, cy + r):
                for x in range(L.OX - 3, L.OX + L.W + 3):
                    sel[(x, y)] = ("-", 87)
        tampil(sel); tunggu()
 
def masuk_matrix(L, lama):
    # tiap kolom punya tetesan; logo "tertinggal" di belakangnya
    kolom = {x for x, _ in L.titik}
    mulai = {x: random.uniform(0, 0.45) for x in range(C)}
    for t, _ in fase(lama):
        sel = {}
        for x in range(C):
            kepala = int((t - mulai[x]) / 0.5 * R)
            for i in range(8):                       # ekor hujan
                y = kepala - i
                if 0 <= y < R and (x in kolom or x % 3 == 0):
                    sel[(x, y)] = (random.choice(ACAKAN), 231 if i == 0 else (46 if i < 3 else 22))
        for (x, y), ch in L.titik.items():
            if y < int((t - mulai[x]) / 0.5 * R) - 2:
                baru = t < mulai[x] + 0.5 * (y / R) + 0.12
                sel[(x, y)] = (ch, 46 if baru else W_LOGO)
        tampil(sel); tunggu()
 
def masuk_sebar(L, lama):
    # partikel muncul bertahap dari segala arah lalu mengunci di tempatnya
    pts = [(random.uniform(0, C), random.uniform(0, R), random.uniform(0, 0.4), p, ch)
           for p, ch in L.titik.items()]
    for t, _ in fase(lama):
        sel = {}
        for sx, sy, tunda, (x, y), ch in pts:
            if t < tunda: continue
            u = min(1, (t - tunda) / 0.6)
            e = 1 - (1 - u) ** 3
            sel[(round(sx + (x - sx) * e), round(sy + (y - sy) * e))] = (
                (ch, W_LOGO) if u >= 1 else ("." if u < 0.3 else ch, random.choice(W_EFEK)))
        tampil(sel); tunggu()
 
EFEK = {"hologram": masuk_hologram, "matrix": masuk_matrix, "sebar": masuk_sebar}
 
def masuk(L, ke):
    nama = L.masuk
    if nama not in EFEK:                             # "acak": bergiliran
        nama = list(EFEK)[ke % len(EFEK)]
    EFEK[nama](L, angka("LAMA_MASUK", 2.8))
    if int(angka("KILAT", 1)):
        for w, lama in ((231, 0.08), (87, 0.1), (51, 0.1)):
            for _ in fase(lama):
                sel = {p: (ch, w) for p, ch in L.titik.items()}
                tampil(sel); tunggu()
 
def hilang(sel):
    # logo terurai jadi huruf acak lalu lenyap
    mati = {p: random.random() for p in sel}
    for t, _ in fase(angka("LAMA_HILANG", 0.7)):
        tampil({(x + int(random.uniform(-3, 3) * t), y):
                (ch if random.random() > t else random.choice(ACAKAN), w)
                for (x, y), (ch, w) in sel.items() if mati[(x, y)] > t})
        tunggu()
    tampil({}); tunggu()
 
def diam(L):
    sel = {p: (ch, W_LOGO) for p, ch in L.titik.items()}
    tampil(sel)
    for _ in fase(L.jeda):
        if ukuran() != L.ukur:
            tunggu(); L.atur()
            sel = {p: (ch, W_LOGO) for p, ch in L.titik.items()}
        tampil(sel)
        tunggu()
 
def bingkai3d(L, t):
    """Putar di sumbu tegak. Logo = muka depan + muka belakang + dinding di tepi."""
    sudut = t * angka("KECEPATAN_PUTAR", 1.8)
    co, si = math.cos(sudut), math.sin(sudut)
    setengah = L.tebal / 2
    jauh_maks = math.hypot(L.W / 2, setengah) or 1
    pers = min(0.6, max(0.0, angka("PERSPEKTIF", 0.25)))
    miring = angka("MIRING", 0.12)
    cx, cy = L.OX + (L.W - 1) / 2, L.OY + (L.H - 1) / 2
    huruf_sisi = E.get("KARAKTER_SISI", "")[:1]
    sel, dalam = {}, {}                  # dalam = jarak tiap sel (z-buffer)
 
    def gambar(titik, z, jenis):
        for x, y, ch in titik:
            d = z * co - x * si          # makin besar makin dekat ke mata
            f = 1 - pers * (jauh_maks - d) / (2 * jauh_maks)
            p = (int(cx + (x * co + z * si) * f + 0.5),
                 int(cy + (y + d * miring) * f + 0.5))
            if p in dalam and dalam[p] >= d: continue
            dalam[p] = d
            if jenis == "depan":
                sel[p] = (ch, L.warna)
            elif jenis == "belakang":
                sel[p] = (ch, W_BELAKANG)
            else:
                n = int((d / jauh_maks + 1) / 2 * len(W_SISI))
                sel[p] = (huruf_sisi or ch, W_SISI[max(0, min(len(W_SISI) - 1, n))])
 
    if setengah:
        n = max(1, int(L.tebal))
        for i in range(1, n):            # irisan tengah: cukup titik tepi
            gambar(L.tepi, -setengah + L.tebal * i / n, "sisi")
        gambar(L.muka, -setengah, "belakang")
    gambar(L.muka, setengah, "depan")
    return sel
 
def bingkai(L, t):
    sel = {}
    if E.get("MODE") == "3d":
        return bingkai3d(L, t)
    if E.get("MODE") == "geser":
        jarak = max(C, L.W) + 8
        g = int(t * 11 * angka("KECEPATAN_PUTAR", 1.8)) % jarak
        for (x, y), ch in L.titik.items():
            sel[((x + g) % jarak, y)] = (ch, L.warna)
        return sel
    k = math.cos(t * angka("KECEPATAN_PUTAR", 1.8))
    tengah = L.OX + (L.W - 1) / 2
    if abs(k) < 0.04:
        return {(int(tengah), L.OY + y): ("|", W_LOGO)
                for y, l in enumerate(L.art) if l.strip()}
    setengah = abs(k) * L.W / 2
    for dx in range(int(tengah - setengah), int(tengah + setengah) + 2):
        sx = round((dx - tengah) / k + (L.W - 1) / 2)
        if 0 <= sx < L.W:
            for y, l in enumerate(L.art):
                if l[sx] != " ":
                    sel[(dx, L.OY + y)] = (l[sx], L.warna)
    return sel
 
def putar(L):
    akhir = {p: (ch, W_LOGO) for p, ch in L.titik.items()}
    jeda, lamanya = angka("JEDA_GLITCH", 0.8), angka("LAMA_GLITCH", 0.2)
    for _, t in fase(L.putar):
        if ukuran() != L.ukur:
            tunggu(); L.atur()
        akhir = bingkai(L, t)
        sel = dict(akhir)
        if t % (jeda + lamanya + 0.001) > jeda:
            glitch(sel, L)
        tampil(sel)
        tunggu()
    for _ in fase(angka("GLITCH_GANTI", 0.4)):
        sel = dict(akhir)
        glitch(sel, L)
        tampil(sel)
        tunggu()
    return akhir
 
def stop(*_):
    raise Keluar
 
for s in (signal.SIGINT, signal.SIGTERM, signal.SIGHUP):
    signal.signal(s, stop)
 
try:
    tty.setcbreak(kb)
    sys.stdout.write("\x1b[?1049h\x1b[?25l\x1b[?7l\x1b[2J")
    C, R = ukuran()
    if int(angka("ACAK", 0)):
        random.shuffle(daftar)
    i = max(0, int(angka("MULAI_DARI", 1)) - 1) % len(daftar)
    batas = int(angka("ULANG", 0)) * len(daftar)
    hitung = 0
    while not batas or hitung < batas:
        L = Logo(*daftar[i])
        masuk(L, hitung)
        diam(L)
        hilang(putar(L))
        i = (i + 1) % len(daftar)
        hitung += 1
except Keluar:
    pass
finally:
    termios.tcsetattr(kb, termios.TCSAFLUSH, lama)
    sys.stdout.write("\x1b[0m\x1b[?7h\x1b[?25h\x1b[?1049l")
    sys.stdout.flush()
PY_END
 