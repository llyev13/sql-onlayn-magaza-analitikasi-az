-- SQLite 3 | Onlayn mağaza satışlarının təhlili
-- CSV-ni sales cədvəlinə import etdikdən sonra sorğuları icra edin.

-- 1. Ümumi KPI-lar
SELECT COUNT(*) AS sifaris_sayi, SUM(quantity) AS satilan_miqdar, ROUND(SUM(revenue), 2) AS umumi_gelir, ROUND(AVG(revenue), 2) AS orta_sifaris_meblegi, ROUND(100.0 * SUM(CASE WHEN discount_pct > 0 THEN 1 ELSE 0 END) / COUNT(*), 1) AS endirimli_sifaris_faizi FROM sales;

-- 2. Aylıq gəlir
SELECT strftime('%Y-%m', order_date) AS ay, COUNT(*) AS sifaris_sayi, ROUND(SUM(revenue), 2) AS gelir FROM sales GROUP BY ay ORDER BY ay;

-- 3. Kateqoriya üzrə gəlir və pay
SELECT category, COUNT(*) AS sifaris_sayi, SUM(quantity) AS vahid, ROUND(SUM(revenue), 2) AS gelir, ROUND(100.0 * SUM(revenue) / (SELECT SUM(revenue) FROM sales), 1) AS gelir_pay_faizi FROM sales GROUP BY category ORDER BY gelir DESC;

-- 4. Region üzrə gəlir və orta sifariş
SELECT region, COUNT(*) AS sifaris_sayi, ROUND(SUM(revenue), 2) AS gelir, ROUND(AVG(revenue), 2) AS orta_sifaris_meblegi FROM sales GROUP BY region ORDER BY gelir DESC;

-- 5. Məhsullar üzrə gəlir
SELECT product, category, SUM(quantity) AS vahid, ROUND(SUM(revenue), 2) AS gelir FROM sales GROUP BY product, category ORDER BY gelir DESC LIMIT 10;

-- 6. Endirim səviyyəsinə görə müqayisə
SELECT discount_pct, COUNT(*) AS sifaris_sayi, ROUND(AVG(revenue), 2) AS orta_sifaris_meblegi, ROUND(SUM(revenue), 2) AS gelir FROM sales GROUP BY discount_pct ORDER BY discount_pct;

