# NEKTAR

Godot ile geliştirilmiş, 3 bölümlük bir 2D platform oyunu.

- **Oyna (itch.io):** [https://suleha.itch.io/nektar]
- **Game Jam:** https://itch.io/jam/pfg-platform-games
- **Geliştirenler:** [Suleha Meryem Munçuğ]

## Proje Hakkında

[**Nektar**'da, uzaylı istilasının ardından zehirli atıklarla ve hurdalarla kaplanan ıssız bir dünyada küçük bir tırtıl olan **Pupa**'yı yönetirsiniz. Pupa kelebek olup buradan kurtulmak istiyor; bunun için gereken enerji de geriye kalan temiz çiçeklerin nektarında. Orman ve harabe şehirler arasında asitlerden, tuzaklardan ve düşmanlardan kaçarak bu çiçekleri toplamanız gerekiyor.]

## Oynanış

**Amaç:** Bölümlerdeki çiçekleri toplamak, tuzaklardan ve düşmanlardan kaçınarak bölüm sonundaki kapıya ulaşmak.

**Oyun döngüsü:** İlerle → çiçek topla → tehlikeleri aş → kapıya ulaş → yeni bölümün kilidini aç.

**Temel mekanikler**
- Koşma ve zıplama
- Saldırı ve düşmanın üstüne basma
- Hareketli platformlar
- Tuzaklar ve aşağı yukarı hareket eden asit
- Çiçek toplama

## Kontroller

| Eylem | Tuş |
|---|---|
| Hareket | [Yön tuşları] |
| Zıplama | [Boşluk tuşu] |
| Saldırı | J / X |
| Duraklatma | Esc veya sağ üstteki buton |
| Menü seçimi | Fare |

## Özellikler

- Giriş ve bitiş videoları
- Ana menü ve bölüm seçme ekranı
- Bölüm geçtikçe açılan ve kaydedilen bölüm kilidi
- Toplanan çiçekleri gösteren ilerleme barı
- Duraklatma menüsü

## Ekran Görüntüleri

| Ana menü | Oynanış | Bölüm seçimi |
|---|---|---|
| ![Ana menü](screenshots/menu.png) | ![Oynanış](screenshots/oynanis.png) | ![Bölüm seçimi](screenshots/bolumler.png) |

## Kurulum ve Çalıştırma

1. Godot 4.7 sürümünü açın.
2. **Import** ile `project.godot` dosyasını seçin.
3. **F5** tuşuyla oyunu çalıştırın.

## Teknolojiler

- Godot 4.7.2
- GDScript
- Adobe Illustrator
- Adobe Premiere Pro
- StylusX

## Kaynaklar ve Krediler

| Kaynak | Sahibi | Lisans |
|---|---|---|
| [2D Platformer Starter Kit](https://github.com/AdilDevStuff/2D-Platformer-Starter-Kit) (temel kod) | Games2Play Studios | MIT |
| Karakter, tile set ve ortam tasarımı | [Suleha Meryem Munçuğ] | Özgün çalışma |
| Yapay zekâ ile üretilen arkaplan görselleri (özgün çizimler üzerinden) | [Suleha Meryem Munçuğ], [Google Gemini] | Google Gemini kullanım şartları |
| Videolar (görselleri özgün çizimler üzerinden yapay zeka ile generate edildi. Premiere Pro'da kurgulandı) | [Suleha Meryem Munçuğ], [Google Gemini] | Google Gemini kullanım şartları |
| Ses efektleri | [Envato](https://envato.com) | Envato lisansı |
