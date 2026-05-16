# tarsau - Sıkıştırmasız Arşivleme Programı

Bu proje, Sistem Programlama dersi için C diliyle yazılmış, Linux/Unix komut satırından çalışan sıkıştırmasız arşivleme programıdır.

## Derleme

```bash
make
```

## Arşiv oluşturma

```bash
./tarsau -b dosya1.txt dosya2.txt dosya3.dat -o s1.sau
```

`-o` verilmezse varsayılan arşiv adı `a.sau` olur.

## Arşiv açma

```bash
./tarsau -a s1.sau d1
```

Dizin verilmezse dosyalar geçerli dizinde açılır:

```bash
./tarsau -a s1.sau
```

## Kurallar

- Giriş dosyaları ASCII metin dosyası olmalıdır.
- En fazla 32 giriş dosyası alınır.
- Toplam giriş dosyası boyutu 200 MB'ı geçemez.
- Dosya izinleri arşivlenir ve açma sırasında geri verilir.
- `.sau` dosyasında ilk 10 bayt organizasyon bölümünün toplam boyutunu tutar.
