# MCI2026_Task2_Kelompok23

Repository ini merupakan implementasi pipeline dataset yang melewati pemrosesan, penyimpanan, dan visualisasi data. Data orders diambil dari API yang berasal dari : **http://96.9.212.102:8000/orders** dilanjutkan menggunakan Apache Airflow sebagai orkestrator, kemudian diproses dan diagregasi menggunakan Apache Spark (PySpark), lalu di-load ke database analitik ClickHouse. Hasil akhirnya divisualisasikan melalui Metabase dalam bentuk dashboard interaktif.

### Cara Menjalankan 

**1. Build & jalankan semua container:**

```bash
docker-compose up -d --build
```

**2. Tunggu inisialisasi selesai (~1–2 menit), lalu akses:**

| Service | URL | Kredensial |
|---------|-----|------------|
| Airflow | http://localhost:8080 | `admin` / `admin` |
| ClickHouse | http://localhost:8123 | `admin` / `rahasia` |
| Metabase | http://localhost:3000 | (setup awal) |

**3. Aktifkan DAG di Airflow:**

Buka Airflow UI → cari DAG `orders_realtime_pipeline` → aktifkan toggle → trigger manual atau tunggu jadwal otomatis (setiap 10 menit).

**4. Verifikasi data di ClickHouse:**

```bash
docker-compose exec clickhouse-server clickhouse-client --user admin --password rahasia
```

```sql
USE analytics;
SELECT COUNT(*) FROM orders_top_products;
```

**5. Setup Metabase:**

Buka **http://localhost:3000** → ikuti wizard → pilih database ClickHouse → gunakan query dari `sql-metabase.sql`.

---

### Analisis dan Visualisasi

Tabel akhir `analytics.orders_top_products` berisi:

| Kolom | Tipe | Deskripsi |
|-------|------|-----------|
| `product_name` | String | Nama produk |
| `department` | String | Departemen toko |
| `total_orders` | Int32 | Berapa kali produk muncul di seluruh orders |
| `reorder_count` | Int32 | Berapa kali produk di-reorder (reordered = 1) |
| `unique_users` | Int32 | Berapa user unik yang memesan produk ini |

### Informasi umum dataset

- **Jumlah produk unik:** ~824 produk
- **Department terbanyak:** `produce` (sayur & buah segar), `dairy eggs`, `snacks`, `beverages`
- **Produk populer:** Banana, Bag of Organic Bananas, Organic Baby Spinach, Organic Strawberries, Organic Hass Avocado
- **Pola reorder:** Produk segar dan organik cenderung memiliki reorder rate tinggi
- **Karakteristik:** Dataset ini merupakan subset dari Instacart Market Basket Analysis — mencerminkan pola belanja groceries online

---

### Visualisasi Data per Tipe Grafik

Berikut adalah query-query terpilih yang divisualisasikan di Metabase, dikelompokkan berdasarkan tipe grafik beserta deskripsi hasil visualisasinya.

---
#### 1. Bar Chart (Vertikal) — Top N Produk

**Query:**
```sql
-- Q8: Top 10 produk paling banyak dipesan
SELECT product_name, total_orders
FROM analytics.orders_top_products
ORDER BY total_orders DESC
LIMIT 10;

-- Q10: Top 10 produk dengan unique users terbanyak
SELECT product_name, unique_users
FROM analytics.orders_top_products
ORDER BY unique_users DESC
LIMIT 10;
```

<!-- Masukkan screenshot Bar Chart Q8 & Q10 di sini -->

Bar chart vertikal dengan jelas memisahkan produk-produk "Best Seller" dari sisanya. Produk seperti Banana dan Bag of Organic Bananas mendominasi peringkat teratas baik dari sisi total orders maupun unique users, menandakan produk ini tidak hanya dibeli dalam volume besar tetapi juga diminati oleh banyak pelanggan berbeda.

---

#### 2. Horizontal Bar Chart — Perbandingan Lebih Banyak Label

**Query:**
```sql
-- Q11: Top 15 produk by total orders
SELECT product_name, total_orders
FROM analytics.orders_top_products
ORDER BY total_orders DESC
LIMIT 15;
```

<!-- Masukkan screenshot Horizontal Bar Chart Q11 di sini -->

Format horizontal memudahkan pembacaan nama produk yang panjang. Visualisasi ini mengonfirmasi bahwa terdapat penurunan volume yang signifikan setelah 5 produk teratas, menunjukkan konsentrasi permintaan pada sejumlah kecil produk unggulan.

---

#### 3. Scatter Plot — Relasi Antar Metrik

**Query:**
```sql
-- Q14: Total orders vs unique users
SELECT product_name, total_orders, unique_users
FROM analytics.orders_top_products;
```

<!-- Masukkan screenshot Scatter Plot Q14 di sini -->

Scatter plot menunjukkan korelasi positif antara total orders dan unique users — produk yang lebih sering dipesan cenderung dipesan oleh lebih banyak pengguna unik. Titik-titik outlier di pojok kanan atas merepresentasikan produk-produk primadona, sementara mayoritas produk bergerombol di area kiri bawah (long tail).

---

#### 4. Line Chart — Distribusi & Tren

**Query:**
```sql
-- Q18: Line chart total orders
SELECT product_name, total_orders
FROM analytics.orders_top_products
ORDER BY total_orders DESC;
```

<!-- Masukkan screenshot Line Chart Q18 di sini -->

Line chart yang diurutkan secara descending memperlihatkan kurva distribusi *power law* (Prinsip Pareto). Kurva menurun dengan tajam dari kiri ke kanan, menegaskan bahwa sebagian kecil produk menyumbang mayoritas besar volume transaksi, sementara ratusan produk lainnya hanya terjual dalam jumlah minimal.

---

#### 5. Pie/Donut Chart — Proporsi per Department

**Query:**
```sql
-- Q22: Proporsi produk per department
SELECT department, COUNT(*)
FROM analytics.orders_top_products
GROUP BY department;

-- Q23: Proporsi total orders per department
SELECT department, SUM(total_orders)
FROM analytics.orders_top_products
GROUP BY department
ORDER BY SUM(total_orders) DESC;
```

<!-- Masukkan screenshot Pie/Donut Chart Q22 & Q23 di sini -->

Pie chart menunjukkan bahwa department `produce` (buah & sayur segar) dan `dairy eggs` mendominasi secara signifikan, baik dari sisi jumlah produk maupun total volume orders. Ini mengindikasikan bahwa platform ini digunakan pelanggan terutama untuk memenuhi kebutuhan bahan makanan pokok harian.

---


### Kesimpulan

Dari keseluruhan rangkaian visualisasi yang telah dibuat, dapat ditarik beberapa kesimpulan :

1. Sebagian kecil produk (terutama dari department `produce` dan `dairy eggs`) menyumbang mayoritas besar volume transaksi. Distribusi *power law* terlihat jelas pada line chart dan area chart.

2. Produk-produk segar dan organik seperti Banana, Organic Baby Spinach, dan Organic Strawberries tidak hanya memiliki total orders tertinggi, tetapi juga menunjukkan rasio reorder yang konsisten tinggi — menandakan bahwa pelanggan secara rutin membeli ulang produk-produk ini.

3. Baik dari sisi jumlah produk, volume orders, maupun unique users, department produk segar (buah & sayur) secara absolut mendominasi seluruh metrik. Ini mencerminkan karakteristik platform sebagai layanan belanja kebutuhan groceries harian.

4. Scatter plot mengonfirmasi bahwa produk dengan total orders tinggi cenderung memiliki unique users yang banyak pula, menunjukkan popularitas yang luas dan bukan hanya pembelian berulang oleh segelintir pelanggan.



