-- Table counts
SELECT COUNT(*) AS dark_store_count FROM dark_stores; -- expected 13
SELECT COUNT(*) AS hour_band_count FROM hour_bands; -- expected 17
SELECT COUNT(*) AS order_count FROM orders; -- expected 6000
SELECT status, COUNT(*) AS order_count FROM orders GROUP BY status ORDER BY status;
-- Expected: Cancelled 384; Delivered 5616
