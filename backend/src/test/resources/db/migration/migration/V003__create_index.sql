-- Индексы для отчётов (фильтрация по дате и статусу)

CREATE INDEX IF NOT EXISTS idx_orders_date_status ON orders (date_created, status);
CREATE INDEX IF NOT EXISTS idx_order_product_order_id ON order_product (order_id);
CREATE INDEX IF NOT EXISTS idx_order_product_product_id ON order_product (product_id);

-- Опционально: составной индекс для отчётов "заказы + продукты"
CREATE INDEX IF NOT EXISTS idx_order_product_composite ON order_product (order_id, product_id);