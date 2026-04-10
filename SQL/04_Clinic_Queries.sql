
SELECT sales_channel,SUM(amount) revenue
FROM clinic_sales
WHERE YEAR(datetime)=2021
GROUP BY sales_channel;


SELECT uid,SUM(amount) total
FROM clinic_sales
WHERE YEAR(datetime)=2021
GROUP BY uid
ORDER BY total DESC
LIMIT 10;


WITH r AS (
SELECT MONTH(datetime) m,SUM(amount) rev
FROM clinic_sales GROUP BY m
),
e AS (
SELECT MONTH(datetime) m,SUM(amount) exp
FROM expenses GROUP BY m
)
SELECT r.m,rev,exp,(rev-exp) profit,
CASE WHEN (rev-exp)>0 THEN 'Profit' ELSE 'Loss' END status
FROM r JOIN e ON r.m=e.m;


WITH t AS (
SELECT c.city,cs.cid,SUM(cs.amount)-COALESCE(SUM(e.amount),0) profit
FROM clinic_sales cs
JOIN clinics c ON cs.cid=c.cid
LEFT JOIN expenses e ON cs.cid=e.cid
GROUP BY c.city,cs.cid
)
SELECT * FROM (
SELECT *,RANK() OVER(PARTITION BY city ORDER BY profit DESC) r
FROM t)t WHERE r=1;


WITH t AS (
SELECT c.state,cs.cid,SUM(cs.amount)-COALESCE(SUM(e.amount),0) profit
FROM clinic_sales cs
JOIN clinics c ON cs.cid=c.cid
LEFT JOIN expenses e ON cs.cid=e.cid
GROUP BY c.state,cs.cid
)
SELECT * FROM (
SELECT *,DENSE_RANK() OVER(PARTITION BY state ORDER BY profit ASC) r
FROM t)t WHERE r=2;