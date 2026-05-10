use dbproject;
CREATE TABLE UsersLogin (
    User_id INT PRIMARY KEY,
    Email VARCHAR(100) UNIQUE,
    User_Password VARCHAR(100),
    UserRole ENUM('Customer', 'Rider', 'Restaurant', 'Admin')
); 

INSERT INTO UsersLogin (User_id, Email, User_Password, UserRole) VALUES
(1,'ali.khan@gmail.com','pass123','Customer'),
(2,'fatima.ahmed@gmail.com','pass123','Customer'),
(3,'ahsan.malik@gmail.com','pass123','Customer'),
(4,'sana.raza@gmail.com','pass123','Customer'),
(5,'umer.naqvi@gmail.com','pass123','Customer'),
(6,'hira.shah@gmail.com','pass123','Customer'),
(7,'danish.chaudhry@gmail.com','pass123','Customer'),
(8,'zoya.hassan@gmail.com','pass123','Customer'),
(9,'bilal.abbas@gmail.com','pass123','Customer'),
(10,'maria.farooq@gmail.com','pass123','Customer'),
(11,'saad.ali@gmail.com','pass123','Customer'),
(12,'neha.khan@gmail.com','pass123','Customer'),
(13,'fahad.rahman@gmail.com','pass123','Customer'),
(14,'iqra.ahmed@gmail.com','pass123','Customer'),
(15,'tariq.javed@gmail.com','pass123','Customer'),
(16,'rider.a@gmail.com','pass123','Rider'),
(17,'rider.b@gmail.com','pass123','Rider'),
(18,'rider.c@gmail.com','pass123','Rider'),
(19,'rider.d@gmail.com','pass123','Rider'),
(20,'rider.e@gmail.com','pass123','Rider'),
(21,'restaurant.a@gmail.com','pass123','Restaurant'),
(22,'restaurant.b@gmail.com','pass123','Restaurant'),
(23,'restaurant.c@gmail.com','pass123','Restaurant'),
(24,'restaurant.d@gmail.com','pass123','Restaurant'),
(25,'restaurant.e@gmail.com','pass123','Restaurant'),
(26,'admin.a@gmail.com','pass123','Admin'),
(27,'admin.b@gmail.com','pass123','Admin'),
(28,'admin.c@gmail.com','pass123','Admin'),
(29,'admin.d@gmail.com','pass123','Admin'),
(30,'admin.e@gmail.com','pass123','Admin');


create table Customer (
    customer_id       INT PRIMARY KEY,
    costumer_name              VARCHAR(100),
    phone             VARCHAR(20),
    User_id INT,

    address           VARCHAR(255), 
    
	FOREIGN KEY (User_id) REFERENCES UsersLogin(User_id)
);  
INSERT INTO Customer (customer_id, costumer_name, phone, User_id, address) VALUES
(1,'Ali Khan','03001234567',1,'Gulberg, Lahore'),
(2,'Fatima Ahmed','03111234567',2,'DHA, Karachi'),
(3,'Ahsan Malik','03221234567',3,'Johar Town, Lahore'),
(4,'Sana Raza','03331234567',4,'Clifton, Karachi'),
(5,'Umer Naqvi','03441234567',5,'F-7, Islamabad'),
(6,'Hira Shah','03551234567',6,'Gulshan-e-Iqbal, Karachi'),
(7,'Danish Chaudhry','03012345678',7,'Model Town, Lahore'),
(8,'Zoya Hassan','03122345678',8,'Korangi, Karachi'),
(9,'Bilal Abbas','03232345678',9,'Blue Area, Islamabad'),
(10,'Maria Farooq','03342345678',10,'Gulberg, Lahore'),
(11,'Saad Ali','03452345678',11,'DHA, Karachi'),
(12,'Neha Khan','03562345678',12,'Johar Town, Lahore'),
(13,'Fahad Rahman','03013456789',13,'F-6, Islamabad'),
(14,'Iqra Ahmed','03123456789',14,'Clifton, Karachi'),
(15,'Tariq Javed','03234567890',15,'Model Town, Lahore');

create table Restaurant (
    restaurant_id     INT PRIMARY KEY,
    restaurant_name              VARCHAR(100),
    location          VARCHAR(255),
    phone             VARCHAR(20),   
    User_id INT,

    
     FOREIGN KEY (User_id) REFERENCES UsersLogin(User_id)
); 
INSERT INTO Restaurant (restaurant_id, restaurant_name, location, phone, User_id) VALUES
(1,'Karachi Biryani House','Clifton, Karachi','02134567890',21),
(2,'Lahore Chatkhara','Gulberg, Lahore','04234567890',22),
(3,'Islamabad BBQ Lounge','F-7, Islamabad','05134567890',23),
(4,'Multan Tandoor','Cantt, Multan','06134567890',24),
(5,'Peshawar Kabab Corner','University Road, Peshawar','09134567890',25);

 create table FoodItem (
    fooditem_id       INT PRIMARY KEY,
    restaurant_id     INT,
    fooditem_name              VARCHAR(100),
    price             DECIMAL(10,2),
    fooditem_description       VARCHAR(255),
    FOREIGN KEY (restaurant_id) REFERENCES Restaurant(restaurant_id)
); 
INSERT INTO FoodItem (fooditem_id, restaurant_id, fooditem_name, price, fooditem_description) VALUES
(1,1,'Chicken Biryani',12.50,'Spicy chicken biryani'),
(2,1,'Beef Biryani',13.50,'Tender beef biryani'),
(3,1,'Chicken Karahi',14.00,'Traditional chicken karahi'),
(4,1,'Mutton Korma',15.00,'Rich mutton korma'),
(5,1,'Seekh Kabab',8.50,'Grilled seekh kababs'),
(6,2,'Gol Gappa',2.50,'Crispy gol gappas'),
(7,2,'Chaat',3.50,'Tangy chaat'),
(8,2,'Samosa',1.50,'Fried samosa with filling'),
(9,2,'Pakora',1.20,'Onion pakoras'),
(10,2,'Dahi Bhalla',2.00,'Lentil dumplings in yogurt'),
(11,3,'BBQ Chicken','12.00','Smoky BBQ chicken'),
(12,3,'BBQ Ribs','15.50','Tender BBQ ribs'),
(13,3,'Grilled Fish','13.00','Grilled fish with spices'),
(14,3,'Paneer Tikka','10.50','Spicy paneer cubes'),
(15,3,'Tandoori Chicken','12.50','Marinated tandoori chicken'),
(16,4,'Chapli Kabab','9.00','Spicy chapli kababs'),
(17,4,'Beef Karahi','14.50','Hot beef karahi'),
(18,4,'Chicken Karahi','13.50','Traditional chicken karahi'),
(19,4,'Naan','1.00','Freshly baked naan'),
(20,4,'Roghni Naan','1.50','Soft butter naan'),
(21,5,'Kabab Platter','12.00','Mixed kabab platter'),
(22,5,'Peshawari Naan','1.50','Sweetened naan with nuts'),
(23,5,'Mutton Biryani','13.50','Aromatic mutton biryani'),
(24,5,'Chicken Tikka','12.50','Spicy chicken tikka'),
(25,5,'Lassi','2.00','Sweet lassi drink'),
(26,1,'Vegetable Biryani',10.50,'Biryani with mixed vegetables'),
(27,2,'Chana Chaat',2.50,'Spiced chickpea chaat'),
(28,3,'Hummus',3.50,'Creamy hummus'),
(29,4,'Falooda',3.00,'Sweet falooda dessert'),
(30,5,'Shami Kabab',8.50,'Minced meat kabab');

create table Orders (
    order_id          INT PRIMARY KEY,
    customer_id       INT,
    restaurant_id     INT,
    order_date        DATETIME,
    order_status            VARCHAR(20),   -- placed, accepted, preparing, delivered
    total_amount      DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (restaurant_id) REFERENCES Restaurant(restaurant_id)
); 
INSERT INTO Orders (order_id, customer_id, restaurant_id, order_date, order_status, total_amount) VALUES
(1, 1, 1, '2025-11-01 12:00:00', 'delivered', 25.50),
(2, 2, 2, '2025-11-02 13:00:00', 'delivered', 22.00),
(3, 3, 3, '2025-11-03 14:00:00', 'delivered', 30.00),
(4, 4, 4, '2025-11-04 15:00:00', 'delivered', 18.50),
(5, 5, 5, '2025-11-05 16:00:00', 'delivered', 28.00),
(6, 6, 1, '2025-11-06 12:30:00', 'delivered', 20.50),
(7, 7, 2, '2025-11-07 13:30:00', 'delivered', 15.50),
(8, 8, 3, '2025-11-08 14:30:00', 'delivered', 27.00),
(9, 9, 4, '2025-11-09 15:30:00', 'delivered', 18.00),
(10, 10, 5, '2025-11-10 16:30:00', 'delivered', 25.00),
(11, 11, 1, '2025-11-11 12:15:00', 'delivered', 30.50),
(12, 12, 2, '2025-11-12 13:15:00', 'delivered', 21.50),
(13, 13, 3, '2025-11-13 14:15:00', 'delivered', 29.00),
(14, 14, 4, '2025-11-14 15:15:00', 'delivered', 16.50),
(15, 15, 5, '2025-11-15 16:15:00', 'delivered', 24.50),
(16, 1, 1, '2025-11-16 12:45:00', 'delivered', 22.00),
(17, 2, 2, '2025-11-17 13:45:00', 'delivered', 20.50),
(18, 3, 3, '2025-11-18 14:45:00', 'delivered', 28.00),
(19, 4, 4, '2025-11-19 15:45:00', 'delivered', 19.50),
(20, 5, 5, '2025-11-20 16:45:00', 'delivered', 27.50),
(21, 6, 1, '2025-11-21 12:10:00', 'delivered', 23.00),
(22, 7, 2, '2025-11-22 13:10:00', 'delivered', 15.00),
(23, 8, 3, '2025-11-23 14:10:00', 'delivered', 26.50),
(24, 9, 4, '2025-11-24 15:10:00', 'delivered', 18.50),
(25, 10, 5, '2025-11-25 16:10:00', 'delivered', 25.50),
(26, 11, 1, '2025-11-26 12:20:00', 'delivered', 30.00),
(27, 12, 2, '2025-11-27 13:20:00', 'delivered', 21.00),
(28, 13, 3, '2025-11-28 14:20:00', 'delivered', 29.50),
(29, 14, 4, '2025-11-29 15:20:00', 'delivered', 17.50),
(30, 15, 5, '2025-11-30 16:20:00', 'delivered', 24.00);


create table OrderItems (
    orderitem_id      INT PRIMARY KEY,
    order_id          INT,
    fooditem_id       INT,
    quantity          INT,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (fooditem_id) REFERENCES FoodItem(fooditem_id)
);  
INSERT INTO OrderItems (orderitem_id, order_id, fooditem_id, quantity) VALUES
(1,1,1,1),(2,1,26,1),
(3,2,6,2),(4,2,7,1),
(5,3,11,1),(6,3,12,1),
(7,4,16,2),(8,4,19,1),
(9,5,21,1),(10,5,24,1),
(11,6,2,1),(12,6,3,1),
(13,7,8,2),(14,7,27,1),
(15,8,13,1),(16,8,14,1),
(17,9,17,1),(18,9,18,1),
(19,10,23,1),(20,10,25,1),
(21,11,1,2),(22,11,5,1),
(23,12,6,1),(24,12,10,2),
(25,13,12,1),(26,13,15,1),
(27,14,16,1),(28,14,20,1),
(29,15,21,1),(30,15,22,1);

create table Rider (
    rider_id          INT PRIMARY KEY,
    rider_name              VARCHAR(100),
    phone             VARCHAR(20),
    vehicle_number    VARCHAR(50),  
    User_id INT,

    
	FOREIGN KEY (User_id) REFERENCES UsersLogin(User_id)
); 
INSERT INTO Rider (rider_id, rider_name, phone, vehicle_number, User_id) VALUES
(1,'Ali Riaz','03007654321','009',16),
(2,'Bilal Qureshi','03011234567','897',17),
(3,'Fahad Iqbal','03121234567','456',18),
(4,'Danish Malik','03231234567','344',19),
(5,'Omar Shah','03341234567','990',20);

create table RiderTracking (
    track_id          INT PRIMARY KEY,
    order_id          INT,
    rider_id          INT,
    status_update     VARCHAR(100),
    tracking_timestamp         DATETIME,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (rider_id) REFERENCES Rider(rider_id)
); 
INSERT INTO RiderTracking (track_id, order_id, rider_id, status_update, tracking_timestamp) VALUES
(1, 1, 1, 'Picked Up', '2025-11-01 10:00:00'),
(2, 1, 1, 'On the way', '2025-11-01 10:20:00'),
(3, 1, 1, 'Delivered', '2025-11-01 10:40:00'),
(4, 2, 2, 'Picked Up', '2025-11-02 11:00:00'),
(5, 2, 2, 'On the way', '2025-11-02 11:20:00'),
(6, 2, 2, 'Delivered', '2025-11-02 11:40:00'),
(7, 3, 3, 'Picked Up', '2025-11-03 12:00:00'),
(8, 3, 3, 'On the way', '2025-11-03 12:20:00'),
(9, 3, 3, 'Delivered', '2025-11-03 12:40:00'),
(10, 4, 4, 'Picked Up', '2025-11-04 10:30:00'),
(11, 4, 4, 'On the way', '2025-11-04 10:50:00'),
(12, 4, 4, 'Delivered', '2025-11-04 11:10:00'),
(13, 5, 5, 'Picked Up', '2025-11-05 11:00:00'),
(14, 5, 5, 'On the way', '2025-11-05 11:20:00'),
(15, 5, 5, 'Delivered', '2025-11-05 11:40:00'),
(16, 1, 3, 'Picked Up', '2025-11-06 10:15:00'),
(17, 1, 3, 'On the way', '2025-11-06 10:35:00'),
(18, 1, 3, 'Delivered', '2025-11-06 10:55:00'),
(19, 2, 5, 'Picked Up', '2025-11-07 11:10:00'),
(20, 2, 5, 'On the way', '2025-11-07 11:30:00'),
(21, 2, 5, 'Delivered', '2025-11-07 11:50:00'),
(22, 3, 1, 'Picked Up', '2025-11-08 12:05:00'),
(23, 3, 1, 'On the way', '2025-11-08 12:25:00'),
(24, 3, 1, 'Delivered', '2025-11-08 12:45:00'),
(25, 4, 2, 'Picked Up', '2025-11-09 10:20:00'),
(26, 4, 2, 'On the way', '2025-11-09 10:40:00'),
(27, 4, 2, 'Delivered', '2025-11-09 11:00:00'),
(28, 5, 4, 'Picked Up', '2025-11-10 11:15:00'),
(29, 5, 4, 'On the way', '2025-11-10 11:35:00'),
(30, 5, 4, 'Delivered', '2025-11-10 11:55:00');


create table PaymentMethod (
    method_id         INT PRIMARY KEY,
    method_name       VARCHAR(50)   -- Cash, Credit Card, Easypaisa
); 
INSERT INTO PaymentMethod (method_id, method_name) VALUES
(1, 'Cash on Delivery'),
(2, 'Easypaisa'),
(3, 'JazzCash'),
(4, 'Credit/Debit Card');

create table Payment (
    payment_id        INT PRIMARY KEY,
    customer_id       INT,
    order_id          INT,
    method_id         INT,
    amount            DECIMAL(10,2),
    payment_date      DATETIME,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (method_id) REFERENCES PaymentMethod(method_id)
); 
INSERT INTO Payment (payment_id, customer_id, order_id, method_id, amount, payment_date) VALUES
(1, 1, 1, 2, 25.50, '2025-11-01 12:00:00'),
(2, 2, 2, 1, 22.00, '2025-11-02 12:15:00'),
(3, 3, 3, 4, 30.00, '2025-11-03 13:00:00'),
(4, 4, 4, 3, 18.50, '2025-11-04 13:30:00'),
(5, 5, 5, 2, 28.00, '2025-11-05 14:00:00'),
(6, 6, 6, 1, 20.50, '2025-11-06 12:45:00'),
(7, 7, 7, 4, 15.50, '2025-11-07 13:15:00'),
(8, 8, 8, 2, 27.00, '2025-11-08 14:10:00'),
(9, 9, 9, 3, 18.00, '2025-11-09 12:30:00'),
(10, 10, 10, 1, 25.00, '2025-11-10 12:50:00'),
(11, 11, 11, 2, 30.50, '2025-11-11 13:20:00'),
(12, 12, 12, 4, 21.50, '2025-11-12 13:40:00'),
(13, 13, 13, 3, 29.00, '2025-11-13 14:00:00'),
(14, 14, 14, 1, 16.50, '2025-11-14 12:10:00'),
(15, 15, 15, 2, 24.50, '2025-11-15 12:30:00'),
(16, 1, 16, 4, 22.00, '2025-11-16 13:05:00'),
(17, 2, 17, 2, 20.50, '2025-11-17 13:25:00'),
(18, 3, 18, 1, 28.00, '2025-11-18 14:00:00'),
(19, 4, 19, 3, 19.50, '2025-11-19 12:15:00'),
(20, 5, 20, 2, 27.50, '2025-11-20 12:40:00'),
(21, 6, 21, 1, 23.00, '2025-11-21 13:10:00'),
(22, 7, 22, 4, 15.00, '2025-11-22 13:35:00'),
(23, 8, 23, 2, 26.50, '2025-11-23 14:05:00'),
(24, 9, 24, 3, 18.50, '2025-11-24 12:20:00'),
(25, 10, 25, 1, 25.50, '2025-11-25 12:45:00'),
(26, 11, 26, 2, 30.00, '2025-11-26 13:10:00'),
(27, 12, 27, 4, 21.00, '2025-11-27 13:35:00'),
(28, 13, 28, 3, 29.50, '2025-11-28 14:00:00'),
(29, 14, 29, 1, 17.50, '2025-11-29 12:15:00'),
(30, 15, 30, 2, 24.00, '2025-11-30 12:40:00');


create table Review (
    review_id         INT PRIMARY KEY,
    customer_id       INT,
    fooditem_id       INT,
    rating            INT,
    comments          VARCHAR(255),
    review_date       DATETIME,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (fooditem_id) REFERENCES FoodItem(fooditem_id)
);  
INSERT INTO Review (review_id, customer_id, fooditem_id, rating, comments, review_date) VALUES
(1, 1, 1, 5, 'Chicken Biryani is perfectly spiced!', '2025-11-01 12:00:00'),
(2, 2, 2, 4, 'Beef Biryani was tender and flavorful', '2025-11-01 12:30:00'),
(3, 3, 3, 5, 'Chicken Karahi is authentic and delicious', '2025-11-02 13:00:00'),
(4, 4, 4, 4, 'Mutton Korma was rich and tasty', '2025-11-02 13:20:00'),
(5, 5, 5, 5, 'Seekh Kababs were perfectly grilled', '2025-11-03 14:00:00'),
(6, 6, 6, 4, 'Gol Gappa was crispy and tangy', '2025-11-03 14:30:00'),
(7, 7, 7, 5, 'Chaat was tangy and fresh', '2025-11-04 12:15:00'),
(8, 8, 8, 4, 'Samosa filling was amazing', '2025-11-04 12:45:00'),
(9, 9, 9, 3, 'Pakora was okay, could be crispier', '2025-11-05 13:10:00'),
(10, 10, 10, 4, 'Dahi Bhalla was smooth and tasty', '2025-11-05 13:40:00'),
(11, 11, 11, 5, 'BBQ Chicken was smoky and perfect', '2025-11-06 14:00:00'),
(12, 12, 12, 5, 'BBQ Ribs were very tender', '2025-11-06 14:20:00'),
(13, 13, 13, 4, 'Grilled Fish had good flavor', '2025-11-07 12:05:00'),
(14, 14, 14, 5, 'Paneer Tikka was spicy and soft', '2025-11-07 12:35:00'),
(15, 15, 15, 5, 'Tandoori Chicken was perfectly marinated', '2025-11-08 13:00:00'),
(16, 1, 16, 4, 'Chapli Kabab was very tasty', '2025-11-08 13:30:00'),
(17, 2, 17, 5, 'Beef Karahi had a perfect blend of spices', '2025-11-09 14:10:00'),
(18, 3, 18, 4, 'Chicken Karahi was flavorful', '2025-11-09 14:40:00'),
(19, 4, 19, 5, 'Naan was fresh and soft', '2025-11-10 12:20:00'),
(20, 5, 20, 4, 'Roghni Naan was buttery and soft', '2025-11-10 12:50:00'),
(21, 6, 21, 5, 'Kabab Platter had a great variety', '2025-11-11 13:15:00'),
(22, 7, 22, 4, 'Peshawari Naan was sweet and delicious', '2025-11-11 13:45:00'),
(23, 8, 23, 5, 'Mutton Biryani was aromatic and tender', '2025-11-12 14:05:00'),
(24, 9, 24, 4, 'Chicken Tikka was spicy and juicy', '2025-11-12 14:35:00'),
(25, 10, 25, 5, 'Lassi was sweet and refreshing', '2025-11-13 12:10:00'),
(26, 11, 26, 4, 'Vegetable Biryani was flavorful', '2025-11-13 12:40:00'),
(27, 12, 27, 5, 'Chana Chaat was perfectly spiced', '2025-11-14 13:05:00'),
(28, 13, 28, 4, 'Hummus was creamy and smooth', '2025-11-14 13:35:00'),
(29, 14, 29, 5, 'Falooda was sweet and tasty', '2025-11-15 14:00:00'),
(30, 15, 30, 4, 'Shami Kabab was soft and delicious', '2025-11-15 14:30:00');

create table AppAdmin (
    admin_id          INT PRIMARY KEY,
    admin_name        VARCHAR(100), 
    User_id INT,

    
     FOREIGN KEY (User_id) REFERENCES UsersLogin(User_id)
); 
INSERT INTO AppAdmin (admin_id, admin_name, User_id) VALUES
(1, 'Ayesha Khan',   26),
(2, 'Bilal Ahmed',   27),
(3, 'Fatima Ali',   28),
(4, 'Omar Siddiqui',   29),
(5, 'Sara Malik',  30);

create table RiderAssignment (
    assignment_id     INT PRIMARY KEY,
    admin_id          INT,
    order_id          INT,
    rider_id          INT,
    assigned_time     DATETIME,
    FOREIGN KEY (admin_id) REFERENCES AppAdmin(admin_id),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (rider_id) REFERENCES Rider(rider_id)
);  
INSERT INTO RiderAssignment (assignment_id, admin_id, order_id, rider_id, assigned_time) VALUES
(1, 1, 1, 1, '2025-11-01 09:50:00'),
(2, 1, 2, 2, '2025-11-02 10:50:00'),
(3, 2, 3, 3, '2025-11-03 11:50:00'),
(4, 2, 4, 4, '2025-11-04 10:20:00'),
(5, 3, 5, 5, '2025-11-05 10:50:00'),
(6, 3, 6, 1, '2025-11-06 12:05:00'),
(7, 4, 7, 2, '2025-11-07 12:50:00'),
(8, 4, 8, 3, '2025-11-08 12:25:00'),
(9, 5, 9, 4, '2025-11-09 10:55:00'),
(10, 5, 10, 5, '2025-11-10 14:20:00'),
(11, 1, 11, 1, '2025-11-06 10:05:00'),
(12, 1, 12, 2, '2025-11-06 10:35:00'),
(13, 2, 13, 3, '2025-11-07 11:15:00'),
(14, 2, 14, 4, '2025-11-09 10:20:00'),
(15, 3, 15, 5, '2025-11-08 12:20:00'),
(16, 3, 16, 1, '2025-11-08 12:50:00'),
(17, 4, 17, 2, '2025-11-09 13:30:00'),
(18, 4, 18, 3, '2025-11-09 14:00:00'),
(19, 5, 19, 4, '2025-11-10 14:20:00'),
(20, 5, 20, 5, '2025-11-10 14:50:00'),
(21, 1, 21, 1, '2025-11-11 10:05:00'),
(22, 1, 22, 2, '2025-11-11 10:35:00'),
(23, 2, 23, 3, '2025-11-12 11:10:00'),
(24, 2, 24, 4, '2025-11-12 11:40:00'),
(25, 3, 25, 5, '2025-11-13 12:15:00'),
(26, 3, 26, 1, '2025-11-13 12:45:00'),
(27, 4, 27, 2, '2025-11-14 13:20:00'),
(28, 4, 28, 3, '2025-11-14 13:50:00'),
(29, 5, 29, 4, '2025-11-15 14:25:00'),
(30, 5, 30, 5, '2025-11-15 14:55:00');

create table Membership (
    membership_id     INT PRIMARY KEY,
    customer_id       INT UNIQUE,      -- 1 customer = 1 membership
    membership_type   VARCHAR(50),     -- Gold, Silver, Bronze
    start_date        DATETIME,
    expiry_date       DATETIME,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);  
INSERT INTO Membership (membership_id, customer_id, membership_type, start_date, expiry_date) VALUES
(1, 1, 'Gold', '2025-01-01 00:00:00', '2025-12-31 23:59:59'),
(2, 2, 'Silver', '2025-02-01 00:00:00', '2025-08-31 23:59:59'),
(3, 3, 'Bronze', '2025-03-01 00:00:00', '2025-05-31 23:59:59'),
(4, 4, 'Gold', '2025-04-01 00:00:00', '2026-03-31 23:59:59'),
(5, 5, 'Silver', '2025-05-01 00:00:00', '2025-10-31 23:59:59');



create table CustomerService (
    service_id        INT PRIMARY KEY,
    customer_id       INT,
    order_id          INT NULL,        -- optional, if issue is about a specific order
    service_subject           VARCHAR(100),
    servie_description       VARCHAR(255),
    issue_status            VARCHAR(20),     -- open, resolved, pending
    created_at        DATETIME,
    resolved_at       DATETIME NULL,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);  

INSERT INTO CustomerService (service_id, customer_id, order_id, service_subject, servie_description, issue_status, created_at, resolved_at) VALUES
(1, 1, 1, 'Late Delivery', 'Order arrived 30 minutes late', 'Resolved', '2025-11-01 12:30:00', '2025-11-01 13:15:00'),
(2, 2, 2, 'Wrong Item', 'Received wrong food item', 'Resolved', '2025-11-02 14:00:00', '2025-11-02 14:45:00'),
(3, 3, 3, 'Payment Issue', 'Payment did not go through', 'Resolved', '2025-11-03 10:20:00', '2025-11-03 11:00:00'),
(4, 4, 4, 'Food Quality', 'Food was cold on arrival', 'Resolved', '2025-11-04 19:10:00', '2025-11-04 19:50:00'),
(5, 5, 5, 'Missing Item', 'Drink missing from order', 'Resolved', '2025-11-05 13:45:00', '2025-11-05 14:30:00'),
(6, 6, 6, 'Late Delivery', 'Order delayed by 20 minutes', 'Resolved', '2025-11-06 12:00:00', '2025-11-06 12:40:00'),
(7, 7, 7, 'Wrong Item', 'Burger was missing', 'Resolved', '2025-11-07 15:30:00', '2025-11-07 16:10:00'),
(8, 8, 8, 'Payment Issue', 'Charged twice for one order', 'Resolved', '2025-11-08 11:20:00', '2025-11-08 12:00:00'),
(9, 9, 9, 'Food Quality', 'Curry was too spicy', 'Resolved', '2025-11-09 18:00:00', '2025-11-09 18:40:00'),
(10, 10, 10, 'Missing Item', 'Dessert not included', 'Resolved', '2025-11-10 20:15:00', '2025-11-10 20:50:00'),
(11, 11, 11, 'Late Delivery', 'Delivery took longer than expected', 'Resolved', '2025-11-11 12:10:00', '2025-11-11 12:55:00'),
(12, 12, 12, 'Wrong Item', 'Sushi missing in order', 'Resolved', '2025-11-12 14:25:00', '2025-11-12 15:00:00'),
(13, 13, 13, 'Payment Issue', 'Payment confirmation not received', 'Resolved', '2025-11-13 11:50:00', '2025-11-13 12:30:00'),
(14, 14, 14, 'Food Quality', 'Taco was soggy', 'Resolved', '2025-11-14 19:40:00', '2025-11-14 20:10:00'),
(15, 15, 15, 'Missing Item', 'Drink missing', 'Resolved', '2025-11-15 13:10:00', '2025-11-15 13:50:00'),
(16, 1, NULL, 'App Crash', 'App crashes when opening menu', 'Open', '2025-11-16 10:00:00', NULL),
(17, 2, NULL, 'Refund Request', 'Requested refund for canceled order', 'Pending', '2025-11-17 12:15:00', NULL),
(18, 3, 16, 'Late Delivery', 'Order delayed by 15 minutes', 'Resolved', '2025-11-18 13:30:00', '2025-11-18 14:05:00'),
(19, 4, 17, 'Wrong Item', 'Received wrong burger', 'Resolved', '2025-11-19 14:50:00', '2025-11-19 15:20:00'),
(20, 5, 18, 'Payment Issue', 'Payment failed but order placed', 'Resolved', '2025-11-20 16:00:00', '2025-11-20 16:45:00'),
(21, 6, 19, 'Food Quality', 'Food was cold and soggy', 'Resolved', '2025-11-21 18:30:00', '2025-11-21 19:10:00'),
(22, 7, 20, 'Missing Item', 'Extra sauce missing', 'Resolved', '2025-11-22 12:40:00', '2025-11-22 13:15:00'),
(23, 8, NULL, 'Account Issue', 'Unable to login to account', 'Open', '2025-11-23 09:50:00', NULL),
(24, 9, 21, 'Late Delivery', 'Delivery took too long', 'Resolved', '2025-11-24 13:20:00', '2025-11-24 13:55:00'),
(25, 10, 22, 'Wrong Item', 'Pizza missing from order', 'Resolved', '2025-11-25 15:10:00', '2025-11-25 15:50:00'),
(26, 11, 23, 'Payment Issue', 'App charged twice', 'Resolved', '2025-11-26 11:40:00', '2025-11-26 12:15:00'),
(27, 12, 24, 'Food Quality', 'Taco was undercooked', 'Resolved', '2025-11-27 18:25:00', '2025-11-27 19:00:00'),
(28, 13, 25, 'Missing Item', 'Drink not delivered', 'Resolved', '2025-11-28 12:05:00', '2025-11-28 12:45:00'),
(29, 14, NULL, 'App Feedback', 'App interface confusing', 'Pending', '2025-11-29 14:30:00', NULL),
(30, 15, NULL, 'General Inquiry', 'Want to know about membership', 'Open', '2025-11-30 10:20:00', NULL);


-- SQL QUERIES
-- Customers with login information

SELECT 
    c.customer_id,
    c.costumer_name,
    c.phone,
    u.Email,
    u.UserRole
FROM Customer c
JOIN UsersLogin u
ON c.User_id = u.User_id;
-- Order details with customer and restaurant

SELECT
    o.order_id,
    c.costumer_name,
    r.restaurant_name,
    o.order_date,
    o.order_status,
    o.total_amount
FROM Orders o
JOIN Customer c
ON o.customer_id = c.customer_id
JOIN Restaurant r
ON o.restaurant_id = r.restaurant_id;
-- Food items included in each order

SELECT
    o.order_id,
    f.fooditem_name,
    oi.quantity,
    f.price,
    (oi.quantity * f.price) AS TotalPrice
FROM OrderItems oi
JOIN Orders o
ON oi.order_id = o.order_id
JOIN FoodItem f
ON oi.fooditem_id = f.fooditem_id;
-- Payment records with payment methods

SELECT
    c.costumer_name,
    p.order_id,
    pm.method_name,
    p.amount,
    p.payment_date
FROM Payment p
JOIN Customer c
ON p.customer_id = c.customer_id
JOIN PaymentMethod pm
ON p.method_id = pm.method_id;
-- Rider assignment details

SELECT
    ra.assignment_id,
    r.rider_name,
    o.order_id,
    a.admin_name,
    ra.assigned_time
FROM RiderAssignment ra
JOIN Rider r
ON ra.rider_id = r.rider_id
JOIN Orders o
ON ra.order_id = o.order_id
JOIN AppAdmin a
ON ra.admin_id = a.admin_id;

-- Rider tracking updates

SELECT
    rt.order_id,
    r.rider_name,
    rt.status_update,
    rt.tracking_timestamp
FROM RiderTracking rt
JOIN Rider r
ON rt.rider_id = r.rider_id
ORDER BY rt.order_id;

-- Average ratings of food items

SELECT
    f.fooditem_name,
    AVG(rv.rating) AS AverageRating
FROM Review rv
JOIN FoodItem f
ON rv.fooditem_id = f.fooditem_id
GROUP BY f.fooditem_name
ORDER BY AverageRating DESC;

-- Number of orders placed by each customer

SELECT
    c.costumer_name,
    COUNT(o.order_id) AS TotalOrders
FROM Customer c
JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.costumer_name
ORDER BY TotalOrders DESC;

-- Total revenue generated by each restaurant

SELECT
    r.restaurant_name,
    SUM(o.total_amount) AS TotalRevenue
FROM Orders o
JOIN Restaurant r
ON o.restaurant_id = r.restaurant_id
GROUP BY r.restaurant_name
ORDER BY TotalRevenue DESC;

-- Membership details of customers

SELECT
    c.costumer_name,
    m.membership_type,
    m.start_date,
    m.expiry_date
FROM Membership m
JOIN Customer c
ON m.customer_id = c.customer_id;

-- Pending and open customer service issues

SELECT
    c.costumer_name,
    cs.service_subject,
    cs.issue_status,
    cs.created_at
FROM CustomerService cs
JOIN Customer c
ON cs.customer_id = c.customer_id
WHERE cs.issue_status != 'Resolved';

-- Top expensive food items

SELECT
    fooditem_name,
    price
FROM FoodItem
ORDER BY price DESC;

-- Customers living in Lahore

SELECT
    costumer_name,
    address
FROM Customer
WHERE address LIKE '%Lahore%';

-- Orders with amount greater than average order value

SELECT
    order_id,
    total_amount
FROM Orders
WHERE total_amount >
(
    SELECT AVG(total_amount)
    FROM Orders
);

-- View for complete order summary

CREATE VIEW OrderSummary AS
SELECT
    o.order_id,
    c.costumer_name,
    r.restaurant_name,
    o.total_amount,
    o.order_status
FROM Orders o
JOIN Customer c
ON o.customer_id = c.customer_id
JOIN Restaurant r
ON o.restaurant_id = r.restaurant_id;

SELECT * FROM OrderSummary;


-- =========================================
-- END OF DATABASE PROJECT
-- Food Delivery Management System
-- Developed Using MySQL
-- Concepts Used:
-- Joins
-- Relationships
-- Foreign Keys
-- Aggregate Functions
-- Nested Queries
-- Views
-- Group By
-- Order By
-- Database Normalization
-- =========================================


