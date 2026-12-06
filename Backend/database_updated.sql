-- Updated Database Schema with Room Types
-- Database: hotel_management

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

--
-- Database: `hotel_management`
--
CREATE DATABASE IF NOT EXISTS `hotel_management` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `hotel_management`;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('customer','admin','employee') DEFAULT 'customer',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `password_hash`, `role`) VALUES
(1, 'Admin User', 'admin@amanhotel.com', '1234567890', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin'); -- Password: password

-- --------------------------------------------------------

--
-- Table structure for table `room_types`
--

CREATE TABLE `room_types` (
  `type_id` int(11) NOT NULL,
  `type_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `price_per_night` decimal(10,2) NOT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `amenities` text DEFAULT NULL,
  `max_occupancy` int(11) DEFAULT 2,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `room_types`
--

INSERT INTO `room_types` (`type_id`, `type_name`, `description`, `price_per_night`, `image_url`, `amenities`, `max_occupancy`) VALUES
(1, 'Single', 'Cozy single room with a garden view.', 100.00, NULL, 'Free WiFi, Air Conditioning, TV, Mini Bar', 1),
(2, 'Double', 'Spacious double room perfect for couples.', 150.00, NULL, 'Free WiFi, Air Conditioning, TV, Mini Bar, King Size Bed', 2),
(3, 'Suite', 'Luxury suite with a private balcony and jacuzzi.', 300.00, NULL, 'Free WiFi, Air Conditioning, TV, Mini Bar, Jacuzzi, Balcony, Living Room', 4),
(4, 'Deluxe', 'Modern deluxe room with city view.', 200.00, NULL, 'Free WiFi, Air Conditioning, TV, Mini Bar, City View, Work Desk', 3);

-- --------------------------------------------------------

--
-- Table structure for table `rooms`
--

CREATE TABLE `rooms` (
  `room_id` int(11) NOT NULL,
  `room_number` varchar(10) NOT NULL,
  `room_type_id` int(11) NOT NULL,
  `status` enum('available','booked','maintenance') DEFAULT 'available',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `rooms`
--

INSERT INTO `rooms` (`room_id`, `room_number`, `room_type_id`, `status`) VALUES
(1, '101', 1, 'available'),
(2, '102', 2, 'available'),
(3, '201', 3, 'available'),
(4, '202', 4, 'available');

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `room_id` int(11) NOT NULL,
  `check_in` date NOT NULL,
  `check_out` date NOT NULL,
  `nights` int(11) NOT NULL,
  `base_price` decimal(10,2) NOT NULL,
  `discount_rate` decimal(5,2) DEFAULT 0.00,
  `final_price` decimal(10,2) NOT NULL,
  `status` enum('pending','confirmed','cancelled','completed') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `event_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `start_time` datetime NOT NULL,
  `end_time` datetime DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `organizer_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`event_id`, `title`, `description`, `start_time`, `location`, `organizer_id`) VALUES
(1, 'Gala Dinner', 'An exclusive evening of fine dining and music.', '2025-12-25 19:00:00', 'Grand Ballroom', 1),
(2, 'New Year Party', 'Celebrate the new year with us!', '2025-12-31 22:00:00', 'Rooftop Lounge', 1);

-- --------------------------------------------------------

--
-- Indexes for dumped tables
--

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `room_types`
--
ALTER TABLE `room_types`
  ADD PRIMARY KEY (`type_id`),
  ADD UNIQUE KEY `type_name` (`type_name`);

--
-- Indexes for table `rooms`
--
ALTER TABLE `rooms`
  ADD PRIMARY KEY (`room_id`),
  ADD UNIQUE KEY `room_number` (`room_number`),
  ADD KEY `fk_room_type` (`room_type_id`),
  ADD KEY `idx_room_type_status` (`room_type_id`, `status`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `room_id` (`room_id`);

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`event_id`),
  ADD KEY `organizer_id` (`organizer_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `room_types`
--
ALTER TABLE `room_types`
  MODIFY `type_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `rooms`
--
ALTER TABLE `rooms`
  MODIFY `room_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `event_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `rooms`
--
ALTER TABLE `rooms`
  ADD CONSTRAINT `fk_room_type` FOREIGN KEY (`room_type_id`) REFERENCES `room_types` (`type_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`room_id`) ON DELETE CASCADE;

--
-- Constraints for table `events`
--
ALTER TABLE `events`
  ADD CONSTRAINT `events_ibfk_1` FOREIGN KEY (`organizer_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

COMMIT;




USE hotel_management;

-- 1. ZID USERS - 20 Clients
INSERT INTO `users` (`id`, `name`, `email`, `phone`, `password_hash`, `role`) VALUES
(2, 'Yassine El Fassi', 'yassine@gmail.com', '0611111111', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'customer'),
(3, 'Salma Benali', 'salma@gmail.com', '0622222222', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'customer'),
(4, 'Omar Tazi', 'omar@gmail.com', '0633333333', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'customer'),
(5, 'Imane Idrissi', 'imane@gmail.com', '0644444444', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'customer'),
(6, 'Karim Alaoui', 'karim@gmail.com', '0655555555', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'customer'),
(7, 'Nadia El Amrani', 'nadia@gmail.com', '0666666666', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'customer'),
(8, 'Mehdi Berrada', 'mehdi@gmail.com', '0677777777', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'customer'),
(9, 'Hajar El Mouden', 'hajar@gmail.com', '0688888888', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'customer'),
(10, 'Anas El Khadiri', 'anas@gmail.com', '0699999999', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'customer'),
(11, 'Fatima Zahra El Idrissi', 'fatima@gmail.com', '0610101010', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'customer'),
(12, 'Youssef Benkirane', 'youssef@gmail.com', '0612121212', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'customer'),
(13, 'Sara El Fihri', 'sara@gmail.com', '0613131313', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'customer'),
(14, 'Adam El Bouzidi', 'adam@gmail.com', '0614141414', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'customer'),
(15, 'Lina El Hassani', 'lina@gmail.com', '0615151515', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'customer'),
(16, 'Hamza El Idrissi', 'hamza@gmail.com', '0616161616', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'customer'),
(17, 'Meryem El Alaoui', 'meryem@gmail.com', '0617171717', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'customer'),
(18, 'Ayoub El Fassi', 'ayoub@gmail.com', '0618181818', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'customer'),
(19, 'Khadija El Amrani', 'khadija@gmail.com', '0619191919', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'customer'),
(20, 'Reda El Bakkali', 'reda@gmail.com', '0620202020', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'customer'),
(21, 'Zineb El Mrabet', 'zineb@gmail.com', '0621212121', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'customer');

-- 2. ZID ROOMS - 20 Room jdadin
INSERT INTO `rooms` (`room_id`, `room_number`, `room_type_id`, `status`) VALUES
(5, '103', 1, 'available'), (6, '104', 1, 'booked'), (7, '105', 2, 'available'),
(8, '106', 2, 'booked'), (9, '107', 2, 'available'), (10, '108', 2, 'maintenance'),
(11, '203', 3, 'available'), (12, '204', 3, 'booked'), (13, '205', 4, 'available'),
(14, '206', 4, 'available'), (15, '301', 1, 'available'), (16, '302', 2, 'booked'),
(17, '303', 3, 'available'), (18, '304', 4, 'booked'), (19, '305', 2, 'available'),
(20, '306', 1, 'available'), (21, '307', 4, 'available'), (22, '308', 3, 'booked'),
(23, '309', 2, 'available'), (24, '310', 1, 'available');

-- 3. ZID 100 BOOKINGS - HADI HIYA L MOHIMMA
-- Prix: Single=100, Double=150, Suite=300, Deluxe=200 * nuits - discount
INSERT INTO `bookings` (`user_id`, `room_id`, `check_in`, `check_out`, `nights`, `base_price`, `discount_rate`, `final_price`, `status`, `created_at`) VALUES
(2, 1, '2026-01-02', '2026-01-05', 3, 300.00, 0.00, 300.00, 'completed', '2026-01-01 10:00:00'),
(3, 2, '2026-01-03', '2026-01-05', 2, 300.00, 0.00, 300.00, 'completed', '2026-01-02 11:00:00'),
(4, 3, '2026-01-03', '2026-01-08', 5, 1500.00, 10.00, 1350.00, 'completed', '2026-01-02 12:00:00'),
(5, 4, '2026-01-04', '2026-01-08', 4, 800.00, 0.00, 800.00, 'cancelled', '2026-01-03 09:00:00'),
(6, 2, '2026-01-05', '2026-01-07', 2, 300.00, 0.00, 300.00, 'completed', '2026-01-04 10:00:00'),
(7, 5, '2026-01-05', '2026-01-08', 3, 300.00, 0.00, 300.00, 'completed', '2026-01-04 11:00:00'),
(8, 6, '2026-01-06', '2026-01-07', 1, 100.00, 0.00, 100.00, 'completed', '2026-01-05 10:00:00'),
(9, 3, '2026-01-06', '2026-01-08', 2, 600.00, 0.00, 600.00, 'confirmed', '2026-01-05 12:00:00'),
(10, 7, '2026-01-07', '2026-01-10', 3, 450.00, 0.00, 450.00, 'completed', '2026-01-06 10:00:00'),
(11, 8, '2026-01-08', '2026-01-12', 4, 600.00, 5.00, 570.00, 'completed', '2026-01-07 10:00:00'),
(12, 9, '2026-01-08', '2026-01-10', 2, 300.00, 0.00, 300.00, 'cancelled', '2026-01-07 11:00:00'),
(13, 10, '2026-01-09', '2026-01-10', 1, 150.00, 0.00, 150.00, 'completed', '2026-01-08 10:00:00'),
(14, 11, '2026-01-10', '2026-01-15', 5, 1500.00, 0.00, 1500.00, 'completed', '2026-01-09 10:00:00'),
(15, 12, '2026-01-10', '2026-01-13', 3, 900.00, 0.00, 900.00, 'completed', '2026-01-09 11:00:00'),
(16, 13, '2026-01-11', '2026-01-13', 2, 200.00, 0.00, 200.00, 'completed', '2026-01-10 10:00:00'),
(17, 14, '2026-01-12', '2026-01-14', 2, 400.00, 0.00, 400.00, 'completed', '2026-01-11 10:00:00'),
(18, 15, '2026-01-12', '2026-01-15', 3, 300.00, 0.00, 300.00, 'completed', '2026-01-11 11:00:00'),
(19, 16, '2026-01-13', '2026-01-15', 2, 300.00, 0.00, 300.00, 'completed', '2026-01-12 10:00:00'),
(20, 17, '2026-01-14', '2026-01-18', 4, 1200.00, 10.00, 1080.00, 'completed', '2026-01-13 10:00:00'),
(21, 18, '2026-01-15', '2026-01-16', 1, 200.00, 0.00, 200.00, 'completed', '2026-01-14 10:00:00'),
(2, 19, '2026-01-15', '2026-01-17', 2, 300.00, 0.00, 300.00, 'cancelled', '2026-01-14 11:00:00'),
(3, 20, '2026-01-16', '2026-01-19', 3, 300.00, 0.00, 300.00, 'completed', '2026-01-15 10:00:00'),
(4, 21, '2026-01-17', '2026-01-21', 4, 800.00, 0.00, 800.00, 'completed', '2026-01-16 10:00:00'),
(5, 22, '2026-01-18', '2026-01-20', 2, 600.00, 0.00, 600.00, 'confirmed', '2026-01-17 10:00:00'),
(6, 23, '2026-01-19', '2026-01-22', 3, 450.00, 0.00, 450.00, 'completed', '2026-01-18 10:00:00'),
(7, 24, '2026-01-20', '2026-01-22', 2, 200.00, 0.00, 200.00, 'completed', '2026-01-19 10:00:00'),
(8, 1, '2026-01-21', '2026-01-26', 5, 500.00, 5.00, 475.00, 'completed', '2026-01-20 10:00:00'),
(9, 2, '2026-01-22', '2026-01-23', 1, 150.00, 0.00, 150.00, 'completed', '2026-01-21 10:00:00'),
(10, 3, '2026-01-23', '2026-01-26', 3, 900.00, 0.00, 900.00, 'completed', '2026-01-22 10:00:00'),
(11, 4, '2026-01-24', '2026-01-26', 2, 400.00, 0.00, 400.00, 'completed', '2026-01-23 10:00:00'),
(12, 5, '2026-01-25', '2026-01-28', 3, 300.00, 0.00, 300.00, 'completed', '2026-01-24 10:00:00'),
(13, 6, '2026-01-26', '2026-01-30', 4, 400.00, 0.00, 400.00, 'completed', '2026-01-25 10:00:00'),
(14, 7, '2026-01-27', '2026-01-29', 2, 300.00, 0.00, 300.00, 'completed', '2026-01-26 10:00:00'),
(15, 8, '2026-01-28', '2026-01-30', 2, 300.00, 0.00, 300.00, 'cancelled', '2026-01-27 10:00:00'),
(16, 9, '2026-01-29', '2026-02-01', 3, 450.00, 0.00, 450.00, 'completed', '2026-01-28 10:00:00'),
(17, 10, '2026-01-30', '2026-01-31', 1, 200.00, 0.00, 200.00, 'completed', '2026-01-29 10:00:00'),
(18, 11, '2026-02-01', '2026-02-04', 3, 900.00, 0.00, 900.00, 'completed', '2026-01-31 10:00:00'),
(19, 12, '2026-02-02', '2026-02-04', 2, 600.00, 0.00, 600.00, 'completed', '2026-02-01 10:00:00'),
(20, 13, '2026-02-03', '2026-02-07', 4, 800.00, 10.00, 720.00, 'completed', '2026-02-02 10:00:00'),
(21, 14, '2026-02-04', '2026-02-06', 2, 400.00, 0.00, 400.00, 'completed', '2026-02-03 10:00:00'),
(2, 15, '2026-02-05', '2026-02-08', 3, 300.00, 0.00, 300.00, 'completed', '2026-02-04 10:00:00'),
(3, 16, '2026-02-06', '2026-02-08', 2, 300.00, 0.00, 300.00, 'completed', '2026-02-05 10:00:00'),
(4, 17, '2026-02-07', '2026-02-10', 3, 900.00, 0.00, 900.00, 'completed', '2026-02-06 10:00:00'),
(5, 18, '2026-02-08', '2026-02-09', 1, 200.00, 0.00, 200.00, 'completed', '2026-02-07 10:00:00'),
(6, 19, '2026-02-09', '2026-02-11', 2, 300.00, 0.00, 300.00, 'cancelled', '2026-02-08 10:00:00'),
(7, 20, '2026-02-10', '2026-02-11', 1, 100.00, 0.00, 100.00, 'completed', '2026-02-09 10:00:00'),
(8, 21, '2026-02-11', '2026-02-14', 3, 600.00, 0.00, 600.00, 'completed', '2026-02-10 10:00:00'),
(9, 22, '2026-02-12', '2026-02-14', 2, 600.00, 0.00, 600.00, 'completed', '2026-02-11 10:00:00'),
(10, 23, '2026-02-13', '2026-02-16', 3, 450.00, 0.00, 450.00, 'completed', '2026-02-12 10:00:00'),
(11, 24, '2026-02-14', '2026-02-18', 4, 400.00, 0.00, 400.00, 'completed', '2026-02-13 10:00:00'),
(12, 1, '2026-02-15', '2026-02-17', 2, 200.00, 0.00, 200.00, 'completed', '2026-02-14 10:00:00'),
(13, 2, '2026-02-16', '2026-02-18', 2, 300.00, 0.00, 300.00, 'completed', '2026-02-15 10:00:00'),
(14, 3, '2026-02-17', '2026-02-20', 3, 900.00, 10.00, 810.00, 'completed', '2026-02-16 10:00:00'),
(15, 4, '2026-02-18', '2026-02-20', 2, 400.00, 0.00, 400.00, 'completed', '2026-02-17 10:00:00'),
(16, 5, '2026-02-19', '2026-02-20', 1, 100.00, 0.00, 100.00, 'completed', '2026-02-18 10:00:00'),
(17, 6, '2026-02-20', '2026-02-22', 2, 200.00, 0.00, 200.00, 'completed', '2026-02-19 10:00:00'),
(18, 7, '2026-02-21', '2026-02-24', 3, 450.00, 0.00, 450.00, 'completed', '2026-02-20 10:00:00'),
(19, 8, '2026-02-22', '2026-02-24', 2, 300.00, 0.00, 300.00, 'completed', '2026-02-21 10:00:00'),
(20, 9, '2026-02-23', '2026-02-25', 2, 300.00, 0.00, 300.00, 'cancelled', '2026-02-22 10:00:00'),
(21, 10, '2026-02-24', '2026-02-29', 5, 1000.00, 0.00, 1000.00, 'completed', '2026-02-23 10:00:00'),
(2, 11, '2026-02-25', '2026-02-27', 2, 600.00, 0.00, 600.00, 'completed', '2026-02-24 10:00:00'),
(3, 12, '2026-02-26', '2026-02-28', 2, 600.00, 0.00, 600.00, 'completed', '2026-02-25 10:00:00'),
(4, 13, '2026-02-27', '2026-03-02', 3, 600.00, 0.00, 600.00, 'completed', '2026-02-26 10:00:00'),
(5, 14, '2026-02-28', '2026-03-02', 2, 400.00, 0.00, 400.00, 'completed', '2026-02-27 10:00:00'),
(6, 15, '2026-03-01', '2026-03-04', 3, 300.00, 0.00, 300.00, 'completed', '2026-02-28 10:00:00'),
(7, 16, '2026-03-02', '2026-03-04', 2, 300.00, 0.00, 300.00, 'completed', '2026-03-01 10:00:00'),
(8, 17, '2026-03-03', '2026-03-06', 3, 900.00, 0.00, 900.00, 'completed', '2026-03-02 10:00:00'),
(9, 18, '2026-03-04', '2026-03-08', 4, 800.00, 5.00, 760.00, 'completed', '2026-03-03 10:00:00'),
(10, 19, '2026-03-05', '2026-03-07', 2, 300.00, 0.00, 300.00, 'completed', '2026-03-04 10:00:00'),
(11, 20, '2026-03-06', '2026-03-07', 1, 100.00, 0.00, 100.00, 'completed', '2026-03-05 10:00:00'),
(12, 21, '2026-03-07', '2026-03-10', 3, 600.00, 0.00, 600.00, 'completed', '2026-03-06 10:00:00'),
(13, 22, '2026-03-08', '2026-03-10', 2, 600.00, 0.00, 600.00, 'confirmed', '2026-03-07 10:00:00'),
(14, 23, '2026-03-09', '2026-03-12', 3, 450.00, 0.00, 450.00, 'completed', '2026-03-08 10:00:00'),
(15, 24, '2026-03-10', '2026-03-12', 2, 200.00, 0.00, 200.00, 'completed', '2026-03-09 10:00:00'),
(16, 1, '2026-03-11', '2026-03-14', 3, 300.00, 0.00, 300.00, 'completed', '2026-03-10 10:00:00'),
(17, 2, '2026-03-12', '2026-03-14', 2, 300.00, 0.00, 300.00, 'cancelled', '2026-03-11 10:00:00'),
(18, 3, '2026-03-13', '2026-03-16', 3, 900.00, 0.00, 900.00, 'completed', '2026-03-12 10:00:00'),
(19, 4, '2026-03-14', '2026-03-16', 2, 400.00, 0.00, 400.00, 'completed', '2026-03-13 10:00:00'),
(20, 5, '2026-03-15', '2026-03-18', 3, 300.00, 0.00, 300.00, 'completed', '2026-03-14 10:00:00'),
(21, 6, '2026-03-16', '2026-03-18', 2, 200.00, 0.00, 200.00, 'completed', '2026-03-15 10:00:00'),
(2, 7, '2026-03-17', '2026-03-20', 3, 450.00, 0.00, 450.00, 'completed', '2026-03-16 10:00:00'),
(3, 8, '2026-03-18', '2026-03-20', 2, 300.00, 0.00, 300.00, 'completed', '2026-03-17 10:00:00'),
(4, 9, '2026-03-19', '2026-03-21', 2, 300.00, 0.00, 300.00, 'completed', '2026-03-18 10:00:00'),
(5, 10, '2026-03-20', '2026-03-25', 5, 1000.00, 10.00, 900.00, 'completed', '2026-03-19 10:00:00'),
(6, 11, '2026-03-21', '2026-03-23', 2, 600.00, 0.00, 600.00, 'completed', '2026-03-20 10:00:00'),
(7, 12, '2026-03-22', '2026-03-25', 3, 900.00, 0.00, 900.00, 'completed', '2026-03-21 10:00:00'),
(8, 13, '2026-03-23', '2026-03-25', 2, 400.00, 0.00, 400.00, 'completed', '2026-03-22 10:00:00'),
(9, 14, '2026-03-24', '2026-03-27', 3, 600.00, 0.00, 600.00, 'completed', '2026-03-23 10:00:00'),
(10, 15, '2026-03-25', '2026-03-27', 2, 200.00, 0.00, 200.00, 'cancelled', '2026-03-24 10:00:00'),
(11, 16, '2026-03-26', '2026-03-29', 3, 450.00, 0.00, 450.00, 'completed', '2026-03-25 10:00:00'),
(12, 17, '2026-03-27', '2026-03-29', 2, 600.00, 0.00, 600.00, 'completed', '2026-03-26 10:00:00'),
(13, 18, '2026-03-28', '2026-03-31', 3, 600.00, 0.00, 600.00, 'completed', '2026-03-27 10:00:00'),
(14, 19, '2026-03-29', '2026-03-31', 2, 300.00, 0.00, 300.00, 'completed', '2026-03-28 10:00:00'),
(15, 20, '2026-03-30', '2026-04-02', 3, 300.00, 0.00, 300.00, 'completed', '2026-03-29 10:00:00'),
(16, 21, '2026-04-01', '2026-04-03', 2, 600.00, 0.00, 600.00, 'completed', '2026-03-31 10:00:00'),
(17, 22, '2026-04-02', '2026-04-05', 3, 900.00, 0.00, 900.00, 'completed', '2026-04-01 10:00:00'),
(18, 23, '2026-04-03', '2026-04-05', 2, 300.00, 0.00, 300.00, 'completed', '2026-04-02 10:00:00'),
(19, 24, '2026-04-04', '2026-04-06', 2, 200.00, 0.00, 200.00, 'completed', '2026-04-03 10:00:00'),
(20, 1, '2026-04-05', '2026-04-08', 3, 300.00, 0.00, 300.00, 'confirmed', '2026-04-04 10:00:00'),
(21, 2, '2026-04-06', '2026-04-08', 2, 300.00, 0.00, 300.00, 'confirmed', '2026-04-05 10:00:00');

-- 4. CONTACT MESSAGES
INSERT INTO `contact_messages` (`user_id`, `name`, `email`, `subject`, `message`) VALUES
(2, 'Yassine El Fassi', 'yassine@gmail.com', 'Question piscine', 'La piscine est-elle ouverte ?'),
(3, 'Salma Benali', 'salma@gmail.com', 'Late check-out', 'Est-ce possible de faire un late check-out ?'),
(4, 'Omar Tazi', 'omar@gmail.com', 'Anniversaire', 'Je veux organiser un anniversaire.'),
(5, 'Imane Idrissi', 'imane@gmail.com', 'Navette aeroport', 'Avez-vous une navette aeroport ?'),
(6, 'Karim Alaoui', 'karim@gmail.com', 'Petit dejeuner', 'Le petit dejeuner est-il inclus ?');