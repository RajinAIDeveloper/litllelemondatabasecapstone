CREATE DATABASE IF NOT EXISTS little_lemon;
USE little_lemon;

DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Bookings;
DROP TABLE IF EXISTS Menus;
DROP TABLE IF EXISTS Customers;

CREATE TABLE Customers (
    CustomerID VARCHAR(20) PRIMARY KEY,
    CustomerName VARCHAR(255) NOT NULL,
    City VARCHAR(120),
    Country VARCHAR(120),
    PostalCode VARCHAR(40),
    CountryCode VARCHAR(10),
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE Menus (
    MenuID INT AUTO_INCREMENT PRIMARY KEY,
    CourseName VARCHAR(120) NOT NULL,
    CuisineName VARCHAR(120) NOT NULL,
    StarterName VARCHAR(120),
    DessertName VARCHAR(120),
    Drink VARCHAR(120),
    Sides VARCHAR(120),
    UNIQUE KEY uq_menu_combo (
        CourseName,
        CuisineName,
        StarterName,
        DessertName,
        Drink,
        Sides
    )
);

CREATE TABLE Orders (
    OrderID VARCHAR(20) PRIMARY KEY,
    OrderDate DATE NOT NULL,
    DeliveryDate DATE,
    CustomerID VARCHAR(20) NOT NULL,
    MenuID INT NOT NULL,
    Cost DECIMAL(12, 2) NOT NULL,
    Sales DECIMAL(12, 3) NOT NULL,
    Quantity INT NOT NULL,
    Discount DECIMAL(10, 2) DEFAULT 0.00,
    DeliveryCost DECIMAL(10, 2) DEFAULT 0.00,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_orders_customer FOREIGN KEY (CustomerID)
        REFERENCES Customers (CustomerID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_orders_menu FOREIGN KEY (MenuID)
        REFERENCES Menus (MenuID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Bookings (
    BookingID INT PRIMARY KEY,
    CustomerID VARCHAR(20) NOT NULL,
    TableNo INT NOT NULL,
    BookingDate DATE NOT NULL,
    BookingStatus ENUM('CONFIRMED', 'CANCELLED') DEFAULT 'CONFIRMED',
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uq_booking_slot (BookingDate, TableNo),
    CONSTRAINT fk_bookings_customer FOREIGN KEY (CustomerID)
        REFERENCES Customers (CustomerID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

DROP PROCEDURE IF EXISTS GetMaxQuantity;
DROP PROCEDURE IF EXISTS ManageBooking;
DROP PROCEDURE IF EXISTS UpdateBooking;
DROP PROCEDURE IF EXISTS AddBooking;
DROP PROCEDURE IF EXISTS CancelBooking;

DELIMITER $$

CREATE PROCEDURE GetMaxQuantity()
BEGIN
    SELECT COALESCE(MAX(Quantity), 0) AS MaxQuantity
    FROM Orders;
END $$

CREATE PROCEDURE AddBooking(
    IN p_BookingID INT,
    IN p_CustomerID VARCHAR(20),
    IN p_BookingDate DATE,
    IN p_TableNo INT
)
BEGIN
    INSERT INTO Bookings (BookingID, CustomerID, BookingDate, TableNo, BookingStatus)
    VALUES (p_BookingID, p_CustomerID, p_BookingDate, p_TableNo, 'CONFIRMED');

    SELECT CONCAT('Booking ', p_BookingID, ' added successfully.') AS BookingStatus;
END $$

CREATE PROCEDURE UpdateBooking(
    IN p_BookingID INT,
    IN p_BookingDate DATE
)
BEGIN
    UPDATE Bookings
    SET BookingDate = p_BookingDate
    WHERE BookingID = p_BookingID;

    IF ROW_COUNT() = 0 THEN
        SELECT CONCAT('Booking ', p_BookingID, ' was not found.') AS BookingStatus;
    ELSE
        SELECT CONCAT('Booking ', p_BookingID, ' updated successfully.') AS BookingStatus;
    END IF;
END $$

CREATE PROCEDURE CancelBooking(
    IN p_BookingID INT
)
BEGIN
    DELETE FROM Bookings
    WHERE BookingID = p_BookingID;

    IF ROW_COUNT() = 0 THEN
        SELECT CONCAT('Booking ', p_BookingID, ' was not found.') AS BookingStatus;
    ELSE
        SELECT CONCAT('Booking ', p_BookingID, ' cancelled successfully.') AS BookingStatus;
    END IF;
END $$

CREATE PROCEDURE ManageBooking(
    IN p_BookingID INT,
    IN p_CustomerID VARCHAR(20),
    IN p_BookingDate DATE,
    IN p_TableNo INT
)
BEGIN
    DECLARE booking_exists INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Booking failed. Transaction rolled back.' AS BookingStatus;
    END;

    START TRANSACTION;

    SELECT COUNT(*)
    INTO booking_exists
    FROM Bookings
    WHERE BookingDate = p_BookingDate
      AND TableNo = p_TableNo
      AND BookingStatus = 'CONFIRMED';

    IF booking_exists > 0 THEN
        ROLLBACK;
        SELECT CONCAT('Table ', p_TableNo, ' is already booked. Booking cancelled.') AS BookingStatus;
    ELSE
        INSERT INTO Bookings (BookingID, CustomerID, BookingDate, TableNo, BookingStatus)
        VALUES (p_BookingID, p_CustomerID, p_BookingDate, p_TableNo, 'CONFIRMED');
        COMMIT;
        SELECT CONCAT('Booking ', p_BookingID, ' confirmed for table ', p_TableNo, '.') AS BookingStatus;
    END IF;
END $$

DELIMITER ;
