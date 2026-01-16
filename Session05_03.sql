create table customers (
	customer_id serial primary key,
	customer_name varchar(100),
	city varchar(100)
);

create table orders (
	order_id int primary key,
	customer_id int,
	order_date date,
	total_price int
);

create table order_items (
	item_id serial primary key,
	order_id int,
	product_id int,
	quantity int,
	price int
);

insert into customers (customer_name, city) values
('Nguyễn Văn A', 'Hà Nội'),
('Nguyễn Thị B', 'Đà Nẵng'),
('Lê Văn C', 'Hồ Chí Minh'),
('Phạm Thị D', 'Hà Nội');

insert into orders (order_id, customer_id, order_date, total_price) values
(101, 1, '2024-12-20', 3000),
(102, 2, '2025-01-05', 1500),
(103, 1, '2025-02-10', 2500),
(104, 3, '2025-02-15', 4000),
(105, 4, '2025-03-01', 800);

insert into order_items (order_id, product_id, quantity, price) values
(101, 1, 2, 1500),
(102, 2, 1, 1500),
(103, 3, 5, 500),
(104, 2, 4, 1000);

-- Hiển thị tổng doanh thu và tổng số đơn hàng của mỗi khách hàng
-- Chỉ hiển thị khách hàng có tổng doanh thu > 2000
select c.customer_name, count(o.order_id) as order_count, sum(oi.price * oi.quantity) as total_revenue
from orders o
join customers c on c.customer_id = o. customer_id
join order_items oi on o.order_id = oi. order_id
group by c.customer_name
having sum(oi.price * oi.quantity) > 2000;

-- Tìm doanh thu trung bình của tất cả khách hàng
-- Sau đó hiển thị những khách hàng có doanh thu lớn hơn mức trung bình đó
select c.customer_name, coalesce(sum(o.total_price),0) as total_revenue
from customers c left join orders o on c.customer_id = o.customer_id
group by c.customer_name
having coalesce(sum(o.total_price),0) > (
select avg(total_revenue) from (
select c.customer_id, coalesce(sum(o.total_price),0) as total_revenue
from customers c left join orders o on c.customer_id = o.customer_id
group by c.customer_id ));

-- Lọc ra thành phố có tổng doanh thu cao nhất (dùng )
select c.city, coalesce(sum(o.total_price),0) as toal_amount
from customers c left join orders o on c.customer_id = o.customer_id
group by c.city
having coalesce(sum(o.total_price),0) = (
select max(total) from (
select c.city, coalesce(sum(o.total_price),0) as total
from customers c left join orders o on c.customer_id = o.customer_id
group by c.city));

-- Hiển thị chi tiết tên khách hàng, tên thành phố, tổng sản phẩm đã mua, tổng chi tiêu
select c.customer_name, c.city, sum(oi.quantity) as total_products, sum(o.total_price) as total_spending
from orders o join customers c on c.customer_id = o.customer_id
join order_items oi on o.order_id = oi.order_id
group by c.customer_name, c.city;