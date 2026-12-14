# Onlayn mağaza satışlarının SQL ilə təhlili

**Referat layihəsi | Azərbaycan dili | SQLite**

## Məqsəd
Sintetik satış məlumatlarını SQL ilə təhlil edib gəlir, məhsul kateqoriyaları, regionlar, aylıq dinamika və endirimlər üzrə göstəriciləri hesablamaq.

## Dataset
data/sales.csv 2025-ci il üçün **180 sintetik sifariş** saxlayır. Sütunlar: order_id, order_date, region, product, category, quantity, unit_price, discount_pct, revenue. Real şəxs və ya şirkət məlumatı istifadə olunmayıb.

## Nəticələrin xülasəsi
- Sifariş sayı: **180**; satılmış vahid: **540**.
- Ümumi gəlir: **24.033,73 AZN**; orta sifariş məbləği: **133,52 AZN**.
- Endirimli sifarişlərin payı: **60%**.
- Kateqoriyalar üzrə gəlir: Elektronika — 17.822,34 AZN, Ev əşyaları — 3.126,40 AZN, Aksesuar — 2.100,60 AZN, Dəftərxana — 984,39 AZN.
- Regionlar üzrə gəlir: Gəncə — 8.586,40 AZN, Şəki — 6.464,07 AZN, Bakı — 6.022,16 AZN, Sumqayıt — 2.961,10 AZN.
- Aylıq gəlir **1.597,36–2.414,29 AZN** aralığındadır. Məlumat sintetik olduğundan real bazar proqnozu deyil.

## İşə salınma
1. SQLite-də sales cədvəli yaradın: order_id TEXT, order_date TEXT, region TEXT, product TEXT, category TEXT, quantity INTEGER, unit_price REAL, discount_pct REAL, revenue REAL.
2. DB Browser for SQLite-də **File → Import → Table from CSV file** ilə data/sales.csv faylını import edin və başlıq sətrini aktiv edin.
3. sql/analysis.sql sorğularını icra edin.

## SQL bacarıqları
GROUP BY, SUM, AVG, COUNT, CASE, alt sorğu, SQLite strftime, faiz hesablanması və sıralama.

## Məhdudiyyətlər
Dataset tədris məqsədli sintetik nümunədir. Maya dəyəri, qaytarılma, müştəri və reklam xərcləri olmadığı üçün mənfəət və müştəri davranışı barədə nəticə çıxarmaq olmaz.

