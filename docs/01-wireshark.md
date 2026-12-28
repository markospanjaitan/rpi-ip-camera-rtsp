# Mencari IP Kamera dengan Wireshark

## Kondisi awal

- Kamera tersambung langsung ke laptop lewat LAN, daya dari mini UPS 12V.
- `ipconfig` menunjukkan `169.254.252.34`: kabel tersambung, tetapi tidak ada DHCP.
- IP laptop diatur manual: `192.168.1.100/24`, gateway kosong.
- `ping 192.168.1.64` (tebakan alamat bawaan) gagal: `Destination host unreachable`.

## Langkah

1. Pasang Wireshark beserta Npcap.
2. Matikan Wi-Fi, lalu rekam antarmuka `Ethernet` (bukan VMware).
3. Isi filter `arp`, tekan Enter.
4. Cabut daya kamera (bukan kabel LAN), tunggu 5 detik, colok lagi.
5. Tunggu 1-2 menit.

## Hasil

| Pengirim | IP | Perangkat |
|---|---|---|
| VatilonElect | 192.168.1.77 | Kamera |
| LCFCElectron | 192.168.1.100 | Laptop |

Petunjuknya paket ARP `Tell 192.168.1.77`.

## Filter yang dipakai

| Filter | Fungsi |
|---|---|
| `arp` | Melihat siapa memakai IP apa |
| `eth.addr == <MAC_KAMERA>` | Hanya paket dari/ke kamera |

## Pengamatan tambahan

- Saat dinyalakan, kamera mengirim DHCP Discover (dari `0.0.0.0`).
- Karena tidak ada balasan, kamera kembali memakai `192.168.1.77`.
- Paket ke port 3702 (WS-Discovery) mengindikasikan dukungan ONVIF.
