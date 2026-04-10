SELECT b.user_id, b.room_no
FROM bookings b
JOIN (
    SELECT user_id, MAX(booking_date) AS last_booking
    FROM bookings
    GROUP BY user_id
) t
ON b.user_id = t.user_id AND b.booking_date = t.last_booking;


SELECT bc.booking_id,
SUM(bc.item_quantity * i.item_rate) AS total_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE MONTH(bc.bill_date)=11 AND YEAR(bc.bill_date)=2021
GROUP BY bc.booking_id;


SELECT bc.bill_id,
SUM(bc.item_quantity*i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id=i.item_id
WHERE MONTH(bc.bill_date)=10 AND YEAR(bc.bill_date)=2021
GROUP BY bc.bill_id
HAVING bill_amount>1000;


WITH temp AS (
SELECT MONTH(bill_date) m,item_id,SUM(item_quantity) qty
FROM booking_commercials
WHERE YEAR(bill_date)=2021
GROUP BY m,item_id
)
SELECT * FROM (
SELECT *,RANK() OVER(PARTITION BY m ORDER BY qty DESC) r1,
RANK() OVER(PARTITION BY m ORDER BY qty ASC) r2
FROM temp
)t WHERE r1=1 OR r2=1;


WITH temp AS (
SELECT MONTH(bill_date) m,bill_id,
SUM(item_quantity*i.item_rate) total
FROM booking_commercials bc
JOIN items i ON bc.item_id=i.item_id
GROUP BY m,bill_id
)
SELECT * FROM (
SELECT *,DENSE_RANK() OVER(PARTITION BY m ORDER BY total DESC) r
FROM temp
)t WHERE r=2;