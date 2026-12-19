-- ENERLYTICS | Phase 7 | QUERIES Q1 to Q20 (PostgreSQL)


-- Q1. Which overdue bills still have an outstanding balance, who owes it, and how much has already been paid? (LEFT JOIN keeps bills with no payment at all.)
SELECT b.bill_id,
       c.full_name,
       ec.connection_number, 
       b.due_date,
       b.total_amount,
       COALESCE(SUM(p.amount), 0)                      AS paid_amount,
       b.total_amount - COALESCE(SUM(p.amount), 0)     AS outstanding
FROM Bill b
JOIN ElectricityConnection ec ON ec.connection_id = b.connection_id
JOIN Consumer c               ON c.consumer_id    = ec.consumer_id
LEFT JOIN Payment p           ON p.bill_id = b.bill_id
                             AND p.payment_status = 'Successful'
WHERE b.bill_status = 'Overdue'
GROUP BY b.bill_id, c.full_name, ec.connection_number, b.due_date, b.total_amount
ORDER BY outstanding DESC;

-- Q2. Show every high-priority complaint with its category, the consumer, and the staff member it was assigned to.
SELECT cp.complaint_id,
       cp.submission_date,
       cc.category_name,
       c.full_name  AS consumer,
       a.full_name  AS assigned_to,
       a.role,
       cp.status
FROM Complaint cp
JOIN ComplaintCategory cc   ON cc.category_id  = cp.category_id
JOIN Consumer c             ON c.consumer_id   = cp.consumer_id
JOIN ComplaintAssignment ca ON ca.complaint_id = cp.complaint_id
JOIN Administrator a        ON a.admin_id      = ca.admin_id
WHERE cp.priority = 'High'
ORDER BY cp.submission_date, cp.complaint_id;

-- Q3. Which active consumers have never filed a complaint? (LEFT JOIN anti-join)
SELECT c.consumer_id,
       c.full_name,
       c.registration_date
FROM Consumer c
LEFT JOIN Complaint cp ON cp.consumer_id = c.consumer_id
WHERE cp.complaint_id IS NULL
  AND c.status = 'Active'
ORDER BY c.consumer_id;

-- Q4. Which active connections currently use a smart meter, and who is the consumer?
SELECT ec.connection_number,
       c.full_name,
       m.meter_serial_number,
       m.meter_type,
       ma.start_date AS meter_assigned_on
FROM ElectricityConnection ec
JOIN Consumer c         ON c.consumer_id   = ec.consumer_id
JOIN MeterAssignment ma ON ma.connection_id = ec.connection_id
                       AND ma.end_date IS NULL
JOIN Meter m            ON m.meter_id      = ma.meter_id
WHERE ec.connection_status = 'Active'
  AND m.meter_type = 'Smart'
ORDER BY ec.connection_number;

-- Q5. List every billing adjustment with the officer who made it and the consumer whose bill it changed.
SELECT ba.adjustment_id,
       ba.adjustment_date,
       ba.adjustment_type,
       ba.amount,
       a.full_name AS made_by,
       c.full_name AS consumer,
       b.bill_id
FROM BillingAdjustment ba
JOIN Administrator a        ON a.admin_id      = ba.admin_id
JOIN Bill b                 ON b.bill_id       = ba.bill_id
JOIN ElectricityConnection ec ON ec.connection_id = b.connection_id
JOIN Consumer c             ON c.consumer_id   = ec.consumer_id
ORDER BY ba.adjustment_date, ba.adjustment_id;

-- Q6. How many days did each resolved complaint take to close, and who resolved it?
SELECT cp.complaint_id,
       cc.category_name,
       c.full_name  AS consumer,
       a.full_name  AS resolved_by,
       cp.submission_date,
       cr.resolution_date::date - cp.submission_date AS days_to_resolve
FROM Complaint cp
JOIN ComplaintResolution cr ON cr.complaint_id = cp.complaint_id
JOIN ComplaintCategory cc   ON cc.category_id  = cp.category_id
JOIN Consumer c             ON c.consumer_id   = cp.consumer_id
JOIN Administrator a        ON a.admin_id      = cr.resolved_by_admin_id
ORDER BY days_to_resolve DESC, cp.complaint_id;

-- Q7. Which tariffs brought in more than Rs. 50,000 in the September 2026 cycle, with units sold and number of bills?
SELECT t.tariff_name,
       COUNT(*)              AS bills_issued,
       SUM(b.units_consumed) AS total_units,
       SUM(b.total_amount)   AS total_billed
FROM Bill b
JOIN Tariff t ON t.tariff_id = b.tariff_id
GROUP BY t.tariff_name
HAVING SUM(b.total_amount) > 50000
ORDER BY total_billed DESC;

-- Q8. Which payment methods have at least 5 successful payments, and how much did each collect?
SELECT payment_method,
       COUNT(*)              AS payments,
       SUM(amount)           AS total_collected,
       ROUND(AVG(amount), 2) AS average_payment
FROM Payment
WHERE payment_status = 'Successful'
GROUP BY payment_method
HAVING COUNT(*) >= 5
ORDER BY total_collected DESC;

-- Q9. Which complaint categories received at least 4 complaints, and how many of them are still unresolved?
SELECT cc.category_name,
       COUNT(*) AS complaints,
       SUM(CASE WHEN cp.status <> 'Resolved' THEN 1 ELSE 0 END) AS unresolved
FROM Complaint cp
JOIN ComplaintCategory cc ON cc.category_id = cp.category_id
GROUP BY cc.category_name
HAVING COUNT(*) >= 4
ORDER BY complaints DESC, cc.category_name;

-- Q10. Which meters recorded more than 5,000 kWh between their first and last reading?
SELECT meter_id,
       COUNT(*)                                      AS readings,
       MIN(reading_value_kwh)                        AS first_reading,
       MAX(reading_value_kwh)                        AS last_reading,
       MAX(reading_value_kwh) - MIN(reading_value_kwh) AS kwh_recorded
FROM MeterReading
GROUP BY meter_id
HAVING MAX(reading_value_kwh) - MIN(reading_value_kwh) > 5000
ORDER BY kwh_recorded DESC;

-- Q11. Which bills are larger than the average bill of the September 2026 cycle?
SELECT bill_id,
       connection_id,
       units_consumed,
       total_amount
FROM Bill
WHERE total_amount > (SELECT AVG(total_amount) FROM Bill)
ORDER BY total_amount DESC;

-- Q12. Which bills used more units than the average bill on the same tariff? (correlated subquery)
SELECT b.bill_id,
       b.tariff_id,
       b.units_consumed,
       b.total_amount
FROM Bill b
WHERE b.units_consumed > (SELECT AVG(b2.units_consumed)
                          FROM Bill b2
                          WHERE b2.tariff_id = b.tariff_id)
ORDER BY b.tariff_id, b.units_consumed DESC;

-- Q13. Which consumers have complained about a meter fault?
SELECT consumer_id,
       full_name
FROM Consumer
WHERE consumer_id IN (SELECT consumer_id
                      FROM Complaint
                      WHERE category_id = (SELECT category_id
                                           FROM ComplaintCategory
                                           WHERE category_name = 'Meter Fault'))
ORDER BY consumer_id;

-- Q14. What is the most recent reading of each meter? (correlated subquery)
SELECT mr.meter_id,
       mr.reading_date,
       mr.reading_value_kwh
FROM MeterReading mr
WHERE mr.reading_date = (SELECT MAX(r2.reading_date)
                         FROM MeterReading r2
                         WHERE r2.meter_id = mr.meter_id)
ORDER BY mr.meter_id;

-- Q15. How many kWh did meter 12 consume each month? (LAG over cumulative readings)
SELECT meter_id,
       reading_date,
       reading_value_kwh,
       reading_value_kwh - LAG(reading_value_kwh)
           OVER (PARTITION BY meter_id ORDER BY reading_date) AS units_used
FROM MeterReading
WHERE meter_id = 12
ORDER BY reading_date;

-- Q16. What are the three largest bills on each tariff? (CTE with RANK)
WITH ranked AS (
    SELECT t.tariff_name,
           c.full_name,
           b.bill_id,
           b.total_amount,
           RANK() OVER (PARTITION BY b.tariff_id
                        ORDER BY b.total_amount DESC) AS rnk
    FROM Bill b
    JOIN Tariff t                 ON t.tariff_id     = b.tariff_id
    JOIN ElectricityConnection ec ON ec.connection_id = b.connection_id
    JOIN Consumer c               ON c.consumer_id   = ec.consumer_id
)
SELECT tariff_name, rnk, bill_id, full_name, total_amount
FROM ranked
WHERE rnk <= 3
ORDER BY tariff_name, rnk;

-- Q17. How did successful payment collections build up day by day? (running total)
WITH daily AS (
    SELECT payment_date,
           SUM(amount) AS collected
    FROM Payment
    WHERE payment_status = 'Successful'
    GROUP BY payment_date
)
SELECT payment_date,
       collected,
       SUM(collected) OVER (ORDER BY payment_date) AS running_total
FROM daily
ORDER BY payment_date;

-- Q18. Give one contact list of all active consumers with an email and all active staff. (UNION)
SELECT full_name, email, 'Consumer' AS contact_type
FROM Consumer
WHERE status = 'Active' AND email IS NOT NULL
UNION
SELECT full_name, email, 'Staff'
FROM Administrator
WHERE account_status = 'Active'
ORDER BY contact_type, full_name;

-- Q19. Which consumers have both filed a complaint and have an overdue bill? (INTERSECT)
SELECT c.consumer_id, c.full_name
FROM Consumer c
JOIN Complaint cp ON cp.consumer_id = c.consumer_id
INTERSECT
SELECT c.consumer_id, c.full_name
FROM Consumer c
JOIN ElectricityConnection ec ON ec.consumer_id   = c.consumer_id
JOIN Bill b                   ON b.connection_id  = ec.connection_id
WHERE b.bill_status = 'Overdue'
ORDER BY 1;

-- Q20. Which connections were billed but have not made a single successful payment? (EXCEPT)
SELECT connection_id
FROM Bill
EXCEPT
SELECT b.connection_id
FROM Payment p
JOIN Bill b ON b.bill_id = p.bill_id
WHERE p.payment_status = 'Successful'
ORDER BY connection_id;
