# RTSP

## Format alamat

```
rtsp://admin:<SANDI>@<IP>:554/Streaming/Channels/101
```

| Bagian | Arti |
|---|---|
| `admin` | Nama pengguna |
| `554` | Port RTSP |
| `101` | Channel 1, umumnya main stream |

## Uji dengan VLC

1. Tekan `Ctrl+N`.
2. Masukkan `rtsp://admin:<SANDI>@192.168.1.77:554/Streaming/Channels/101`
   (saat pengujian, IP kamera belum diubah).
3. Klik Play.

Hasil: gambar tampil.

## Ambil satu frame di Pi

```bash
read -s -p "Sandi kamera: " SANDI; echo
ffmpeg -hide_banner -loglevel error -rtsp_transport tcp \
  -i "rtsp://admin:$SANDI@192.168.50.77:554/Streaming/Channels/101" \
  -frames:v 1 -q:v 2 -y ~/tes_kamera.jpg
file ~/tes_kamera.jpg
```

| Opsi | Fungsi |
|---|---|
| `-rtsp_transport tcp` | Kirim lewat TCP agar paket tidak hilang |
| `-frames:v 1` | Ambil satu gambar saja |
| `-q:v 2` | Kualitas JPEG tinggi |

Hasil tes pertama: JPEG 640x480, lebih kecil dari 2560x1440 yang diharapkan.

## Salin hasil ke laptop

```bash
scp <user>@<IP_PI>:tes_kamera.jpg .
```

## Perubahan di kamera.py

`kamera.py` diubah dari webcam ke RTSP. Versi lama disimpan sebagai `kamera.py.webcam`.
