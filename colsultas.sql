SELECT * FROM northwind.train;

describe train;

-- Verificacion de nulos
select count(*)
from train 
where Sales is null or Sales = 0;

select count(*) as total_ordenes
from train;

-- Ventas totales 
select 
sum(Sales) as ventas_totales
from train;

-- Ventas por region
select Region, count(*) as num_ordenes, sum(Sales) as ventas_regionales
from train
group by Region
order by ventas_regionales DESC;

-- Categorias de productos
select Category, count(distinct 'Product ID') as num_productos, sum(sales) as ventas_por_categoria
from train
group by Category
order by ventas_por_categoria desc;

-- CAMBIO DE NOMBRE DE COLUMNA
ALTER TABLE train
change column `Customer Name` Customer_Name VARCHAR(50);

ALTER TABLE train
change column `Sub-Category` Sub_Category VARCHAR(50);

-- Principales clientes
select Customer_Name, sum(Sales) As total_ventas,
count('Order ID') as num_ordenes
from train 
group by Customer_Name
order by total_ventas desc
Limit 10;

-- Prodcutos o Subcategorias mas rentables
select Sub_Category, sum(Sales) as total_sales
from train 
group by Sub_Category
order by total_sales DESC
limit 10;

-- Tendencias por año y region
ALTER TABLE train
change column `Order Date` Order_Date varchar(50);

select year(Order_Date) AS año, Region,
sum(sales) as ventas_anuales, avg(Sales) as ventas_promedio,
count(*) as num_ordernes_anuales
from train
group by año, Region
order by año, ventas_anuales DESC;

-- Anaisis de segmentacion
select Segment, sum(Sales) as total_ventas, avg(Sales) as ventas_promedio,
count(*) as num_ordernes
from train  
group by Segment
order by total_ventas DESC;
