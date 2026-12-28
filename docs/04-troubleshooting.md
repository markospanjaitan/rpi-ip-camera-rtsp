# Troubleshooting

| Gejala | Penyebab | Tindakan |
|---|---|---|
| IP `169.254.x.x` | Tidak ada DHCP | Atur IP manual |
| `Destination host unreachable` | Tidak ada perangkat di IP itu, atau kamera belum siap | Cek daya, kabel, lalu Wireshark |
| `Media disconnected` | Kabel atau daya terputus | Pasang ulang, cek lampu port LAN |
| `ERR_ADDRESS_UNREACHABLE` | Sambungan atau subnet tidak cocok | Cek `ipconfig` |
| Login ditolak | Sandi salah | Jangan menebak; hubungi penjual |
| RTSP gagal dan sandi berisi `@ # : /` | Karakter merusak URL | Encode sandi (percent-encoding) |
| Gambar 640x480 | Kemungkinan sub stream atau pengaturan resolusi | Cek Stream Manager dan RTSP Setting |
