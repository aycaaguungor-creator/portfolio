# Ayça Güngör — Kişisel Portfolyo

GitHub Pages üzerinde yayınlanabilen statik portfolyo sitesi.

## Dosyalar
- `index.html` — sayfa yapısı ve içerikler
- `style.css` — görsel tasarım ve responsive düzen
- `app.js` — marka arşivi, kişisel işler galerisi ve görsel büyütme
- `data.json` — marka ve çalışma kayıtları
- Görseller — repository ana dizininde ve `assets/` klasöründe

## GitHub'a yükleme
1. Repository'nin ana dizinine `index.html`, `style.css`, `app.js`, `data.json` ve görsel dosyalarını yükle.
2. `Settings → Pages → Deploy from a branch` bölümünde `main` ve `/(root)` seç.
3. Yayınlandıktan sonra sayfayı yenile. GitHub Pages önbelleği nedeniyle değişiklikler birkaç dakika içinde görünebilir.

## Yeni kişisel çalışma ekleme
1. Görsel dosyasını repository ana dizinine yükle.
2. `data.json` dosyasındaki `works` dizisine yeni kayıt ekle. Örnek:

```json
{
  "id": "w10",
  "project_id": "p1",
  "title": "Çalışma başlığı",
  "category": "Poster",
  "description": "",
  "sort": 7,
  "url": "./yeni-calisma.png"
}
```

3. `data.json` değişikliğini kaydet. Görsel galeriye eklenecektir.

## Yeni marka çalışması ekleme
`data.json` içindeki `works` dizisine `project_id` yerine ilgili markanın `brand_id` değerini yaz. Marka kimlikleri `brands` dizisinde bulunur.

Görsellerin dosya adları ile `url` alanındaki adların birebir aynı olmasına dikkat et. GitHub büyük/küçük harfe duyarlıdır.
