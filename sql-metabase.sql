# Katalog query untuk eksplorasi visualisasi di Metabase.
# Tabel sumber: analytics.orders_top_products (seluruh produk dari pipeline Orders).
# Kolom: product_name, department, total_orders, reorder_count, unique_users.
# Tiap query disusun sederhana — salin satu per satu ke SQL Editor Metabase.


# =========================================================
# NUMBER CARD — KPI tunggal
# =========================================================

# Q1 — total produk yang tercatat
SELECT COUNT(*) FROM analytics.orders_top_products;


# Q2 — total seluruh orders (gabungan semua produk)
SELECT SUM(total_orders) FROM analytics.orders_top_products;


# Q3 — total seluruh reorder
SELECT SUM(reorder_count) FROM analytics.orders_top_products;


# Q4 — total unique users (gabungan)
SELECT SUM(unique_users) FROM analytics.orders_top_products;


# Q5 — rata-rata orders per produk
SELECT AVG(total_orders) FROM analytics.orders_top_products;


# Q6 — rata-rata reorder per produk
SELECT AVG(reorder_count) FROM analytics.orders_top_products;


# Q7 — rata-rata unique users per produk
SELECT AVG(unique_users) FROM analytics.orders_top_products;


# =========================================================
# BAR CHART (vertikal) — perbandingan top N
# =========================================================

# Q8 — top 10 produk paling banyak dipesan
SELECT product_name, total_orders
FROM analytics.orders_top_products
ORDER BY total_orders DESC
LIMIT 10;


# Q9 — top 10 produk paling banyak di-reorder
SELECT product_name, reorder_count
FROM analytics.orders_top_products
ORDER BY reorder_count DESC
LIMIT 10;


# Q10 — top 10 produk dengan unique users terbanyak
SELECT product_name, unique_users
FROM analytics.orders_top_products
ORDER BY unique_users DESC
LIMIT 10;


# =========================================================
# HORIZONTAL BAR CHART — lebih banyak label, baca dari samping
# =========================================================

# Q11 — top 15 produk by total orders
SELECT product_name, total_orders
FROM analytics.orders_top_products
ORDER BY total_orders DESC
LIMIT 15;


# Q12 — top 15 produk by reorder count
SELECT product_name, reorder_count
FROM analytics.orders_top_products
ORDER BY reorder_count DESC
LIMIT 15;


# =========================================================
# STACKED BAR CHART — dua measure bersamaan
# =========================================================

# Q13 — total orders + reorder count per produk (top 10)
SELECT product_name, total_orders, reorder_count
FROM analytics.orders_top_products
ORDER BY total_orders DESC
LIMIT 10;


# =========================================================
# SCATTER PLOT — relasi antar dua measure
# =========================================================

# Q14 — total orders vs unique users
SELECT product_name, total_orders, unique_users
FROM analytics.orders_top_products;


# Q15 — total orders vs reorder count
SELECT product_name, total_orders, reorder_count
FROM analytics.orders_top_products;


# Q16 — reorder count vs unique users
SELECT product_name, reorder_count, unique_users
FROM analytics.orders_top_products;


# =========================================================
# BUBBLE CHART — tiga dimensi: X, Y, ukuran bubble
# =========================================================

# Q17 — total_orders (X), reorder_count (Y), unique_users (size)
SELECT product_name, total_orders, reorder_count, unique_users
FROM analytics.orders_top_products;


# =========================================================
# LINE CHART — pola/tren saat di-sort
# =========================================================

# Q18 — line chart total orders (urut DESC)
SELECT product_name, total_orders
FROM analytics.orders_top_products
ORDER BY total_orders DESC;


# Q19 — line chart reorder count (urut DESC)
SELECT product_name, reorder_count
FROM analytics.orders_top_products
ORDER BY reorder_count DESC;


# Q20 — line chart unique users (urut DESC)
SELECT product_name, unique_users
FROM analytics.orders_top_products
ORDER BY unique_users DESC;


# =========================================================
# AREA CHART — line chart yang area di bawahnya diisi warna
# =========================================================

# Q21 — area chart total orders
SELECT product_name, total_orders
FROM analytics.orders_top_products
ORDER BY total_orders DESC;


# =========================================================
# PIE / DONUT CHART — proporsi
# =========================================================

# Q22 — proporsi produk per department
SELECT department, COUNT(*)
FROM analytics.orders_top_products
GROUP BY department;


# Q23 — proporsi total orders per department
SELECT department, SUM(total_orders)
FROM analytics.orders_top_products
GROUP BY department
ORDER BY SUM(total_orders) DESC;


# Q24 — proporsi reorder per department
SELECT department, SUM(reorder_count)
FROM analytics.orders_top_products
GROUP BY department
ORDER BY SUM(reorder_count) DESC;


# =========================================================
# TREEMAP — kotak proporsional
# =========================================================

# Q25 — treemap proporsi orders per produk (top 20)
SELECT product_name, total_orders
FROM analytics.orders_top_products
ORDER BY total_orders DESC
LIMIT 20;


# Q26 — treemap proporsi orders per department
SELECT department, SUM(total_orders)
FROM analytics.orders_top_products
GROUP BY department
ORDER BY SUM(total_orders) DESC;


# Q27 — treemap proporsi unique users per department
SELECT department, SUM(unique_users)
FROM analytics.orders_top_products
GROUP BY department
ORDER BY SUM(unique_users) DESC;


# =========================================================
# COMBO CHART — bar + line dalam satu grafik
# =========================================================

# Q28 — total orders (bar) + reorder count (line) per produk (top 15)
SELECT product_name, total_orders, reorder_count
FROM analytics.orders_top_products
ORDER BY total_orders DESC
LIMIT 15;


# =========================================================
# PIVOT TABLE — distribusi via GROUP BY
# =========================================================

# Q29 — jumlah produk per department
SELECT department, COUNT(*)
FROM analytics.orders_top_products
GROUP BY department
ORDER BY COUNT(*) DESC;


# Q30 — total orders & reorder per department
SELECT department, SUM(total_orders), SUM(reorder_count), SUM(unique_users)
FROM analytics.orders_top_products
GROUP BY department
ORDER BY SUM(total_orders) DESC;


# =========================================================
# TABLE — tampilan tabular
# =========================================================

# Q31 — tabel semua kolom, urut total orders
SELECT product_name, department, total_orders, reorder_count, unique_users
FROM analytics.orders_top_products
ORDER BY total_orders DESC;


# Q32 — tabel diurut reorder count
SELECT product_name, department, total_orders, reorder_count, unique_users
FROM analytics.orders_top_products
ORDER BY reorder_count DESC;


# Q33 — tabel diurut unique users
SELECT product_name, department, total_orders, reorder_count, unique_users
FROM analytics.orders_top_products
ORDER BY unique_users DESC;