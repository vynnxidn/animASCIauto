#!/usr/bin/env bash
# =====================================================================
#  ANIMASI LOGO  :  menyebar -> berkumpul -> logo -> putar + glitch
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
LAMA_SEBAR=1.0               # lama menyebar
LAMA_KUMPUL=1.8              # lama berkumpul jadi logo
JEDA_LOGO=2.0                # logo diam sebelum berputar
LAMA_PUTAR=5.0               # lama berputar sebelum ganti logo (0 = tanpa putar)

# ---------- KECEPATAN ----------
KECEPATAN=1.0                # kecepatan SEMUA animasi (2 = dua kali lebih cepat)
KECEPATAN_PUTAR=1.8          # kecepatan putar (makin besar makin cepat)
FPS=30                       # frame per detik (turunkan kalau HP patah-patah)
MODE="putar"                 # putar = putar horizontal, geser = jalan ke samping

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
# Satu baris per logo:  namafile  ukuran=..  jeda=..  putar=..  warna=..
KHUSUS="
# logo2.txt ukuran=60 jeda=4
# logo3.txt putar=0 warna=46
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
export LOGO DIR_LOGO POLA ACAK MULAI_DARI ULANG LOGO_BAWAAN LAMA_SEBAR LAMA_KUMPUL \
  JEDA_LOGO LAMA_PUTAR KECEPATAN KECEPATAN_PUTAR FPS MODE JEDA_GLITCH LAMA_GLITCH \
  KEKUATAN_GLITCH GLITCH_PINGGIR GLITCH_GANTI UKURAN PERBESAR WARNA_LOGO WARNA_PUTAR \
  WARNA_EFEK WARNA_GLITCH KHUSUS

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
        self.atur()

    def atur(self):
        self.ukur = ukuran()
        self.art = skala(self.src, self.persen)
        self.W, self.H = len(self.art[0]), len(self.art)
        self.OX, self.OY = (C - self.W) // 2, (R - self.H) // 2
        self.titik = {(self.OX + x, self.OY + y): ch
                      for y, l in enumerate(self.art) for x, ch in enumerate(l) if ch != " "}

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

# ----- tahap animasi -----
def transisi(asal, L):
    # menyebar dari logo sebelumnya (atau dari tengah), lalu berkumpul
    dari = list(asal) or [(C // 2, R // 2)]
    random.shuffle(dari)
    tujuan = list(L.titik.items())
    n = max(len(dari), len(tujuan))
    pts = [(dari[i % len(dari)], random.randrange(C), random.randrange(R),
            tujuan[i % len(tujuan)]) for i in range(n)]
    for t, _ in fase(angka("LAMA_SEBAR", 1)):
        e = 1 - (1 - t) ** 3
        tampil({(round(a[0] + (sx - a[0]) * e), round(a[1] + (sy - a[1]) * e)):
                (b[1], random.choice(W_EFEK)) for a, sx, sy, b in pts})
        tunggu()
    for t, _ in fase(angka("LAMA_KUMPUL", 1.8)):
        e = t * t * (3 - 2 * t)
        tampil({(round(sx + (b[0][0] - sx) * e), round(sy + (b[0][1] - sy) * e)):
                (b[1], random.choice(W_EFEK)) for a, sx, sy, b in pts})
        tunggu()

def diam(L):
    sel = {p: (ch, W_LOGO) for p, ch in L.titik.items()}
    tampil(sel)
    for _ in fase(L.jeda):
        if ukuran() != L.ukur:
            tunggu(); L.atur()
            sel = {p: (ch, W_LOGO) for p, ch in L.titik.items()}
        tampil(sel)
        tunggu()

def bingkai(L, t):
    sel = {}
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
    return list(akhir)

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
    asal, hitung = [], 0
    while not batas or hitung < batas:
        L = Logo(*daftar[i])
        transisi(asal, L)
        diam(L)
        asal = putar(L)
        i = (i + 1) % len(daftar)
        hitung += 1
except Keluar:
    pass
finally:
    termios.tcsetattr(kb, termios.TCSAFLUSH, lama)
    sys.stdout.write("\x1b[0m\x1b[?7h\x1b[?25h\x1b[?1049l")
    sys.stdout.flush()
PY_END
