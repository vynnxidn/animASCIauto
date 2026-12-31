#!/usr/bin/env bash
# Animasi logo: menyebar -> berkumpul -> logo asli -> berputar + glitch
#   bash logo.sh            jalankan (tekan tombol apa saja untuk keluar)
#   bash logo.sh --pasang   pasang ke ~/.bashrc
#   bash logo.sh --hapus    lepas dari ~/.bashrc
#   bash logo.sh --ukur     lihat ukuran terminal

MODE="${MODE:-putar}"     # putar = putar 3D horizontal, geser = jalan ke samping
TUJUAN="$HOME/.logo_anim.sh"
RC="$HOME/.bashrc"

hapus_blok() {
  [ -f "$RC" ] && sed -i.bak '/^# >>> logo-anim >>>$/,/^# <<< logo-anim <<<$/d' "$RC"
}

case "$1" in
  --pasang)
    [ "$0" -ef "$TUJUAN" ] || cp "$0" "$TUJUAN" || exit 1
    hapus_blok
    cat >> "$RC" <<'EOF'
# >>> logo-anim >>>
[[ $- == *i* && -t 0 && -t 1 ]] && bash "$HOME/.logo_anim.sh"
# <<< logo-anim <<<
EOF
    echo "Terpasang di $RC. Buka terminal baru untuk melihatnya."
    exit 0 ;;
  --hapus)
    hapus_blok; rm -f "$TUJUAN"
    echo "Sudah dilepas."; exit 0 ;;
  --ukur)
    echo "Lebar: $(tput cols) kolom, tinggi: $(tput lines) baris"; exit 0 ;;
esac

PY=$(command -v python3 || command -v python)
if [ -z "$PY" ]; then
  echo "logo: butuh python3 (Termux: pkg install python | Ubuntu: sudo apt install python3)"
  exit 1
fi

IFS= read -r -d '' LOGO <<'LOGO_END'



                                         _,
                                             `
                                  _      _
                               ,^`   _       ___aaqqqqqqqqqpLa___
                              E_   gE_auLuq@@E$@@@@@@@@B@@@@@@@@@@BpL__     _
                            2F`   ~FZ@@@@@@@WF"```          ```f5WW@@@@BL_   ^L_
                          _P`   _qq@@@@BFF`                        ``FW@@@@pqFf`
                        _gE   _g@@@@RF`J                                /%@@@@q_
                       2@@F _g@@@BF` _ @-                             _ L  TR@@@BL
                       E@ELg@@@PF    iWF                              `BB    `M@@@BL `
                    _qu@@E%5@B`      @@E                              g@@       M@@@B_L
                  _@@@@@@@qBF        @@@L                            _@@@        `W@@@@L
                _g@@@@@@@@P`        \IB@@_L                  .     _ @@WE,         M@@@@L   ,
               _@@WB@@@@@F          _WLE@BZL          \      `    _Eg@B B_          J@@@E   ] -
               @F` I@@@@F           JBE B@@@B_        %B_       _g@@@B`i@F           `@@@&  i  \
              ZF  g@B@@F          ` _`EF 7B@@@L_  2L L@@E _E_  _@@@@7`J@F_,.          J@@@E_@@LJ
              EJ g@@N@B             `BHE  JPB@@B_FZ@@@@@@W@E`_g@@@FF  JR@F.            T@@@LEZE5_
              \  MEF@@F             ~uB"    `%@@@@@@@@@@@@@@B@@@BT   .fgE-              @@@@g@@F`
               ._Eg@@B                @EJ    J@@@@@@@@@@@@@@@@@@L    Ii@`.              I@@E@@F_z
                M@@@@E         /    . B@E   h T@@@@@@@@@@@@@@@@E z  ,Q@W `.   `         J@F@E@,$@LJ
               /M@@@@L        ~ ..   _@@Z `,^&Z@@@@@@@@@@@@@@@@EgP   `E@_ _,.. E      . J@M@@@L@@LE
                i@@@@E   .   J{E..zLBqZ@LJBZg@@@@@@@@@@@@@@@@@@@@q_gE2@Egp_q_.qE/      .Z@L3ZE@@@F
                I@@@@@L       W@L W@@W@EB@@@@@@@@@@@@@@@@@@@@@@@@@@@BEEWW@@Bk_E@F.   . _@@@@@@@R`
        l       I@@@@E%L      J@@bZZZ^@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@E?l_jg@@F   .  _B5B@@@@E   T
         L  .  _J@@@@U _^      3@@@@@B@@@@@EB@@@@@@@@@@@@@@@@@@@@@Q@@@@@W@@@@@P      Y``]@@@@@@^ `
         `b_ ``__@@@@@L`_  .    `5RB@@@@@@@%@B@WE@@@@@@@@@@@@BW@@EEB@@@@@@WBE`    .    _@@@@@@`_
           %Bqq@@@@@@@@LZL_     _ `` 5W@BE@_ML%%@@@@@@@@@@@@@@BB5F`$@@BEE` ` _     __K_@@@@@@@#`
            `%B@@@@@@@@@@@@B_ .` ^nupZ^FBJ@@  L}ZM@@@@@@@@@@F"X_  g@E@`FlgLar`   _g@@@@@@@@@@B
               `MB@@@@BF```fWL.    -_Zq&_ZB@B_`F _3R@@@@@@BF_ FF_gEEE`gqF__    . @F````%@@@@BE
              _   $@@@     _ `      ````ZMB@@@Rq2ZE%@@@@@@BME_q@@@@@F5F```        _     I@F_qJB@
               gL_@@@@C  2BWRBL           "Z5@BEZMBZB@@@@@5@EEZW@EZ/           _gWWRp  /@FaBW_@F
                M@@@@@@2LZ_@_I@L      ~@@pZ F7%@EDEM@@@@@BRZR2@BF5F_gg@L      ~@E_1_Z_q@@M@Ll@F
                  ^R@@@@@@@@@@P7       5E` BE1 @@@@@B@@@@@W@@@@F\2@F ZF`      JFW@@@@@@@@&`l
                    J@@@@@@@@W- .        `  Z _EW@@@@@@@@@@@@BML__  `           RB@@@@@@@P`?
                     T@@@@@qpL_            `^fFP @@@@@WB@@@@@L5FF^`            _agq@@@@P`__.
                      ?W@@@@@BF5L_               3@@BF  `W@@F                vFF%EI@@@F  `$@
                       _F"@@@L___`x               %3F    JPT               ,`___~`IBF`   _B`
                       /M_(%@@@@B                                            E@F  @L.    `
                           "B@DR@_                                           E" _4MB
                             "WpZBL                                          `    7`
                               `%E@L   z~                                  _
                                  `%EqFE                                   `
                               "     `'EL                                   .
                                        EEL_`.
                                         `JEZ5b_
                                       ^E_ "TL^EL
                                         "FzcEZZ `
                                            EZ
                                             F
                                              '









LOGO_END
export LOGO MODE

exec "$PY" -c '
import os, sys, math, random, time, select, signal, termios, tty

try:
    kb = os.open("/dev/tty", os.O_RDONLY)
    lama = termios.tcgetattr(kb)
except Exception:
    sys.exit(0)

src = os.environ["LOGO"].rstrip("\n").split("\n")
pad = min(len(l) - len(l.lstrip()) for l in src if l.strip())
src = [l[pad:].rstrip() for l in src]
SW, SH = max(map(len, src)), len(src)
src = [l.ljust(SW) for l in src]

def bobot(c):
    if c == " ": return 0.0
    if c in "@W&$": return 1.0
    if c in "BNMRE%": return 0.85
    if c in "`.,\x27\x22^-_~": return 0.25
    return 0.55

def skala(cols, rows):
    s = min(1.0, (cols - 2) / SW, (rows - 1) / SH)
    if s >= 1.0:
        return src
    w, h = max(1, int(SW * s)), max(1, int(SH * s))
    ramp = " .:-=+*#%@"
    out = []
    for y in range(h):
        y0, y1 = y * SH // h, max(y * SH // h + 1, (y + 1) * SH // h)
        baris = ""
        for x in range(w):
            x0, x1 = x * SW // w, max(x * SW // w + 1, (x + 1) * SW // w)
            v = sum(bobot(src[j][i]) for j in range(y0, y1) for i in range(x0, x1))
            v /= (y1 - y0) * (x1 - x0)
            baris += ramp[min(9, int(v * 9 + 0.6))]
        out.append(baris)
    return out

def ukuran():
    try:
        c, r = os.get_terminal_size(sys.stdout.fileno())
        if c > 0 and r > 0: return c, r
    except OSError:
        pass
    return 80, 24

def siapkan():
    global C, R, art, W, H, OX, OY, P
    C, R = ukuran()
    art = skala(C, R)
    W, H = len(art[0]), len(art)
    OX, OY = max(0, (C - W) // 2), max(0, (R - H) // 2)
    P = [(OX + x, OY + y, ch, random.uniform(0, C - 1), random.uniform(0, R - 1))
         for y, l in enumerate(art) for x, ch in enumerate(l) if ch != " "]

def tampil(sel):
    baris = [[" "] * C for _ in range(R)]
    for (x, y), (ch, warna) in sel.items():
        if 0 <= x < C and 0 <= y < R:
            baris[y][x] = "\x1b[38;5;%dm%s" % (warna, ch)
    sys.stdout.write("\x1b[H" + "\n".join("".join(b) for b in baris) + "\x1b[0m")
    sys.stdout.flush()

class Keluar(Exception): pass

def tunggu(dt):
    if select.select([kb], [], [], dt)[0]:
        raise Keluar
    if ukuran() != (C, R):
        siapkan()
        sys.stdout.write("\x1b[2J")

def halus(t):
    return t * t * (3 - 2 * t)

def fase(durasi):
    mulai = time.time()
    while True:
        t = (time.time() - mulai) / durasi
        yield min(1.0, t)
        if t >= 1: return

def intro():
    # 1. menyebar dari tengah
    for t in fase(1.0):
        e = 1 - (1 - t) ** 3
        cx, cy = C / 2, R / 2
        tampil({(int(cx + (sx - cx) * e), int(cy + (sy - cy) * e)):
                (ch, random.choice((51, 45, 201, 231))) for _, _, ch, sx, sy in P})
        tunggu(0.03)
    # 2. berkumpul jadi logo
    for t in fase(1.8):
        e = halus(t)
        tampil({(round(sx + (x - sx) * e), round(sy + (y - sy) * e)):
                (ch, 51 if t > 0.85 else random.choice((39, 45, 51, 99)))
                for x, y, ch, sx, sy in P})
        tunggu(0.03)
    # 3. logo asli diam sebentar
    tampil({(x, y): (ch, 231) for x, y, ch, _, _ in P})
    tunggu(1.0)

def putaran():
    mode = os.environ.get("MODE", "putar")
    mulai = time.time()
    sisa = 0
    while True:
        t = time.time() - mulai
        sel = {}
        if mode == "geser":
            jarak = max(C, W) + 8
            geser = int(t * 20) % jarak
            for x, y, ch, _, _ in P:
                sel[((x + geser) % jarak, y)] = (ch, 51)
        else:
            k = math.cos(t * 1.8)
            warna = 51 if k >= 0 else 39
            tengah = OX + (W - 1) / 2
            if abs(k) < 0.04:
                for y, l in enumerate(art):
                    if l.strip():
                        sel[(int(tengah), OY + y)] = ("|", 231)
            else:
                setengah = abs(k) * W / 2
                for dx in range(int(tengah - setengah), int(tengah + setengah) + 2):
                    sx = round((dx - tengah) / k + (W - 1) / 2)
                    if 0 <= sx < W:
                        for y, l in enumerate(art):
                            if l[sx] != " ":
                                sel[(dx, OY + y)] = (l[sx], warna)
        if sisa == 0 and random.random() < 0.07:
            sisa = random.randint(2, 6)
        if sisa:
            sisa -= 1
            for _ in range(random.randint(2, 5)):
                y0 = OY + random.randrange(H)
                tebal = random.randint(1, 2)
                d = random.choice((-1, 1)) * random.randint(3, max(4, C // 6))
                wg = random.choice((201, 196, 51, 231))
                for y in range(y0, y0 + tebal):
                    kena = [(p, sel.pop(p)) for p in list(sel) if p[1] == y]
                    for (x, _), (ch, _w) in kena:
                        sel[(x + d, y)] = (ch, wg)
                    # garis glitch sampai ke pinggir layar
                    if kena:
                        xs = [p[0] + d for p, _v in kena]
                        jalur = range(0, min(xs)) if d < 0 else range(max(xs) + 1, C)
                        for x in jalur:
                            if random.random() < 0.6:
                                sel[(x, y)] = (random.choice("-=_~#"), wg)
        tampil(sel)
        tunggu(0.04)

def stop(*_):
    raise Keluar

for s in (signal.SIGINT, signal.SIGTERM, signal.SIGHUP):
    signal.signal(s, stop)

try:
    tty.setcbreak(kb)
    sys.stdout.write("\x1b[?1049h\x1b[?25l\x1b[?7l\x1b[2J")
    siapkan()
    intro()
    putaran()
except Keluar:
    pass
finally:
    termios.tcsetattr(kb, termios.TCSAFLUSH, lama)
    sys.stdout.write("\x1b[0m\x1b[?7h\x1b[?25h\x1b[?1049l")
    sys.stdout.flush()
'
