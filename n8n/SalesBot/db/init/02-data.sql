-- Загружаем прайс из CSV (серверный COPY, одной строкой)
COPY products(name, category, brand, specs, purpose, price_rub, stock_status, warranty_months)
FROM '/docker-entrypoint-initdb.d/products.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8', QUOTE '"');

-- Быстрая проверка прямо в логах контейнера
DO $$
DECLARE
    total   INTEGER;
    min_p   INTEGER;
    max_p   INTEGER;
BEGIN
    SELECT COUNT(*), MIN(price_rub), MAX(price_rub)
      INTO total, min_p, max_p
      FROM products;
    RAISE NOTICE 'Загружено позиций: %, цены: % - % ₽', total, min_p, max_p;
END $$;