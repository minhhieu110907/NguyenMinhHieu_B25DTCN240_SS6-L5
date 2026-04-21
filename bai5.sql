CREATE DATABASE INVENTORY_WARNING;
USE INVENTORY_WARNING;

CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    room_name VARCHAR(100) NOT NULL
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    room_id INT,
    booking_date DATE,
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id)
);


INSERT INTO Rooms (room_id, room_name) VALUES
(1, 'Phòng Deluxe'),
(2, 'Phòng Standard'),
(3, 'Phòng VIP'),
(4, 'Phòng Family'),
(5, 'Phòng Single');


INSERT INTO Bookings (room_id, booking_date) VALUES
(1, '2025-01-10'),
(2, '2025-02-15'),
(NULL, '2025-03-01');

SELECT r.room_id, r.room_name
FROM room r
LEFT JOIN Bookings b ON r.room_id = b.room_id
WHERE B.room_id IS NULL;

-- NOT IN + có NULL => điều kiện biến thành UNKNOWN => SQL loại hết => trả về rỗng.