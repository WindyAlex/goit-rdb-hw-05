DROP FUNCTION IF EXISTS divide_numbers;

DELIMITER //

CREATE FUNCTION divide_numbers(a FLOAT, b FLOAT)
RETURNS FLOAT
DETERMINISTIC
BEGIN
    RETURN a / b;
END //

DELIMITER ;

SELECT 
    id,
    order_id,
    product_id,
    quantity,
    divide_numbers(quantity, 2) AS divided_quantity
FROM order_details;