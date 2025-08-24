# Giải thích cấu trúc CSDL: `db_gas_station`

Hệ thống quản lý trạm xăng được thiết kế với 4 bảng chính:  
- `stations` (Trạm xăng)  
- `products` (Hàng hoá)  
- `pumps` (Trụ bơm)  
- `transactions` (Giao dịch)  

---

## 1. Bảng `stations` (Trạm xăng)

**Mục đích:** Quản lý thông tin các trạm xăng.  

**Các cột:**
- `station_id` (PK, int, AUTO_INCREMENT): Mã định danh duy nhất của mỗi trạm.  
- `station_name` (varchar): Tên trạm xăng.  
- `address` (varchar): Địa chỉ trạm.  
- `created_at` (timestamp): Ngày giờ tạo bản ghi.  

**Quan hệ:**
- Một trạm có nhiều **trụ bơm** (`pumps.station_id → stations.station_id`).  
- Một trạm có nhiều **giao dịch** (`transactions.station_id → stations.station_id`).  

---

## 2. Bảng `products` (Hàng hoá)

**Mục đích:** Quản lý các loại xăng, dầu.  

**Các cột:**
- `product_id` (PK, int, AUTO_INCREMENT): Mã sản phẩm duy nhất.  
- `product_name` (varchar): Tên sản phẩm (VD: "Xăng Ron A95-III").  
- `unit` (varchar): Đơn vị tính (VD: "lit").  
- `created_at` (timestamp): Ngày giờ thêm sản phẩm.  
- `product_type` (varchar): Loại hàng hoá (VD: "Xăng", "Dầu").  

**Ràng buộc:**
- Primary Key: `product_id`  
- Unique Index: `product_name` (mỗi sản phẩm chỉ có một tên duy nhất).  

**Quan hệ:**
- Một sản phẩm có thể gắn với nhiều **trụ bơm** (`pumps.product_id → products.product_id`).  
- Một sản phẩm có thể tham gia nhiều **giao dịch** (`transactions.product_id → products.product_id`).  

---

## 3. Bảng `pumps` (Trụ bơm)

**Mục đích:** Quản lý thông tin từng trụ bơm của mỗi trạm.  

**Các cột:**
- `pump_id` (PK, int, AUTO_INCREMENT): Mã trụ bơm duy nhất.  
- `station_id` (FK → stations.station_id): Trụ bơm thuộc trạm nào.  
- `product_id` (FK → products.product_id): Trụ bơm cấp loại hàng hoá nào.  
- `pump_code` (varchar): Mã trụ bơm (VD: "01", "02").  

**Ràng buộc:**
- Primary Key: `pump_id`  
- Unique Index: (`station_id`, `pump_code`) → Đảm bảo trong cùng một trạm, mỗi trụ bơm có mã duy nhất.  

**Quan hệ:**
- Một trụ bơm thuộc 1 trạm duy nhất (`station_id`).  
- Một trụ bơm chỉ bơm 1 loại hàng hoá (`product_id`).  
- Một trụ bơm có thể có nhiều **giao dịch** (`transactions.pump_id`).  

---

## 4. Bảng `transactions` (Giao dịch)

**Mục đích:** Lưu trữ chi tiết các giao dịch bán hàng tại trạm xăng.  

**Các cột:**
- `transaction_id` (PK, bigint, AUTO_INCREMENT): Mã giao dịch duy nhất.  
- `transaction_time` (datetime): Thời gian giao dịch.  
- `station_id` (FK → stations.station_id): Giao dịch thuộc trạm nào.  
- `pump_id` (FK → pumps.pump_id): Giao dịch thực hiện tại trụ bơm nào.  
- `product_id` (FK → products.product_id): Giao dịch liên quan đến loại hàng nào.  
- `quantity_liters` (decimal): Số lít bán ra.  
- `unit_price` (decimal): Đơn giá tại thời điểm giao dịch.  
- `payment_method` (varchar): Phương thức thanh toán (tiền mặt, chuyển khoản).  
- `customer_type` (varchar): Loại khách (khách lẻ, khách hàng doanh nghiệp).  
- `amount` (decimal, generated column): Tổng tiền = `quantity_liters * unit_price`.  

**Ràng buộc & Quan hệ:**
- Primary Key: `transaction_id`  
- Foreign Keys:  
  - `station_id → stations.station_id`  
  - `pump_id, station_id → pumps.pump_id, pumps.station_id`  
  - `pump_id, product_id → pumps.pump_id, pumps.product_id`  
  - `product_id → products.product_id`  

**Ý nghĩa:**  
- Mỗi giao dịch phải gắn với 1 trạm, 1 trụ bơm, 1 loại hàng hoá.  
- Đảm bảo dữ liệu hợp lệ: không thể thêm giao dịch nếu trạm/trụ bơm/sản phẩm không tồn tại.  

---

## Tóm tắt quan hệ giữa các bảng

- `stations (1) — (n) pumps`: Một trạm có nhiều trụ bơm.  
- `products (1) — (n) pumps`: Một loại hàng hoá có thể phân phối bởi nhiều trụ bơm.  
- `stations (1) — (n) transactions`: Một trạm có nhiều giao dịch.  
- `products (1) — (n) transactions`: Một sản phẩm có thể bán trong nhiều giao dịch.  
- `pumps (1) — (n) transactions`: Một trụ bơm có nhiều giao dịch.  

