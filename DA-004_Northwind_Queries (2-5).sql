USE northwind;

-- 2.1. Bütün müştərilərin adını, soyadını, ölkəsini və şəhərini göstər
SELECT first_name, last_name, country_region, city
FROM customers;


-- 2.2. Yalnız Almaniyadakı müştəriləri göstər
SELECT *
FROM customers
WHERE country_region = 'Germany';


-- 2.3. Məhsulları qiymətə görə azalan sıra ilə sırala
-- Yalnız məhsulun adı, qiyməti və kateqoriyasını göstər
SELECT product_name, list_price, category
FROM products
ORDER BY list_price DESC;


-- 2.4. Stok miqdarı sıfırdan az olan məhsulları göstər
-- Qeyd: Bazada faktiki stok miqdarını göstərən sütun yoxdur.
-- Buna görə bu sorğunu mövcud məlumatlarla yerinə yetirmək mümkün deyil.


-- 2.5. Sifarişləri tarixə görə artan sıra ilə sırala
-- Ən köhnə sifariş birinci göstərilir
SELECT *
FROM orders
ORDER BY order_date ASC;

-- HİSSƏ 3: FİLTRLƏMƏ VƏ HESABLAMA

-- 3.1. Qiyməti 20 dollardan yuxarı olan məhsulları göstər
SELECT *
FROM products
WHERE list_price > 20;

-- 3.2. Beverages kateqoriyasındakı məhsulların orta qiymətini hesabla
SELECT AVG(list_price) AS orta_qiymet
FROM products
WHERE category = 'Beverages';


-- 3.3. 1997-ci ildə verilmiş sifarişlərin sayını hesabla
SELECT COUNT(*) AS sifaris_sayi
FROM orders
WHERE YEAR(order_date) = 1997;


-- 3.4. Fransa və ya İtaliyadan olan müştəriləri göstər
SELECT *
FROM customers
WHERE country_region IN ('France', 'Italy');


-- 3.5. Hər ölkədəki müştərilərin sayını hesabla
-- Müştəri sayına görə azalan sıra ilə sırala
SELECT country_region, COUNT(*) AS musteri_sayi
FROM customers
GROUP BY country_region
ORDER BY musteri_sayi DESC;

-- PART 4: ADVANCED QUERIES

-- 4.1. Hər kateqoriyadakı məhsulların sayını hesabla
SELECT category, COUNT(*) AS mehsul_sayi
FROM Products
GROUP BY category
ORDER BY mehsul_sayi DESC;

-- 4.2. Hər müştərinin sifarişlərinin sayını hesabla
SELECT
    customer_id,
    COUNT(*) AS sifaris_sayi
FROM orders
GROUP BY customer_id
ORDER BY sifaris_sayi DESC;

-- 4.3. Ən çox sifariş verən 5 müştəri
SELECT
    customer_id,
    COUNT(*) AS sifaris_sayi
FROM orders
GROUP BY customer_id
ORDER BY sifaris_sayi DESC
LIMIT 5;
-- 4.4. Ölkələr üzrə sifarişlərin sayı
SELECT
    ship_country_region,
    COUNT(*) AS sifaris_sayi
FROM orders
GROUP BY ship_country_region
ORDER BY sifaris_sayi DESC;
-- 4.5. Orta sifariş dəyərindən yüksək olan sifarişlər
SELECT
    order_id,
    SUM(unit_price * quantity * (1 - discount)) AS sifaris_deyeri
FROM order_details
GROUP BY order_id
HAVING sifaris_deyeri > (
    SELECT AVG(sifaris_deyeri)
    FROM (
        SELECT
            SUM(unit_price * quantity * (1 - discount)) AS sifaris_deyeri
        FROM order_details
        GROUP BY order_id
    ) AS orta_sifarisler
)
ORDER BY sifaris_deyeri DESC;
