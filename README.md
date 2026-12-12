# Zombi Modu (FiveM / Qbox)

Adminlerin tek komutla süper zıplama ve hızlı koşma açabildiği küçük bir FiveM scripti. txAdmin menüsüne gerek yoktur.

## Gereksinim

- [qbx_core](https://github.com/Qbox-project/qbx_core) (Qbox)

## Komutlar

| Komut | Ne yapar |
|---|---|
| `/zombi` | Süper zıplama ve hızlı koşmayı birlikte açar/kapatır |
| `/superjump` | Sadece süper zıplama |
| `/fastrun` | Sadece hızlı koşma |

## Kurulum

1. [Releases](../../releases) sayfasından `zombi.zip` dosyasını indirin.
2. Zip'i `resources/[standalone]/` içine çıkartın. Klasörün adı `zombi` olmalı.
3. `server.cfg` dosyasında `ensure qbx_core` satırından sonra şunu ekleyin:

```cfg
ensure zombi
```

`ensure [standalone]` satırınız varsa bu adım gerekmez.

## Yetki

Komutları yalnızca `admin` veya `god` ACE iznine sahip olanlar kullanabilir. `permissions.cfg` (veya `server.cfg`) örneği:

```cfg
add_ace group.admin admin allow
add_principal identifier.fivem:SENIN_ID group.admin
```

## Ayar

Koşma hızı `client.lua` içindeki `RUN_SPEED` değeridir: `1.0` normal, `1.49` en yüksek.

## Not

Süper zıplama düşüş hasarını engellemez.
