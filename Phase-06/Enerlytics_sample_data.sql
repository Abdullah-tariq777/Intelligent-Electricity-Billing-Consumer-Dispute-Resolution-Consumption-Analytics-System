-- Enerlytics Phase 6: Realistic Sample Data (PostgreSQL)
-- All people, CNICs, addresses and transactions are fictional.
-- 40 consumers, administrators, connections, meters, bills, complaints, etc.
-- 600 cumulative meter readings. Tariff amounts are illustrative, not official rates.

BEGIN;

INSERT INTO Consumer
(consumer_id,full_name,cnic,email,registration_date,postal_address,status)
SELECT g,
(ARRAY['Ayesha Khan','Bilal Ahmed','Hira Malik','Usman Raza','Fatima Iqbal','Hamza Shah','Zainab Ali','Daniyal Tariq','Maryam Siddiqui','Saad Hussain','Maham Akhtar','Ali Hassan','Sana Javed','Omar Farooq','Iqra Nawaz','Ahmed Butt','Noor Fatima','Hassan Rauf','Laiba Aslam','Abdullah Sheikh','Eman Khalid','Rizwan Akram','Anaya Tariq','Talha Mahmood','Mariam Qureshi','Shahzaib Khan','Areeba Yousaf','Fahad Mirza','Mehwish Arif','Usama Siddiqui','Khadija Noor','Taimoor Abbas','Saira Bibi','Muneeb Ashraf','Aiman Saleem','Waleed Ilyas','Hafsa Imran','Rehan Malik','Sidra Bashir','Ibrahim Shah'])[g],
lpad((3520210000000+g*137)::text,13,'0'),
CASE WHEN g%7=0 THEN NULL ELSE 'consumer'||g||'@example.pk' END,
DATE '2023-01-01'+g*13,
(ARRAY['House 12, Street 4, Johar Town, Lahore','Flat 6B, Gulberg III, Lahore','House 28, Block C, DHA Phase 5, Lahore','Street 9, Satellite Town, Rawalpindi','House 41, F-10/2, Islamabad','Flat 3, Clifton Block 2, Karachi','House 17, University Road, Peshawar','Street 5, Model Town, Faisalabad'])[((g-1)%8)+1]||', Pakistan',
CASE WHEN g>=38 THEN 'Inactive' ELSE 'Active' END
FROM generate_series(1,40) s(g);

INSERT INTO Administrator(admin_id,full_name,email,role,account_status)
SELECT g,
(ARRAY['Imran Yousaf','Nadia Pervez','Kamran Asif','Sadia Rehman','Usman Khalid','Farah Nadeem','Asad Mehmood','Rabia Tariq','Adeel Iqbal','Mariam Shah','Shahid Latif','Hina Akram','Faisal Raza','Sana Mahmood','Bilal Qureshi','Noreen Abbas','Tariq Jamil','Ayesha Saeed','Waqas Ahmed','Mehwish Riaz'])[((g-1)%20)+1]||
CASE WHEN g>20 THEN ' '||(g-20) ELSE '' END,
'staff'||g||'@enerlytics.example.pk',
(ARRAY['Billing Officer','Customer Support','Metering Officer','Supervisor'])[((g-1)%4)+1],
CASE WHEN g>=39 THEN 'Inactive' ELSE 'Active' END
FROM generate_series(1,40) s(g);

INSERT INTO Tariff VALUES
(1,'Residential Standard 2026','Domestic','2026-01-01',NULL,250.00,18.00),
(2,'Residential Protected 2026','Domestic','2026-01-01',NULL,150.00,18.00),
(3,'Small Business 2026','Commercial','2026-01-01',NULL,650.00,18.00),
(4,'Industrial General 2026','Industrial','2026-01-01',NULL,1800.00,18.00);

INSERT INTO TariffSlab VALUES
(1,1,0,100,12.50),(2,1,100,200,16.00),(3,1,200,300,22.00),(4,1,300,NULL,30.00),
(5,2,0,100,10.50),(6,2,100,200,13.50),(7,2,200,300,18.00),(8,2,300,NULL,25.00),
(9,3,0,200,24.00),(10,3,200,500,28.00),(11,3,500,1000,32.00),(12,3,1000,NULL,36.00),
(13,4,0,500,25.00),(14,4,500,1500,29.00),(15,4,1500,5000,33.00),(16,4,5000,NULL,37.00);

INSERT INTO ElectricityConnection
(connection_id,consumer_id,connection_number,connection_type,installation_date,service_address,sanctioned_load_kw,connection_status)
SELECT g,g,'ENC-26-'||lpad(g::text,5,'0'),
CASE WHEN g<=32 THEN 'Domestic' ELSE 'Commercial' END,
DATE '2022-01-01'+g*17,
(ARRAY['House 12, Street 4, Johar Town, Lahore','Flat 6B, Gulberg III, Lahore','House 28, Block C, DHA Phase 5, Lahore','Street 9, Satellite Town, Rawalpindi','House 41, F-10/2, Islamabad','Flat 3, Clifton Block 2, Karachi','Shop 8, Main Boulevard, Lahore','Unit 14, Industrial Estate, Faisalabad'])[((g-1)%8)+1]||', Pakistan',
CASE WHEN g<=32 THEN 5+(g%4) ELSE 15+(g%3)*5 END,
CASE WHEN g>=39 THEN 'Disconnected' ELSE 'Active' END
FROM generate_series(1,40) s(g);

INSERT INTO Meter(meter_id,meter_serial_number,meter_type,installation_date,meter_status)
SELECT g,'PK-MTR-26-'||lpad(g::text,6,'0'),
CASE WHEN g>=39 THEN 'Three Phase' WHEN g%5=0 THEN 'Smart' ELSE 'Single Phase' END,
DATE '2022-02-01'+g*17,CASE WHEN g>=39 THEN 'Inactive' ELSE 'Active' END
FROM generate_series(1,40) s(g);

INSERT INTO MeterAssignment(assignment_id,connection_id,meter_id,start_date,end_date)
SELECT g,g,g,DATE '2024-01-01'+g*7,NULL FROM generate_series(1,40) s(g);

-- One September 2026 bill per connection. Totals and tax are mathematically consistent.
INSERT INTO Bill
(bill_id,connection_id,tariff_id,billing_start_date,billing_end_date,issue_date,due_date,units_consumed,subtotal,tax_amount,total_amount,bill_status)
SELECT g,g,
CASE WHEN g<=32 AND g%4=0 THEN 2 WHEN g<=32 THEN 1 ELSE 3 END,
DATE '2026-09-01',DATE '2026-09-30',DATE '2026-10-03'+(g%6),DATE '2026-10-20'+(g%6),
u.units,s.subtotal,round(s.subtotal*0.18,2),round(s.subtotal+round(s.subtotal*0.18,2),2),
CASE WHEN g%10=0 THEN 'Overdue' WHEN g%4=0 THEN 'Paid' WHEN g%4=1 THEN 'Partially Paid' ELSE 'Unpaid' END
FROM generate_series(1,40) q(g)
CROSS JOIN LATERAL (SELECT CASE WHEN g<=32 THEN (110+(g*37)%310)::numeric(12,3) ELSE (420+(g*83)%680)::numeric(12,3) END units) u
CROSS JOIN LATERAL (SELECT round(u.units*CASE WHEN g<=32 AND g%4=0 THEN 15.20 WHEN g<=32 THEN 19.40 ELSE 29.50 END+CASE WHEN g<=32 AND g%4=0 THEN 150 WHEN g<=32 THEN 250 ELSE 650 END,2) subtotal) s;

INSERT INTO BillDetail(bill_id,line_number,description,quantity,unit_rate,line_amount)
SELECT bill_id,1,'Monthly billed electricity charges (energy and fixed charge)',1.000,
subtotal,subtotal FROM Bill;

INSERT INTO Payment(payment_id,bill_id,payment_date,amount,payment_method,transaction_reference,payment_status)
SELECT g,g,DATE '2026-10-08'+(g%22),
CASE WHEN g%4 IN (0,2) THEN (SELECT total_amount FROM Bill WHERE bill_id=g)
WHEN g%4=1 THEN round((SELECT total_amount FROM Bill WHERE bill_id=g)*0.45,2)
ELSE round((SELECT total_amount FROM Bill WHERE bill_id=g)*0.60,2) END,
(ARRAY['Bank Transfer','Mobile Wallet','ATM','Over-the-Counter'])[((g-1)%4)+1],
CASE WHEN g%9=0 THEN NULL ELSE 'ENR-2026-'||lpad(g::text,7,'0') END,
CASE WHEN g%11=0 THEN 'Reversed' ELSE 'Successful' END
FROM generate_series(1,40) s(g);

INSERT INTO BillingAdjustment(adjustment_id,bill_id,admin_id,adjustment_date,adjustment_type,amount,reason)
SELECT g,g,((g-1)%20)+1,DATE '2026-10-10'+(g%15),
CASE WHEN g%2=0 THEN 'Credit' ELSE 'Debit' END,
CASE WHEN g%3=0 THEN 350.00 WHEN g%3=1 THEN 500.00 ELSE 225.00 END,
CASE WHEN g%2=0 THEN 'Approved correction after meter-reading review' ELSE 'Revised charge following tariff application review' END
FROM generate_series(1,12) s(g);

INSERT INTO ComplaintCategory(category_id,category_name,description) VALUES
(1,'Incorrect Bill','Bill amount or calculation appears incorrect'),
(2,'Excessive Units','Recorded consumption is higher than expected'),
(3,'Meter Fault','Meter display, operation or accuracy concern'),
(4,'Payment Not Updated','Payment made but not reflected in account'),
(5,'New Connection','Delay or issue with a new electricity connection'),
(6,'Load Shedding','Service interruption or supply schedule complaint'),
(7,'Tariff Dispute','Question about tariff category or rate applied'),
(8,'Staff Service','Complaint about customer service or field visit');

INSERT INTO Complaint
(complaint_id,consumer_id,connection_id,bill_id,category_id,submission_date,description,priority,status)
SELECT g,g,CASE WHEN g%8=0 THEN NULL ELSE g END,CASE WHEN g%5=0 THEN NULL ELSE g END,((g-1)%8)+1,
DATE '2026-10-05'+(g%35),
(ARRAY[
'The current bill is considerably higher than household usage in previous months. Please verify the meter reading.',
'A payment made through the mobile wallet is not appearing in the consumer account. The receipt is available.',
'The meter display is intermittently blank and a technical inspection is requested.',
'The billed units appear inconsistent with the difference between previous and current meter readings.',
'Please review the tariff category applied to this connection.',
'The consumer requests an update on the pending service connection application.',
'Supply interruptions have affected the shop during business hours. Please check the local feeder.',
'A scheduled field visit did not take place and the consumer requests a new appointment.'
])[((g-1)%8)+1],
CASE WHEN g%10=0 THEN 'High' WHEN g%3=0 THEN 'Medium' ELSE 'Low' END,
CASE WHEN g<=10 THEN 'Resolved' WHEN g<=25 THEN 'In Progress' ELSE 'Open' END
FROM generate_series(1,40) s(g);

INSERT INTO ComplaintAssignment(assignment_id,complaint_id,admin_id,assigned_at,assignment_status)
SELECT g,g,((g*7-1)%20)+1,TIMESTAMP '2026-10-06 09:00:00'+g*INTERVAL '3 hours',
CASE WHEN g<=10 THEN 'Completed' WHEN g<=25 THEN 'In Progress' ELSE 'Assigned' END
FROM generate_series(1,40) s(g);

INSERT INTO ComplaintResolution(resolution_id,complaint_id,resolved_by_admin_id,resolution_date,resolution_notes,resolution_status)
SELECT g,g,((g*3-1)%20)+1,TIMESTAMP '2026-10-12 11:00:00'+g*INTERVAL '1 day',
CASE WHEN g%4=1 THEN 'Meter reading was reviewed and the corrected reading was forwarded for billing verification.'
WHEN g%4=2 THEN 'Payment receipt was verified and the consumer ledger was updated.'
WHEN g%4=3 THEN 'A field inspection confirmed the meter condition; the consumer was informed.'
ELSE 'Tariff category was checked against the connection record and the billing team was advised.' END,
'Resolved'
FROM generate_series(1,10) s(g);

-- 15 monthly cumulative readings per meter = 600 records.
-- Readings increase over time; summer usage is higher. Values are register totals.
INSERT INTO MeterReading(reading_id,meter_id,reading_date,reading_value_kwh,reading_type,recorded_by_admin_id)
SELECT (m.meter_id-1)*15+r.seq,m.meter_id,
(DATE '2025-09-01'+(r.seq-1)*INTERVAL '1 month')::date,
round(850+(m.meter_id*19)+SUM(
CASE WHEN EXTRACT(MONTH FROM (DATE '2025-09-01'+(r.seq-1)*INTERVAL '1 month'))::int IN (5,6,7,8)
THEN 180+(m.meter_id%7)*22
WHEN m.meter_id>=33 THEN 420+(m.meter_id%5)*35
ELSE 75+(m.meter_id%9)*14 END
) OVER(PARTITION BY m.meter_id ORDER BY r.seq),3),
CASE WHEN r.seq=1 THEN 'Initial' ELSE 'Monthly' END,
CASE WHEN (m.meter_id+r.seq)%13=0 THEN NULL ELSE ((m.meter_id+r.seq-2)%20)+1 END
FROM Meter m CROSS JOIN generate_series(1,15) r(seq);

-- Only Tariff, TarrifSlab and CompliantCategory tables are manuall typed.
-- All the others tables contain generated data using Generated_series().

-- Update identity sequences after explicit IDs.
SELECT setval(pg_get_serial_sequence('consumer','consumer_id'),(SELECT MAX(consumer_id) FROM Consumer),true);
SELECT setval(pg_get_serial_sequence('administrator','admin_id'),(SELECT MAX(admin_id) FROM Administrator),true);
SELECT setval(pg_get_serial_sequence('tariff','tariff_id'),(SELECT MAX(tariff_id) FROM Tariff),true);
SELECT setval(pg_get_serial_sequence('tariffslab','slab_id'),(SELECT MAX(slab_id) FROM TariffSlab),true);
SELECT setval(pg_get_serial_sequence('electricityconnection','connection_id'),(SELECT MAX(connection_id) FROM ElectricityConnection),true);
SELECT setval(pg_get_serial_sequence('meter','meter_id'),(SELECT MAX(meter_id) FROM Meter),true);
SELECT setval(pg_get_serial_sequence('meterassignment','assignment_id'),(SELECT MAX(assignment_id) FROM MeterAssignment),true);
SELECT setval(pg_get_serial_sequence('bill','bill_id'),(SELECT MAX(bill_id) FROM Bill),true);
SELECT setval(pg_get_serial_sequence('payment','payment_id'),(SELECT MAX(payment_id) FROM Payment),true);
SELECT setval(pg_get_serial_sequence('billingadjustment','adjustment_id'),(SELECT MAX(adjustment_id) FROM BillingAdjustment),true);
SELECT setval(pg_get_serial_sequence('complaintcategory','category_id'),(SELECT MAX(category_id) FROM ComplaintCategory),true);
SELECT setval(pg_get_serial_sequence('complaint','complaint_id'),(SELECT MAX(complaint_id) FROM Complaint),true);
SELECT setval(pg_get_serial_sequence('complaintassignment','assignment_id'),(SELECT MAX(assignment_id) FROM ComplaintAssignment),true);
SELECT setval(pg_get_serial_sequence('complaintresolution','resolution_id'),(SELECT MAX(resolution_id) FROM ComplaintResolution),true);
SELECT setval(pg_get_serial_sequence('meterreading','reading_id'),(SELECT MAX(reading_id) FROM MeterReading),true);

COMMIT;