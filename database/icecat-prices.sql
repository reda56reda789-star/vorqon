-- VORQON — تسعير كتالوج Icecat الجديد (يُطبَّق مرة واحدة من bootstrap-db.js، محروس بصف catalog_fixups 'icecat-prices-v1')
-- Icecat catalog pricing: the live store's catalog was replaced on
-- 2026-11-29 with 103 real-brand products (Philips / Braun with exact
-- model numbers, SKUs VQ-00001..VQ-00103 + 3 generic accessories)
-- imported with price = 0 and stock = 0. This fixup sets a realistic
-- Egyptian retail price (EGP) for every one of them, researched
-- 2026-12-05 against Egyptian retailers (Jumia Egypt, Amazon.eg,
-- Noon Egypt, Raneen, Cairo Sales, ...): 83 prices are the exact
-- model's listed price, 20 are the closest equivalent's (see
-- vorqon-catalog-new/price-list.csv for the per-SKU basis/source).
-- compare_at_price = price x ~1.25 (kept within 1.15-1.30, rounded),
-- stock_quantity = 25 for every product. UPDATEs are keyed by SKU
-- and guarded by IS DISTINCT FROM, so the file is idempotent.
BEGIN;

CREATE TABLE IF NOT EXISTS catalog_fixups (
  name       TEXT PRIMARY KEY,
  applied_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- ---------------------------------------------------------- الأسعار والمخزون (103)
-- prices 1-50
UPDATE products p SET price = v.price::numeric, compare_at_price = v.compare_at::numeric, stock_quantity = v.stock::int
FROM (VALUES
  ('VQ-00001', 6499.00, 8100.00, 25),
  ('VQ-00002', 9699.00, 12100.00, 25),
  ('VQ-00003', 4950.00, 6200.00, 25),
  ('VQ-00004', 6850.00, 8550.00, 25),
  ('VQ-00005', 4200.00, 5250.00, 25),
  ('VQ-00006', 5750.00, 7200.00, 25),
  ('VQ-00007', 5799.00, 7250.00, 25),
  ('VQ-00008', 5999.00, 7500.00, 25),
  ('VQ-00009', 6300.00, 7900.00, 25),
  ('VQ-00010', 12500.00, 15600.00, 25),
  ('VQ-00011', 6850.00, 8550.00, 25),
  ('VQ-00012', 17999.00, 22500.00, 25),
  ('VQ-00013', 27999.00, 35000.00, 25),
  ('VQ-00014', 14850.00, 18550.00, 25),
  ('VQ-00015', 22999.00, 28750.00, 25),
  ('VQ-00016', 14999.00, 18750.00, 25),
  ('VQ-00017', 10400.00, 13000.00, 25),
  ('VQ-00018', 2600.00, 3250.00, 25),
  ('VQ-00019', 2499.00, 3100.00, 25),
  ('VQ-00020', 1799.00, 2250.00, 25),
  ('VQ-00021', 2999.00, 3750.00, 25),
  ('VQ-00022', 3099.00, 3850.00, 25),
  ('VQ-00023', 5999.00, 7500.00, 25),
  ('VQ-00024', 2499.00, 3100.00, 25),
  ('VQ-00025', 1850.00, 2300.00, 25),
  ('VQ-00026', 2099.00, 2600.00, 25),
  ('VQ-00027', 9250.00, 11550.00, 25),
  ('VQ-00028', 1300.00, 1600.00, 25),
  ('VQ-00029', 2400.00, 3000.00, 25),
  ('VQ-00030', 5199.00, 6500.00, 25),
  ('VQ-00031', 4100.00, 5100.00, 25),
  ('VQ-00032', 3799.00, 4750.00, 25),
  ('VQ-00033', 3499.00, 4350.00, 25),
  ('VQ-00034', 1499.00, 1850.00, 25),
  ('VQ-00035', 2499.00, 3100.00, 25),
  ('VQ-00036', 1599.00, 2000.00, 25),
  ('VQ-00037', 2599.00, 3250.00, 25),
  ('VQ-00038', 2199.00, 2750.00, 25),
  ('VQ-00039', 3499.00, 4350.00, 25),
  ('VQ-00040', 3599.00, 4500.00, 25),
  ('VQ-00041', 2699.00, 3350.00, 25),
  ('VQ-00042', 3999.00, 5000.00, 25),
  ('VQ-00043', 3250.00, 4050.00, 25),
  ('VQ-00044', 5499.00, 6850.00, 25),
  ('VQ-00045', 5499.00, 6850.00, 25),
  ('VQ-00046', 3299.00, 4100.00, 25),
  ('VQ-00047', 4399.00, 5500.00, 25),
  ('VQ-00048', 5499.00, 6850.00, 25),
  ('VQ-00049', 2399.00, 3000.00, 25),
  ('VQ-00050', 2799.00, 3500.00, 25)
) AS v(sku, price, compare_at, stock)
WHERE p.sku = v.sku
  AND (p.price IS DISTINCT FROM v.price::numeric
       OR p.compare_at_price IS DISTINCT FROM v.compare_at::numeric
       OR p.stock_quantity IS DISTINCT FROM v.stock::int);

-- prices 51-100
UPDATE products p SET price = v.price::numeric, compare_at_price = v.compare_at::numeric, stock_quantity = v.stock::int
FROM (VALUES
  ('VQ-00051', 5800.00, 7250.00, 25),
  ('VQ-00052', 1699.00, 2100.00, 25),
  ('VQ-00053', 2100.00, 2600.00, 25),
  ('VQ-00054', 1699.00, 2100.00, 25),
  ('VQ-00055', 3099.00, 3850.00, 25),
  ('VQ-00056', 2099.00, 2600.00, 25),
  ('VQ-00057', 2799.00, 3500.00, 25),
  ('VQ-00058', 2899.00, 3600.00, 25),
  ('VQ-00059', 5999.00, 7500.00, 25),
  ('VQ-00060', 4200.00, 5250.00, 25),
  ('VQ-00061', 3899.00, 4850.00, 25),
  ('VQ-00062', 2099.00, 2600.00, 25),
  ('VQ-00063', 2900.00, 3600.00, 25),
  ('VQ-00064', 3499.00, 4350.00, 25),
  ('VQ-00065', 1999.00, 2500.00, 25),
  ('VQ-00066', 2999.00, 3750.00, 25),
  ('VQ-00067', 3799.00, 4750.00, 25),
  ('VQ-00068', 1299.00, 1600.00, 25),
  ('VQ-00069', 1899.00, 2350.00, 25),
  ('VQ-00070', 1699.00, 2100.00, 25),
  ('VQ-00071', 2099.00, 2600.00, 25),
  ('VQ-00072', 12499.00, 15600.00, 25),
  ('VQ-00073', 5399.00, 6750.00, 25),
  ('VQ-00074', 1599.00, 2000.00, 25),
  ('VQ-00075', 4899.00, 6100.00, 25),
  ('VQ-00076', 7999.00, 10000.00, 25),
  ('VQ-00077', 1899.00, 2350.00, 25),
  ('VQ-00078', 2199.00, 2750.00, 25),
  ('VQ-00079', 1850.00, 2300.00, 25),
  ('VQ-00080', 2499.00, 3100.00, 25),
  ('VQ-00081', 4500.00, 5600.00, 25),
  ('VQ-00082', 2099.00, 2600.00, 25),
  ('VQ-00083', 2499.00, 3100.00, 25),
  ('VQ-00084', 2299.00, 2850.00, 25),
  ('VQ-00085', 3999.00, 5000.00, 25),
  ('VQ-00086', 4199.00, 5250.00, 25),
  ('VQ-00087', 4450.00, 5550.00, 25),
  ('VQ-00088', 3399.00, 4250.00, 25),
  ('VQ-00089', 1899.00, 2350.00, 25),
  ('VQ-00090', 3899.00, 4850.00, 25),
  ('VQ-00091', 2699.00, 3350.00, 25),
  ('VQ-00092', 1850.00, 2300.00, 25),
  ('VQ-00093', 1850.00, 2300.00, 25),
  ('VQ-00094', 2450.00, 3050.00, 25),
  ('VQ-00095', 2350.00, 2950.00, 25),
  ('VQ-00096', 2499.00, 3100.00, 25),
  ('VQ-00097', 1850.00, 2300.00, 25),
  ('VQ-00098', 2399.00, 3000.00, 25),
  ('VQ-00099', 2399.00, 3000.00, 25),
  ('VQ-00100', 2950.00, 3700.00, 25)
) AS v(sku, price, compare_at, stock)
WHERE p.sku = v.sku
  AND (p.price IS DISTINCT FROM v.price::numeric
       OR p.compare_at_price IS DISTINCT FROM v.compare_at::numeric
       OR p.stock_quantity IS DISTINCT FROM v.stock::int);

-- prices 101-103
UPDATE products p SET price = v.price::numeric, compare_at_price = v.compare_at::numeric, stock_quantity = v.stock::int
FROM (VALUES
  ('VQ-HB-002', 899.00, 1100.00, 25),
  ('VQ-KT-001', 499.00, 600.00, 25),
  ('VQ-PW-001', 350.00, 450.00, 25)
) AS v(sku, price, compare_at, stock)
WHERE p.sku = v.sku
  AND (p.price IS DISTINCT FROM v.price::numeric
       OR p.compare_at_price IS DISTINCT FROM v.compare_at::numeric
       OR p.stock_quantity IS DISTINCT FROM v.stock::int);

INSERT INTO catalog_fixups (name) VALUES ('icecat-prices-v1') ON CONFLICT (name) DO NOTHING;

COMMIT;
