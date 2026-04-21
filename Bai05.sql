USE `session06`;

CREATE TABLE `Rooms`(
	`Room_Id` INT PRIMARY KEY AUTO_INCREMENT,
    `Room_Name` VARCHAR(150) NOT NULL
);

CREATE TABLE `Booking`(
	`Booking_Id` INT PRIMARY KEY AUTO_INCREMENT,
    `Room_Id` INT,
    `Status` VARCHAR(50),
    CONSTRAINT `fk_Room_Booking`
    FOREIGN KEY (`Room_Id`) REFERENCES `Rooms`(`Room_Id`)
);

INSERT INTO Rooms (room_name)
VALUES
('Phòng VIP 1'),
('Phòng VIP 2'),
('Phòng Deluxe 1'),
('Phòng Deluxe 2'),
('Phòng Standard 1'),
('Phòng Standard 2'),
('Phòng Giá Rẻ 1'),
('Phòng Giá Rẻ 2');

INSERT INTO `Booking` (room_id, status)
VALUES
(1, 'COMPLETED'),
(1, 'COMPLETED'),
(2, 'CANCELLED'),
(2, 'COMPLETED'),
(3, 'COMPLETED'),
(3, 'CANCELLED'),
(4, 'COMPLETED'),
(4, 'COMPLETED'),
(5, 'CANCELLED'),
(NULL, 'COMPLETED');

--  QUERY SAI 
SELECT *
FROM `Rooms`
WHERE `room_id` NOT IN (
    SELECT `room_id` FROM `Booking`
);

-- PHẦN LỖI KHI MÌNH CHỌN NHỮNG THỨ KHÔNG PHẢI THUỘC TRONG BOOKING NHƯNG
-- VÌ Ở PHẦN BOOKING CÓ MỘT PHÒNG LÀ NULL MÀ 
-- HỆ THỐNG SQL SẼ KHÔNG NHẬN ĐƯỢC SỐ NULL (CÁI GÌ != NULL = UNKNOWN)

-- KẾT QUẢ TRẢ VỀ SẼ LÀ KHÔNG CÓ DÒNG NÀO XUẤT HIỆN VÌ CÓ NHỮNG ĐIỀU KIỆN LÀ UNKNOWN
-- SỬ LÝ DÙNG LEFT JOIN

SELECT *
FROM `rooms` R
LEFT JOIN `booking` B ON B. `Room_Id` = R. `Room_Id`
WHERE B.`Room_Id` IS NULL;

-- CÁCH 2: NẾU TỒN TẠI CÁCH NÀY SỬ DỤNG CHECK TỪNG PHÒNG TRONG BẢNG ROOMS NẾU
-- CHECK  TỒN TẠI BẰNG CÁCH TÌM 1 BẢN GHI TỪ BẢNG BOOKING XEM CÓ ID PHÒNG CÓ Ở TRONG NÀY KHÔNG
-- NẾU CÓ TỨC LÀ NOT EXISTS (CÓ TỒN TẠI) = SAI =>  BỊ LOẠI BỎ
-- NẾU KHÔNG CÓ TỨC LÀ NOT EXISTS (KHÔNG TỒN TẠI) = ĐÚNG => SẼ GIỮ LẠI
-- =>  TỪ ĐÓ LỌC ĐƯỢC NHỮNG PHÒNG CÓ Ở BẢNG ROOMS NHƯNG KHÔNG CÓ Ở TRONG BẢNG BOOKING

SELECT *
FROM `rooms` R
WHERE NOT EXISTS(
	SELECT 1
    FROM `booking` B
    WHERE B.`Room_Id` = R. `Room_Id`
);