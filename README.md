# Time Sync

Linux sunucularında sistem saatini otomatik olarak senkronize etmek için hazırlanmış Bash scripti.

`time-sync.sh`, Plesk kurulu Linux sunucularında Chrony (NTP) servisini yapılandırarak sunucu saatinin doğru ve güncel kalmasını sağlar.

## Özellikler

- Otomatik işletim sistemi tespiti.
- AlmaLinux, Rocky Linux, CentOS, Ubuntu ve Debian desteği.
- Chrony otomatik kurulumu.
- Türkiye saat dilimi (`Europe/Istanbul`) ayarlaması.
- Türkiye NTP sunucularının otomatik yapılandırılması.
- NTP servisinin otomatik başlatılması.
- Sistem açılışında otomatik senkronizasyon.
- Mevcut Chrony yapılandırmasının yedeklenmesi.
- Senkronizasyon durumunun kontrol edilmesi.

## Desteklenen İşletim Sistemleri

- AlmaLinux 8 / 9 / 10
- Rocky Linux 8 / 9 / 10
- CentOS 7 / 8 / Stream
- Ubuntu 20.04+
- Debian 11+

## Kurulum

Projeyi sunucuya indirin veya `time-sync.sh` dosyasını sunucuya yükleyin.

```bash
chmod +x time-sync.sh
```

## Kullanım

Scripti root yetkisiyle çalıştırın:

```bash
bash time-sync.sh
```

## Yapılandırma

Varsayılan ayarlar:

| Ayar | Değer |
|---|---|
| Saat dilimi | Europe/Istanbul |
| Zaman servisi | Chrony |
| NTP | pool.ntp.org |
| Senkronizasyon | Otomatik |
| Servis başlangıcı | Aktif |

## Kontrol Komutları

Saat ve NTP durumunu kontrol etmek için:

```bash
timedatectl status
```

NTP kaynaklarını görüntülemek için:

```bash
chronyc sources -v
```

Senkronizasyon detayları:

```bash
chronyc tracking
```

## Gereksinimler

- Root erişimi.
- İnternet bağlantısı.
- NTP sunucularına UDP 123 çıkış erişimi.
- systemd desteği.

## Lisans

MIT License.

## Katkıda Bulunma

Hata bildirimleri, geliştirme önerileri ve katkılar memnuniyetle karşılanır.
