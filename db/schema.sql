-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: mariadb:3306
-- Generation Time: Apr 07, 2026 at 08:02 PM
-- Server version: 11.8.5-MariaDB-ubu2404
-- PHP Version: 8.3.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `teamdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `aircraft`
--

CREATE TABLE `aircraft` (
  `tail_no` varchar(16) NOT NULL,
  `type_code` int(11) NOT NULL,
  `current_airport` char(3) NOT NULL,
  `flight_hours_since_maint` double NOT NULL DEFAULT 0,
  `current_fuel_level` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `aircraft`
--

INSERT INTO `aircraft` (`tail_no`, `type_code`, `current_airport`, `flight_hours_since_maint`, `current_fuel_level`) VALUES
('N00001', 5, 'JFK', 0, 37200),
('N00002', 2, 'JFK', 0, 6875),
('N00003', 2, 'MIA', 0, 6875),
('N00004', 2, 'MCO', 0, 6875),
('N00005', 2, 'LAX', 0, 6875),
('N00006', 2, 'IAH', 0, 6875),
('N00007', 2, 'ORD', 0, 6875),
('N00008', 2, 'ATL', 0, 6875),
('N00009', 2, 'LGA', 0, 6875),
('N00010', 2, 'BOS', 0, 6875),
('N00011', 2, 'EWR', 0, 6875),
('N00012', 2, 'IAD', 0, 6875),
('N00013', 2, 'DCA', 0, 6875),
('N00014', 2, 'CLT', 0, 6875),
('N00015', 2, 'FLL', 0, 6875),
('N00016', 2, 'TPA', 0, 6875),
('N00017', 1, 'BNA', 0, 6875),
('N00018', 1, 'PHX', 0, 6875),
('N00019', 1, 'LAS', 0, 6875),
('N00020', 1, 'SFO', 0, 6875),
('N00021', 1, 'SAN', 0, 6875),
('N00022', 1, 'SEA', 0, 6875),
('N00023', 1, 'MSP', 0, 6875),
('N00024', 1, 'DTW', 0, 6875),
('N00025', 1, 'BWI', 0, 6875),
('N00026', 1, 'PHL', 0, 6875),
('N00027', 1, 'DEN', 0, 6875),
('N00028', 1, 'SLC', 0, 6875),
('N00029', 1, 'ORD', 0, 6875),
('N00030', 1, 'AUS', 0, 6875),
('N00031', 1, 'LAX', 0, 6875),
('N00032', 3, 'HNL', 0, 5760),
('N00033', 3, 'LAX', 0, 5760),
('N00034', 3, 'JFK', 0, 5760),
('N00035', 3, 'JFK', 0, 5760),
('N00036', 3, 'ORD', 0, 5760),
('N00037', 3, 'ATL', 0, 5760),
('N00038', 3, 'BOS', 0, 5760),
('N00039', 3, 'PHX', 0, 5760),
('N00040', 3, 'SFO', 0, 5760),
('N00041', 4, 'CLT', 0, 5820),
('N00042', 4, 'BNA', 0, 5820),
('N00043', 4, 'LAS', 0, 5820),
('N00044', 4, 'LGA', 0, 5820),
('N00045', 4, 'BWI', 0, 5820),
('N00046', 4, 'TPA', 0, 5820),
('N00047', 4, 'MSP', 0, 5820),
('N00048', 4, 'MCO', 0, 5820),
('N00049', 3, 'JFK', 0, 5760),
('N00050', 3, 'LAX', 0, 5760),
('N00051', 3, 'ORD', 0, 5760),
('N00052', 3, 'DFW', 0, 5760),
('N00053', 4, 'JFK', 0, 5820),
('N00054', 4, 'LAX', 0, 5820),
('N00055', 4, 'ORD', 0, 5820),
('N00056', 4, 'DFW', 0, 5820);

-- --------------------------------------------------------

--
-- Table structure for table `aircraft_types`
--

CREATE TABLE `aircraft_types` (
  `type_code` int(11) NOT NULL,
  `manufacturer` varchar(16) NOT NULL,
  `model` varchar(16) NOT NULL,
  `first_class_seats` int(11) NOT NULL,
  `comfort_seats` int(11) NOT NULL,
  `coach_seats` int(11) NOT NULL,
  `max_fuel_capacity` int(11) NOT NULL,
  `fuel_efficiency` double NOT NULL,
  `cruise_mph` int(11) NOT NULL,
  `max_range_miles` int(11) NOT NULL,
  `monthly_lease_usd` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `aircraft_types`
--

INSERT INTO `aircraft_types` (`type_code`, `manufacturer`, `model`, `first_class_seats`, `comfort_seats`, `coach_seats`, `max_fuel_capacity`, `fuel_efficiency`, `cruise_mph`, `max_range_miles`, `monthly_lease_usd`) VALUES
(1, 'boeing', '737-600', 8, 0, 102, 6875, 1040, 518, 3050, 245000),
(2, 'boeing', '737-800', 12, 0, 150, 6875, 850, 518, 2935, 270000),
(3, 'airbus', 'A220-100', 12, 20, 77, 5760, 750, 515, 3450, 192000),
(4, 'airbus', 'A220-300', 12, 43, 75, 5820, 850, 518, 3400, 228000),
(5, 'airbus', 'A350', 30, 24, 200, 37200, 1600, 560, 9320, 300000);

-- --------------------------------------------------------

--
-- Table structure for table `airports`
--

CREATE TABLE `airports` (
  `code` char(3) NOT NULL,
  `name` varchar(128) NOT NULL,
  `lat` double NOT NULL,
  `lon` double NOT NULL,
  `metro_pop_millions` double NOT NULL,
  `is_hub` tinyint(1) NOT NULL DEFAULT 0,
  `gates` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `airports`
--

INSERT INTO `airports` (`code`, `name`, `lat`, `lon`, `metro_pop_millions`, `is_hub`, `gates`) VALUES
('ATL', 'Hartsfield–Jackson Atlanta International', 0.5872, -1.4737, 6577000, 0, 5),
('AUS', 'Austin–Bergstrom International', 0.527, -1.7048, 2400000, 0, 2),
('BNA', 'Nashville International', 0.6306, -1.5129, 2100000, 0, 2),
('BOS', 'Logan International', 0.7394, -1.2394, 4900000, 0, 4),
('BWI', 'Baltimore/Washington International', 0.6839, -1.3385, 2800000, 0, 2),
('CDG', 'Charles de Gaulle Airport', 0.8556, 0.0445, 2100000, 0, 1),
('CLT', 'Charlotte Douglas International', 0.6147, -1.4128, 2750000, 0, 2),
('DCA', 'Ronald Reagan Washington National', 0.6782, -1.3446, 6100000, 0, 5),
('DEN', 'Denver International', 0.6957, -1.8278, 3000000, 0, 3),
('DFW', 'Dallas Fort Worth International', 0.5743, -1.6937, 8344000, 1, 11),
('DTW', 'Detroit Metropolitan', 0.737, -1.4552, 4300000, 0, 4),
('EWR', 'Newark Liberty', 0.7102, -1.2947, 19641000, 0, 5),
('FLL', 'Fort Lauderdale–Hollywood International', 0.4551, -1.399, 6423000, 0, 5),
('HNL', 'Daniel K. Inouye International', 0.3721, -2.7568, 1000000, 0, 1),
('IAD', 'Washington Dulles International', 0.68, -1.352, 6100000, 0, 5),
('IAH', 'George Bush Intercontinental', 0.5234, -1.6644, 7975000, 0, 5),
('JFK', 'John F. Kennedy International', 0.7096, -1.2878, 19641000, 1, 11),
('LAS', 'Harry Reid International', 0.6298, -2.0107, 2300000, 0, 2),
('LAX', 'Los Angeles International', 0.5924, -2.0665, 13298000, 1, 11),
('LGA', 'LaGuardia', 0.7117, -1.2895, 19641000, 0, 5),
('MCO', 'Orlando International', 0.4962, -1.4192, 2700000, 0, 2),
('MIA', 'Miami International', 0.4503, -1.4013, 6423000, 0, 5),
('MSP', 'Minneapolis–Saint Paul International', 0.7835, -1.6274, 3700000, 0, 3),
('ORD', 'O\'Hare International', 0.7326, -1.5349, 9879000, 1, 11),
('PHL', 'Philadelphia International', 0.696, -1.3135, 5800000, 0, 5),
('PHX', 'Phoenix Sky Harbor International', 0.5835, -1.9557, 485000, 0, 4),
('SAN', 'San Diego International', 0.5715, -2.0453, 3300000, 0, 3),
('SEA', 'Seattle–Tacoma International', 0.8282, -2.1354, 3900000, 0, 3),
('SFO', 'San Francisco International', 0.6567, -2.1366, 4400000, 0, 4),
('SLC', 'Salt Lake City International', 0.712, -1.954, 1250000, 0, 1),
('TPA', 'Tampa International', 0.4883, -1.4409, 3300000, 0, 3);

-- --------------------------------------------------------

--
-- Table structure for table `flights`
--

CREATE TABLE `flights` (
  `flight_number` int(11) NOT NULL,
  `pilot_id` int(4) NOT NULL,
  `co_pilot_id` int(4) NOT NULL,
  `flight_date` date NOT NULL,
  `departure_airport` char(3) NOT NULL,
  `arrival_airport` char(3) NOT NULL,
  `tail_no` varchar(16) NOT NULL,
  `scheduled_departure` datetime NOT NULL,
  `actual_departure` datetime NOT NULL,
  `scheduled_arrival` datetime NOT NULL,
  `actual_arrival` datetime NOT NULL,
  `total_seats` int(3) NOT NULL,
  `filled_seats` int(3) NOT NULL,
  `status` int(1) NOT NULL COMMENT '0 on-time; 1 delayed; 2 cancelled'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `passengers`
--

CREATE TABLE `passengers` (
  `passenger_id` int(11) NOT NULL,
  `user_id` int(5) NOT NULL,
  `source_airport` char(3) NOT NULL,
  `dest_airport` char(3) NOT NULL,
  `flight_number` int(4) NOT NULL,
  `schedule_departure` datetime NOT NULL,
  `actual_departure` datetime NOT NULL,
  `schedule_arrival` datetime NOT NULL,
  `actual_arrival` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pilots`
--

CREATE TABLE `pilots` (
  `pilot_id` int(11) NOT NULL,
  `consecutive_flight_hours` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sim_log`
--

CREATE TABLE `sim_log` (
  `event_id` int(11) NOT NULL,
  `event_type` text NOT NULL,
  `flight_number` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_ID` int(11) NOT NULL,
  `username` varchar(16) NOT NULL,
  `password` varchar(16) NOT NULL,
  `user_type` int(1) NOT NULL COMMENT '0 for customer, 1 for administrater, 2 for pilot'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `aircraft`
--
ALTER TABLE `aircraft`
  ADD PRIMARY KEY (`tail_no`),
  ADD KEY `aircraft_ibfk_2` (`current_airport`),
  ADD KEY `type_code` (`type_code`);

--
-- Indexes for table `aircraft_types`
--
ALTER TABLE `aircraft_types`
  ADD PRIMARY KEY (`type_code`);

--
-- Indexes for table `airports`
--
ALTER TABLE `airports`
  ADD PRIMARY KEY (`code`);

--
-- Indexes for table `flights`
--
ALTER TABLE `flights`
  ADD PRIMARY KEY (`flight_number`),
  ADD UNIQUE KEY `pilot_id` (`pilot_id`),
  ADD UNIQUE KEY `co_pilot_id` (`co_pilot_id`),
  ADD KEY `tail_no` (`tail_no`),
  ADD KEY `arrival_airport` (`arrival_airport`),
  ADD KEY `flights_ibfk_3` (`departure_airport`);

--
-- Indexes for table `passengers`
--
ALTER TABLE `passengers`
  ADD PRIMARY KEY (`passenger_id`),
  ADD UNIQUE KEY `source_airport` (`source_airport`),
  ADD UNIQUE KEY `dest_airport` (`dest_airport`),
  ADD UNIQUE KEY `flight_number` (`flight_number`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `pilots`
--
ALTER TABLE `pilots`
  ADD PRIMARY KEY (`pilot_id`);

--
-- Indexes for table `sim_log`
--
ALTER TABLE `sim_log`
  ADD PRIMARY KEY (`event_id`),
  ADD UNIQUE KEY `flight_number` (`flight_number`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_ID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `aircraft`
--
ALTER TABLE `aircraft`
  ADD CONSTRAINT `aircraft_ibfk_2` FOREIGN KEY (`current_airport`) REFERENCES `airports` (`code`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `aircraft_ibfk_3` FOREIGN KEY (`type_code`) REFERENCES `aircraft_types` (`type_code`);

--
-- Constraints for table `flights`
--
ALTER TABLE `flights`
  ADD CONSTRAINT `flights_ibfk_1` FOREIGN KEY (`tail_no`) REFERENCES `aircraft` (`tail_no`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `flights_ibfk_2` FOREIGN KEY (`arrival_airport`) REFERENCES `airports` (`code`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `flights_ibfk_3` FOREIGN KEY (`departure_airport`) REFERENCES `airports` (`code`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `flights_ibfk_4` FOREIGN KEY (`pilot_id`) REFERENCES `pilots` (`pilot_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `flights_ibfk_5` FOREIGN KEY (`co_pilot_id`) REFERENCES `pilots` (`pilot_id`);

--
-- Constraints for table `passengers`
--
ALTER TABLE `passengers`
  ADD CONSTRAINT `passengers_ibfk_1` FOREIGN KEY (`source_airport`) REFERENCES `airports` (`code`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `passengers_ibfk_2` FOREIGN KEY (`dest_airport`) REFERENCES `airports` (`code`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `passengers_ibfk_3` FOREIGN KEY (`flight_number`) REFERENCES `flights` (`flight_number`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `passengers_ibfk_4` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `sim_log`
--
ALTER TABLE `sim_log`
  ADD CONSTRAINT `sim_log_ibfk_1` FOREIGN KEY (`flight_number`) REFERENCES `flights` (`flight_number`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
