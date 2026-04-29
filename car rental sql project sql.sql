create database car;
use car;


#customer
CREATE TABLE Customers (customer_id INT PRIMARY KEY,name VARCHAR(50),phone VARCHAR(15),city VARCHAR(50));
INSERT INTO Customers VALUES
(1, 'Mohan', '9876543210', 'Bangalore'),
(2, 'Arun', '9123456780', 'Mumbai'),
(3, 'Kutty', '9988776655', 'Hyderabad');
select * from customers;



#cars
CREATE TABLE Cars (car_id INT PRIMARY KEY,model VARCHAR(50),brand VARCHAR(50),price_per_day DECIMAL(10,2),
available BOOLEAN);
INSERT INTO Cars VALUES
(101, 'Virtus Gt', 'Volkswagan', 3500.00, TRUE),
(102, 'i20', 'Hyundai', 1800.00, TRUE),
(103, 'City', 'Honda', 2500.00, FALSE);
select * from Cars;



#Rental
CREATE TABLE Rentals (rental_id INT auto_increment PRIMARY KEY,customer_id INT,car_id INT,rent_date DATE,return_date DATE,
FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),FOREIGN KEY (car_id) REFERENCES Cars(car_id));
INSERT INTO Rentals VALUES
(1, 1, 101, '2026-03-10', '2026-03-12'),
(2, 2, 102, '2026-03-11', '2026-03-13'),
(3, 3, 103, '2026-03-12', '2026-03-15'),
select * from rentals;




#Find total rentals per customers:
SELECT customer_id, COUNT(*) AS total_rentals FROM Rentals GROUP BY customer_id;



#find expensive cars>2000 per day:
select * from Cars where price_per_day>2000;



#update care availability:
UPDATE Cars SET available = TRUE where car_id = 103;
select * from Cars;



#delete customer:
delete from Rentals where customer_id =3;
delete from Customers where customer_id = 3;
select * from Customers;



#update customer:
insert into Customers values (3,'Kutty','9988776655','Hyderabad');
insert into Rentals values(3,3,103,'2026-03-12','2026-03-15');
select * from Customers;
select * from Rentals;



#total rentals cars:
select count(*) from rentals;

select * from rentals order by return_date;