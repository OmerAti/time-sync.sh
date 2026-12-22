# Time Sync

Linux sunucularında sistem saatini otomatik olarak senkronize etmek için hazırlanmış Bash scripti.

Linux sunucuları dahil olmak üzere birçok Linux dağıtımında Chrony (NTP) servisini yapılandırır.

## Özellikler

- Otomatik işletim sistemi tespiti.
- AlmaLinux, Rocky Linux, CentOS, Ubuntu ve Debian desteği.
- Chrony otomatik kurulumu.
- Türkiye saat dilimi (`Europe/Istanbul`).
- Türkiye NTP sunucularının otomatik yapılandırılması.
- NTP servisinin otomatik başlatılması.
- Sistem açılışında otomatik senkronizasyon.
- Mevcut Chrony yapılandırmasının yedeklenmesi.
- Senkronizasyon durumunun kontrol edilmesi.

## Desteklenen İşletim Sistemleri

- AlmaLinux
- Rocky Linux
- CentOS
- Ubuntu
- Debian

## Kurulum ve Kullanım

Scripti doğrudan GitHub üzerinden indirin ve çalıştırın:

```bash
wget -O time-sync.sh https://raw.githubusercontent.com/OmerAti/time-sync.sh/main/time-sync.sh
chmod +x time-sync.sh
sudo bash time-sync.sh
```

Root kullanıcısıysanız:

```bash
wget -O time-sync.sh https://raw.githubusercontent.com/OmerAti/time-sync.sh/main/time-sync.sh && chmod +x time-sync.sh && bash time-sync.sh
```

## Kontrol Komutları

Sistem saatini kontrol edin:

```bash
timedatectl status
```

NTP kaynaklarını görüntüleyin:

```bash
chronyc sources -v
```

Senkronizasyon durumunu görüntüleyin:

```bash
chronyc tracking
```

## Varsayılan Yapılandırma

| Ayar | Değer |
|---|---|
| Saat dilimi | Europe/Istanbul |
| Zaman servisi | Chrony |
| NTP sunucuları | 0-3.tr.pool.ntp.org |
| Senkronizasyon | Otomatik |
| Servis başlangıcı | Aktif |

## Gereksinimler

- Root yetkisi.
- İnternet bağlantısı.
- UDP 123 çıkış erişimi.
- systemd desteği.

## Kaynak Kod

[GitHub Repository](https://github.com/OmerAti/time-sync.sh)

[time-sync.sh dosyasını görüntüle](https://github.com/OmerAti/time-sync.sh/blob/main/time-sync.sh)

## Lisans

MIT License.
