# Prayer Reminder Skill

Sistem pengingat waktu shalat otomatis untuk Kota Bandung.

## Mekanisme

1. **Daily Refresh** - Cron job jam 17:00 UTC (00:00 WIB) menjalankan `refresh-prayer-times.sh`
2. **Prayer Crons** - 8 cron jobs untuk setiap waktu shalat (imsak, subuh, terbit, dhuha, dzuhur, ashar, maghrib, isya)
3. **Notifications** - Setiap waktu tiba, kirim chat ke Telegram

## API

```
GET https://api.myquran.com/v3/sholat/jadwal/fc221309746013ac554571fbd180e1c8/today
```

## Cron Job Naming

- `prayer-daily-refresh` - Refresh harian
- `prayer-imsak`, `prayer-subuh`, `prayer-terbit`, `prayer-dhuha`, `prayer-dzuhur`, `prayer-ashar`, `prayer-maghrib`, `prayer-isya` - Waktu shalat

## Files

- `refresh-prayer-times.sh` - Script untuk fetch API dan update cron jobs
- `SKILL.md` - Dokumentasi ini
