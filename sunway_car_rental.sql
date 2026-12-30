-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Jun 21, 2026 at 03:52 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sunway_car_rental`
--

-- --------------------------------------------------------

--
-- Table structure for table `Car`
--

CREATE TABLE `Car` (
  `CarRegNo` varchar(10) NOT NULL,
  `CarType` enum('Compact','Sedan','SUV','Luxury') NOT NULL,
  `RatePerHour` decimal(5,2) NOT NULL,
  `TotalDistance` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Car`
--

INSERT INTO `Car` (`CarRegNo`, `CarType`, `RatePerHour`, `TotalDistance`) VALUES
('CMP001', 'Compact', 20.00, 12500),
('CMP002', 'Compact', 20.00, 9800),
('LUX001', 'Luxury', 80.00, 5400),
('SDN001', 'Sedan', 35.00, 22500),
('SDN002', 'Sedan', 35.00, 18700),
('SDN003', 'Sedan', 35.00, 31000),
('SDN004', 'Sedan', 35.00, 14200),
('SDN005', 'Sedan', 35.00, 26900),
('SUV001', 'SUV', 50.00, 8900),
('SUV002', 'SUV', 50.00, 11200);

-- --------------------------------------------------------

--
-- Table structure for table `Certification`
--

CREATE TABLE `Certification` (
  `EmployeeNo` int(11) NOT NULL,
  `VehicleType` varchar(20) NOT NULL,
  `DrivingHours` int(11) NOT NULL,
  `CertReviewDate` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Certification`
--

INSERT INTO `Certification` (`EmployeeNo`, `VehicleType`, `DrivingHours`, `CertReviewDate`) VALUES
(1, 'Compact', 120, '2024-08-15'),
(1, 'Sedan', 85, '2024-11-20'),
(2, 'Luxury', 95, '2025-03-01'),
(2, 'SUV', 200, '2025-02-10'),
(3, 'Sedan', 140, '2024-12-05'),
(3, 'SUV', 170, '2025-01-20'),
(4, 'Compact', 60, '2025-01-15'),
(4, 'Sedan', 110, '2025-04-22'),
(4, 'SUV', 150, '2025-05-10');

-- --------------------------------------------------------

--
-- Table structure for table `Customer`
--

CREATE TABLE `Customer` (
  `CustomerID` int(11) NOT NULL,
  `CustomerName` varchar(100) NOT NULL,
  `CustomerContact` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Customer`
--

INSERT INTO `Customer` (`CustomerID`, `CustomerName`, `CustomerContact`) VALUES
(1, 'Ahmad Faiz Bin Omar', '012-3456789'),
(2, 'Siti Nurhaliza Binti Kassim', '016-9876543'),
(3, 'Tan Wei Ming', '018-2233445'),
(4, 'Kumaresan A/L Rajoo', '019-5566778'),
(5, 'Jessica Wong Li Ling', '011-3344556'),
(6, 'Mohd Ridzuan Bin Abdullah', '013-6677889');

-- --------------------------------------------------------

--
-- Table structure for table `Employee`
--

CREATE TABLE `Employee` (
  `EmployeeNo` int(11) NOT NULL,
  `EmployeeName` varchar(100) NOT NULL,
  `EmployeeAddress` text DEFAULT NULL,
  `EmployeeContact` varchar(15) NOT NULL,
  `JobPosition` enum('Driver','Mechanic','Customer Service','Office Admin') NOT NULL,
  `Salary` decimal(8,2) NOT NULL,
  `NextOfKin` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Employee`
--

INSERT INTO `Employee` (`EmployeeNo`, `EmployeeName`, `EmployeeAddress`, `EmployeeContact`, `JobPosition`, `Salary`, `NextOfKin`) VALUES
(1, 'Ravichandran A/L Subramaniam', '12, Jalan SS2/72, PJ', '012-9988776', 'Driver', 2800.00, 'Saraswathy (Spouse)'),
(2, 'Lee Chee Soon', '45, Jalan PJS 1/20, Sunway', '014-5566778', 'Driver', 3000.00, 'Lee Mei Ling (Daughter)'),
(3, 'Nur Aisyah Binti Zainal', '78, Apartment Mentari, KL', '017-8899001', 'Driver', 2950.00, 'Zainal Bin Ahmad (Father)'),
(4, 'Muhammad Hafiz Bin Rosli', '23, Taman Subang Perdana', '011-2233445', 'Driver', 3100.00, 'Rosli Bin Hassan (Father)'),
(5, 'Thivya A/P Murali', '5-12, Pangsapuri Sri Kelana', '019-4455667', 'Mechanic', 3200.00, 'Murali (Father)'),
(6, 'Eddy Lim Kok Weng', '88, Jalan SS15/4B, Subang', '016-7788990', 'Mechanic', 3400.00, 'Lim Ah Kow (Father)'),
(7, 'Shamsul Bin Baharuddin', '102, Taman Desa Mentari', '013-4567890', 'Mechanic', 3300.00, 'Baharuddin (Father)'),
(8, 'Christina Tan Mei Mei', '34, Jalan 1/149, Sri Petaling', '012-3344556', 'Customer Service', 2600.00, 'Tan Seng Huat (Father)'),
(9, 'Mageswary A/P Krishnan', '67, Taman Maluri, Cheras', '018-7766554', 'Customer Service', 2700.00, 'Krishnan (Spouse)'),
(10, 'Lim Choon Seng', '29, Jalan Kuchai Lama', '019-9988776', 'Office Admin', 4000.00, 'Sophie Gan (Mother)');

-- --------------------------------------------------------

--
-- Table structure for table `RentalBooking`
--

CREATE TABLE `RentalBooking` (
  `BookingID` int(11) NOT NULL,
  `CustomerID` int(11) NOT NULL,
  `CarRegNo` varchar(10) NOT NULL,
  `EmployeeNo` int(11) DEFAULT NULL,
  `PickupLocation` varchar(200) NOT NULL,
  `EstPickupTime` datetime NOT NULL,
  `EstReturnTime` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `RentalBooking`
--

INSERT INTO `RentalBooking` (`BookingID`, `CustomerID`, `CarRegNo`, `EmployeeNo`, `PickupLocation`, `EstPickupTime`, `EstReturnTime`) VALUES
(1, 1, 'CMP001', 1, 'Sunway Pyramid', '2026-05-01 09:00:00', '2026-05-01 15:00:00'),
(2, 2, 'SDN003', 2, 'KLIA Terminal 1', '2026-05-02 08:30:00', '2026-05-02 18:00:00'),
(3, 3, 'SUV002', 3, 'Petaling Jaya', '2026-05-03 10:00:00', '2026-05-03 14:30:00'),
(4, 4, 'LUX001', 4, 'Bukit Bintang', '2026-05-05 12:00:00', '2026-05-05 20:00:00'),
(5, 1, 'SDN001', NULL, 'Sunway University', '2026-05-07 07:00:00', '2026-05-07 13:00:00'),
(6, 5, 'CMP002', 2, 'Mid Valley Megamall', '2026-05-07 14:00:00', '2026-05-07 18:30:00'),
(7, 6, 'SUV001', 3, 'Genting Highlands', '2026-05-10 09:00:00', '2026-05-10 17:00:00'),
(8, 2, 'SDN004', NULL, 'IOI Puchong', '2026-05-12 11:00:00', '2026-05-12 15:00:00'),
(9, 3, 'CMP001', 1, 'Sunway Lagoon', '2026-05-15 08:00:00', '2026-05-15 12:00:00'),
(10, 5, 'LUX001', 4, 'KLCC', '2026-05-18 16:00:00', '2026-05-18 22:00:00'),
(11, 1, 'SDN005', 1, 'Putrajaya Sentral', '2026-05-20 08:00:00', '2026-05-20 12:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `RentalTrip`
--

CREATE TABLE `RentalTrip` (
  `TripID` int(11) NOT NULL,
  `BookingID` int(11) NOT NULL,
  `ActualPickupTime` datetime NOT NULL,
  `ActualReturnTime` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `RentalTrip`
--

INSERT INTO `RentalTrip` (`TripID`, `BookingID`, `ActualPickupTime`, `ActualReturnTime`) VALUES
(1, 1, '2026-05-01 09:10:00', '2026-05-01 15:05:00'),
(2, 2, '2026-05-02 08:45:00', '2026-05-02 17:55:00'),
(3, 3, '2026-05-03 10:05:00', '2026-05-03 14:20:00'),
(4, 4, '2026-05-05 12:15:00', '2026-05-05 20:10:00'),
(5, 5, '2026-05-07 07:20:00', '2026-05-07 13:00:00'),
(6, 6, '2026-05-07 14:15:00', '2026-05-07 18:40:00'),
(7, 7, '2026-05-10 09:30:00', '2026-05-10 17:15:00'),
(8, 8, '2026-05-12 11:10:00', '2026-05-12 14:50:00'),
(9, 9, '2026-05-15 08:05:00', '2026-05-15 11:55:00'),
(10, 1, '2026-05-01 16:00:00', '2026-05-01 19:30:00'),
(11, 3, '2026-05-03 19:00:00', '2026-05-03 21:45:00'),
(12, 10, '2026-05-18 16:20:00', '2026-05-18 21:50:00'),
(13, 11, '2026-05-20 08:15:00', '2026-05-20 11:50:00');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `Car`
--
ALTER TABLE `Car`
  ADD PRIMARY KEY (`CarRegNo`);

--
-- Indexes for table `Certification`
--
ALTER TABLE `Certification`
  ADD PRIMARY KEY (`EmployeeNo`,`VehicleType`);

--
-- Indexes for table `Customer`
--
ALTER TABLE `Customer`
  ADD PRIMARY KEY (`CustomerID`);

--
-- Indexes for table `Employee`
--
ALTER TABLE `Employee`
  ADD PRIMARY KEY (`EmployeeNo`);

--
-- Indexes for table `RentalBooking`
--
ALTER TABLE `RentalBooking`
  ADD PRIMARY KEY (`BookingID`),
  ADD KEY `CustomerID` (`CustomerID`),
  ADD KEY `CarRegNo` (`CarRegNo`),
  ADD KEY `EmployeeNo` (`EmployeeNo`);

--
-- Indexes for table `RentalTrip`
--
ALTER TABLE `RentalTrip`
  ADD PRIMARY KEY (`TripID`),
  ADD KEY `BookingID` (`BookingID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `Customer`
--
ALTER TABLE `Customer`
  MODIFY `CustomerID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `Employee`
--
ALTER TABLE `Employee`
  MODIFY `EmployeeNo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `RentalBooking`
--
ALTER TABLE `RentalBooking`
  MODIFY `BookingID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `RentalTrip`
--
ALTER TABLE `RentalTrip`
  MODIFY `TripID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `Certification`
--
ALTER TABLE `Certification`
  ADD CONSTRAINT `certification_ibfk_1` FOREIGN KEY (`EmployeeNo`) REFERENCES `Employee` (`EmployeeNo`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `RentalBooking`
--
ALTER TABLE `RentalBooking`
  ADD CONSTRAINT `rentalbooking_ibfk_1` FOREIGN KEY (`CustomerID`) REFERENCES `Customer` (`CustomerID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `rentalbooking_ibfk_2` FOREIGN KEY (`CarRegNo`) REFERENCES `Car` (`CarRegNo`) ON UPDATE CASCADE,
  ADD CONSTRAINT `rentalbooking_ibfk_3` FOREIGN KEY (`EmployeeNo`) REFERENCES `Employee` (`EmployeeNo`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `RentalTrip`
--
ALTER TABLE `RentalTrip`
  ADD CONSTRAINT `rentaltrip_ibfk_1` FOREIGN KEY (`BookingID`) REFERENCES `RentalBooking` (`BookingID`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
