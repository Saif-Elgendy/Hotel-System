-- Table: Hotel
CREATE TABLE Hotel (
    ID_Hotel INT PRIMARY KEY,
    Name VARCHAR(100),
    Location VARCHAR(255),
    Contact_Info VARCHAR(100),
    Capacity INT
);

-- Table: Customer
CREATE TABLE Customer (
    Customer_ID INT PRIMARY KEY,
    Name VARCHAR(100),
    Phone_Number VARCHAR(20),
    Email VARCHAR(100),
    Address VARCHAR(255)
);

-- Table: Room
CREATE TABLE Room (
    Rooms_ID INT PRIMARY KEY,
    Rooms_Number INT,
    Hotel_ID INT,
    Capacity INT,
    FOREIGN KEY (Hotel_ID) REFERENCES Hotel(ID_Hotel)
);

-- Table: Staff
CREATE TABLE Staff (
    Staff_ID INT PRIMARY KEY,
    Hotel_ID INT,
    Name VARCHAR(100),
    Phone_Number VARCHAR(20),
    Role VARCHAR(50),
    FOREIGN KEY (Hotel_ID) REFERENCES Hotel(ID_Hotel)
);

-- Table: Reservation
CREATE TABLE Reservation (
    Reservation_ID INT PRIMARY KEY,
    Customer_ID INT,
    Hotel_ID INT,
    Data DATE,
    Time TIME,
    Number_of_Guests INT,
    Status VARCHAR(20) CHECK (Status IN ('Pending', 'Confirmed', 'Canceled')),
    FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID),
    FOREIGN KEY (Hotel_ID) REFERENCES Hotel(ID_Hotel)
);
-- ≈œŒ«· «·»Ì«‰«  ›Ì ÃœÊ· Hotel
INSERT INTO Hotel (ID_Hotel, Name, Location, Contact_Info, Capacity) VALUES
(1, 'Grand Hotel', 'Cairo, Egypt', '+20-123456789', 500),
(2, 'Sea View Resort', 'Alexandria, Egypt', '+20-987654321', 300);

-- ≈œŒ«· «·»Ì«‰«  ›Ì ÃœÊ· Customer
INSERT INTO Customer (Customer_ID, Name, Phone_Number, Email, Address) VALUES
(101, 'Ahmed Ali', '+20-555111222', 'ahmed@gmail.com', '12 Street, Cairo'),
(102, 'Sara Mostafa', '+20-555333444', 'sara@gmail.com', '45 Road, Alexandria');

-- ≈œŒ«· «·»Ì«‰«  ›Ì ÃœÊ· Room
INSERT INTO Room (Rooms_ID, Rooms_Number, Hotel_ID, Capacity) VALUES
(1, 101, 1, 2),
(2, 102, 1, 3),
(3, 201, 2, 4);

-- ≈œŒ«· «·»Ì«‰«  ›Ì ÃœÊ· Staff
INSERT INTO Staff (Staff_ID, Hotel_ID, Name, Phone_Number, Role) VALUES
(201, 1, 'Ali Hassan', '+20-444555666', 'Manager'),
(202, 2, 'Mona Samir', '+20-666777888', 'Waiter');

-- ≈œŒ«· «·»Ì«‰«  ›Ì ÃœÊ· Reservation
INSERT INTO Reservation (Reservation_ID, Customer_ID, Hotel_ID, Data, Time, Number_of_Guests, Status) VALUES
(1001, 101, 1, '2024-06-20', '12:00:00', 2, 'Confirmed'),
(1002, 102, 2, '2024-06-22', '15:00:00', 4, 'Pending');
SELECT * FROM Hotel;
SELECT * FROM Customer;
SELECT * FROM Room;
SELECT * FROM Staff;
SELECT * FROM Reservation;
