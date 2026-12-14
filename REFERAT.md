# Referat: SQL vasitəsilə onlayn mağaza satışlarının təhlili

## Giriş
Rəqəmsal ticarətdə satış məlumatlarının təhlili məhsul çeşidi, qiymət və region üzrə qərarları əsaslandırmağa kömək edir. SQL verilənlər bazasında məlumatı seçmək, qruplaşdırmaq və ümumiləşdirmək üçün istifadə olunur. Layihənin məqsədi SQLite və SQL sorğuları ilə satış göstəricilərini araşdırmaqdır.

## Məlumat və metod
Təhlildə 2025-ci ili əhatə edən **180 sintetik sifariş** istifadə olunur. Hər sətir bir sifarişi ifadə edir; məlumatda tarix, region, məhsul, kateqoriya, miqdar, vahid qiymət, endirim və gəlir var. Gəlir miqdar × vahid qiymət × (1 − endirim faizi) düsturu ilə hesablanıb. SQL sorğuları KPI-ları, ay/kateqoriya/region qruplarını və endirimləri hesablayır.

## Nəticələr
Ümumilikdə **180 sifariş**, **540 satılmış vahid** və **24.033,73 AZN gəlir** qeydə alınıb. Orta sifariş məbləği **133,52 AZN**, endirim olan sifarişlərin payı **60%** təşkil edir.

Kateqoriya gəlirləri: Elektronika — 17.822,34 AZN, Ev əşyaları — 3.126,40 AZN, Aksesuar — 2.100,60 AZN, Dəftərxana — 984,39 AZN. Region gəlirləri: Gəncə — 8.586,40 AZN, Şəki — 6.464,07 AZN, Bakı — 6.022,16 AZN, Sumqayıt — 2.961,10 AZN. Aylıq gəlir 1.597,36–2.414,29 AZN aralığındadır. Bu müqayisələr gəlirə töhfəsi yüksək olan kateqoriyaları və satışın coğrafi paylanmasını göstərir. Müqayisələr qiymət siyasətini müzakirə etməyə imkan verir, lakin səbəb-nəticəni sübut etmir.

## İstifadə olunan SQL imkanları
Layihədə SELECT, GROUP BY, ORDER BY, COUNT, SUM, AVG, CASE, alt sorğu və SQLite strftime tarix funksiyası tətbiq olunur.

## Məhdudiyyətlər
Dataset sintetikdir və qayda əsasında yaradılıb; real satış mövsümiliyini və bazar davranışını təmsil etmir. Maya dəyəri, mənfəət marjası, qaytarılma, müştəri identifikatoru və reklam xərcləri daxil edilməyib. Təhlil gəlir və sifariş səviyyəsindədir.

## Nəticə
Layihə SQL-in satış məlumatlarını praktik qaydada ümumiləşdirmək üçün istifadəsini nümayiş etdirir. Eyni sxem real məlumatla əvəz olunduqda sorğular hesabat hazırlamaq üçün təkrar istifadə edilə bilər.

## İstinadlar
1. SQLite Documentation — https://www.sqlite.org/lang_select.html
2. SQLite Date and Time Functions — https://www.sqlite.org/lang_datefunc.html
3. Layihənin sintetik dataset-i və SQL sorğuları: bu repozitoriyanın data/ və sql/ qovluqları.

