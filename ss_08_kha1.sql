create table order_detail(
    id serial primary key ,
    order_id int,
    product_name varchar(100),
    quantity int,
    unit_price numeric
);
INSERT INTO order_detail (order_id, product_name, quantity, unit_price) VALUES
(1, 'Nước hoa A', 2, 250.00),
(1, 'Nước hoa B', 1, 150.50),
(2, 'Sữa tắm X', 3, 75.00);



--1&2.
CREATE OR REPLACE PROCEDURE calculate_order_total(
    IN order_id_input INT,
    OUT total NUMERIC
)
    LANGUAGE plpgsql
AS $$
BEGIN
    SELECT COALESCE(SUM(order_detail.quantity * order_detail.unit_price), 0)
    INTO total
    FROM order_detail
    WHERE order_id = order_id_input;
END;
$$;

--3.
CALL calculate_order_total(1);

