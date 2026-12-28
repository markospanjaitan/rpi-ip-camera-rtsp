# Konfigurasi Jaringan

## Masalah

`wlan0` Pi mendapat `192.168.1.101`, satu subnet dengan kamera (`192.168.1.77`).

## Solusi: subnet terpisah

Di halaman web kamera (Configure > Network > TCP/IP):

| Pengaturan | Nilai |
|---|---|
| DHCP | Disable |
| IP Address | 192.168.50.77 |
| Subnet Mask | 255.255.255.0 |
| Default Gateway | 192.168.50.1 |

Jika ada opsi "IP Address adaptive", set ke Disable.

## Raspberry Pi

```bash
sudo nmcli con add type ethernet ifname eth0 con-name kamera \
  ipv4.method manual ipv4.addresses 192.168.50.1/24 \
  ipv4.never-default yes ipv6.method disabled \
  connection.autoconnect-priority 10
sudo nmcli con up kamera
ping -c 4 192.168.50.77
```

`ipv4.never-default yes` menjaga internet Pi tetap lewat Wi-Fi.

## Hasil

Ping dibalas, 0% packet loss, 0,3-0,6 ms.
