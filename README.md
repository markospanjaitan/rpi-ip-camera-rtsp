# Integrasi Kamera IP HiView ke Raspberry Pi (RTSP)

Mengganti webcam USB dengan kamera IP HiView HV-IPC-B-1049G2-LU-C.

## Arsitektur

```
Kamera HiView ──LAN──> Raspberry Pi ──Wi-Fi──> Server ──> Dashboard
192.168.50.77          eth0 192.168.50.1
```

## Isi repo

| Berkas | Isi |
|---|---|
| `docs/01-wireshark.md` | Mencari IP kamera |
| `docs/02-jaringan.md` | Memisahkan subnet kamera |
| `docs/03-rtsp.md` | Menguji dan mengambil gambar |
| `docs/04-troubleshooting.md` | Masalah yang dialami |
| `scripts/setup_jaringan_pi.sh` | Mengatur `eth0` di Pi |
| `scripts/ambil_foto.sh` | Mengambil satu frame |
| `images/` | Tangkapan layar |

## Pemakaian cepat

```bash
sudo apt install ffmpeg
bash scripts/setup_jaringan_pi.sh
cp .env.example .env    # isi sandi kamera
bash scripts/ambil_foto.sh
```

## Status

- [x] IP kamera ditemukan
- [x] Kamera dipindah ke 192.168.50.77 dan tersambung ke Pi
- [x] RTSP diuji di VLC dan ffmpeg
- [ ] Alamat/pengaturan main stream 2560x1440 didokumentasikan
- [ ] Tampilan di dashboard dikonfirmasi
