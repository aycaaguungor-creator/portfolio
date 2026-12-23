# Ayça Güngör — Benim Görsel Dünyam

Türkçe, responsive kişisel tasarım portfolyosu. GitHub Pages üzerinde statik olarak yayınlanabilir.

## GitHub Pages'e yükleme
1. GitHub'da yeni bir repository oluştur (ör. `ayca-portfolio`).
2. Bu klasörün **içindeki tüm dosya ve `assets` klasörünü** repository'nin ana dizinine yükle. `index.html`, `style.css`, `app.js`, `data.json` aynı seviyede olmalı.
3. Repository → **Settings → Pages** bölümüne gir.
4. **Deploy from a branch** seç; Branch `main`, Folder `/ (root)` olsun ve Save'e bas.
5. Birkaç dakika sonra `https://KULLANICIADIN.github.io/ayca-portfolio/` adresinde yayınlanır.

## Görseller ve netlik
- Görseller `assets/` klasöründe, orijinal dosyaların yüksek çözünürlüklü kopyalarıdır.
- Görsellere tıklayınca büyük görüntü açılır. Fotoğraflar `object-fit: cover` ile kadraja alınır; lightbox'ta tam görsel oranı korunur.
- Kendi görsellerini eklerken dosyayı `assets/` içine koyup `data.json` içindeki ilgili `url` alanını `./assets/dosya-adi.jpg` olarak güncelle.

## Marka arşivini güncelleme
Marka adları `data.json` içindeki `brands` dizisinde bulunur. Yeni marka eklemek için benzersiz `id`, `name`, `description` ve `sort` alanlarıyla yeni bir nesne ekle. Markaya ait işlerde `brand_id` alanını o markanın `id` değeriyle eşleştir.

## Önemli: Yönetim paneli
Bu sürüm, herkese açık portfolyo arayüzüdür. Güvenli, giriş korumalı ve siteden dosya yükleyebilen yönetim paneli henüz etkinleştirilmemiştir. GitHub Pages statik barındırma sunduğu için güvenli panelin Supabase Auth + Storage + Row Level Security ile ayrıca bağlanması gerekir. Supabase anahtarlarını veya GitHub erişim token'larını HTML/JavaScript içine koyma.
