SELECT
    o.id,
    o.order_number,
    o.customer_id,
    o.created_at,
    o.status,
    o.total_amount
FROM orders o
JOIN customers c
    ON c.id = o.customer_id
WHERE UPPER(c.country) = 'FRANCE'
  AND o.created_at >= TIMESTAMP '2026-01-01 00:00:00'
  AND o.created_at <  TIMESTAMP '2027-01-01 00:00:00'
ORDER BY o.created_at DESC;