-- Вставка данных (DML)

INSERT INTO product (id, name, picture_url, price) VALUES
(1, 'Сливочная',  'https://res.cloudinary.com/sugrobov/image/upload/v1623323635/repos/sausages/6.jpg', 320.00),
(2, 'Особая',     'https://res.cloudinary.com/sugrobov/image/upload/v1623323635/repos/sausages/5.jpg', 179.00),
(3, 'Молочная',   'https://res.cloudinary.com/sugrobov/image/upload/v1623323635/repos/sausages/4.jpg', 225.00),
(4, 'Нюренбергская','https://res.cloudinary.com/sugrobov/image/upload/v1623323635/repos/sausages/3.jpg', 315.00),
(5, 'Мюнхенская', 'https://res.cloudinary.com/sugrobov/image/upload/v1623323635/repos/sausages/2.jpg', 330.00),
(6, 'Русская',    'https://res.cloudinary.com/sugrobov/image/upload/v1623323635/repos/sausages/1.jpg', 189.00);

-- Вставка 1 млн заказов
INSERT INTO orders (id, status, date_created)
SELECT
    i,
    (ARRAY['pending', 'shipped', 'cancelled'])[1 + FLOOR(RANDOM() * 3)::INT],
    CURRENT_DATE - FLOOR(RANDOM() * 90)::INT
FROM generate_series(1, 1000000) AS s(i);

-- Вставка 10 млн записей в order_product
INSERT INTO order_product (quantity, order_id, product_id)
SELECT
    FLOOR(1 + RANDOM() * 50)::INT,
    FLOOR(RANDOM() * 1000000) + 1,  -- order_id ∈ [1, 1_000_000]
    FLOOR(RANDOM() * 6) + 1          -- product_id ∈ [1, 6]
FROM generate_series(1, 10000000);