# Ayça Güngör — Kişisel Portföy

Bu klasör GitHub Pages üzerinde yayınlanabilecek statik portföy sitesidir. Tasarım ve kişisel işler hazırdır. Marka klasörleri şimdilik boş bırakılmıştır; iş yerindeki tasarımlarını daha sonra yönetici panelinden yükleyebilirsin.

## Dosyalar
- `index.html` — sayfa iskeleti
- `style.css` — tüm tasarım ve mobil düzen
- `app.js` — galeri, marka klasörleri, ışık kutusu ve yönetici paneli
- `data.json` — başlangıç içerikleri
- `assets/` — fotoğrafın ve kişisel tasarımların
- `config.js` — Supabase bağlantı ayarları
- `supabase-setup.sql` — veritabanı ve güvenlik politikaları

## 1. GitHub Pages'e yükleme
1. GitHub'daki `portfolio` repository'ni aç.
2. Eski `index.html`, `data.json` ve diğer dosyaları sil veya yeni dosyalarla değiştir.
3. Bu klasörün **içindeki dosyaları ve `assets` klasörünü** repository'nin ana dizinine yükle. `ayca-portfolio` klasörünün kendisini bir katman daha içeri koyma.
4. Settings → Pages → Deploy from a branch → `main` → `/(root)` seçili olsun.
5. Site adresin `https://aycaagungor-creator.github.io/portfolio/` biçiminde olmalı.

## 2. Kalıcı yönetici paneli (Supabase)
Yükleme panelinin internette kalıcı çalışması için bu adım gerekli. GitHub Pages tek başına dosya yükleyip saklayamaz; Supabase bunu sağlar.

1. Supabase'de yeni bir proje oluştur.
2. Authentication → Users → Add user ile kendi e-posta ve şifreni kullanarak tek bir hesap oluştur. Public sign-up açma.
3. SQL Editor'a `supabase-setup.sql` içeriğini yapıştır. `YOUR_USER_UUID` ifadesini Authentication → Users sayfasındaki kendi hesabının UUID'si ile değiştir. SQL'i çalıştır.
4. Storage → New bucket → `portfolio` adında bucket oluştur ve **Public bucket** seçeneğini aç. (SQL içindeki Storage politikalarını çalıştırmadan önce bucket'ı oluştur.)
5. Project Settings → API bölümünden Project URL ve anon/public key değerlerini al.
6. `config.js` dosyasındaki boş alanlara bunları yerleştir:
   ```js
   window.SUPABASE_URL = "https://PROJE-KODUN.supabase.co";
   window.SUPABASE_ANON_KEY = "eyJ...";
   ```
   Yalnızca anon/public key kullan. `service_role` veya secret key'i asla siteye koyma.
7. Güncellenmiş `config.js` dosyasını GitHub'a yükle.

## 3. Kullanım
- Sitenin altındaki **Yönetici Girişi** bağlantısından giriş yap.
- Marka ekleyebilir, markayı seçip bir veya birden fazla görsel yükleyebilirsin.
- Kişisel işlerim seçeneği kişisel galeriye ekler.
- Yüklenen görseller Supabase Storage'da; başlık ve kategori bilgileri veritabanında tutulur.
- Silme işlemi veritabanındaki çalışma kaydını siler. Storage'daki dosya otomatik silinmez; depolama alanını yönetirken Supabase Storage bölümünden ayrıca silebilirsin.

## Güvenlik ve önemli notlar
- Admin URL'sini gizlemek güvenlik değildir. Yetki kontrolü Supabase Auth + `admin_users` tablosu + RLS politikalarıyla yapılır.
- `config.js` içindeki anon key'in tarayıcıda görünmesi normaldir; güvenlik RLS ile sağlanır.
- İlk açılışta sayfa `data.json` içindeki örnek kişisel işleri gösterir. Supabase tabloları dolduğunda canlı veriyi kullanır.
- Instagram / LinkedIn bağlantılarını ve `ayca@example.com` e-posta adresini `index.html` içinden kendi gerçek bağlantılarınla değiştir.
- Site Google Fonts ve Supabase CDN kullanır; bu servisler için internet bağlantısı gerekir.
- İlk yayın öncesi kendi tarayıcında masaüstü ve telefonda kontrol et. Supabase kurulumu yapılmadan admin panelinden kalıcı yükleme mümkün değildir.
