-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 28, 2024 at 02:08 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ananddb`
--

-- --------------------------------------------------------

--
-- Table structure for table `addroommaster`
--

CREATE TABLE `addroommaster` (
  `roomid` int(11) NOT NULL,
  `roomtype` varchar(100) NOT NULL,
  `title` varchar(100) NOT NULL,
  `roompic` varchar(60) NOT NULL,
  `totalrooms` int(11) NOT NULL,
  `adult` varchar(30) NOT NULL,
  `bed` int(11) NOT NULL,
  `bathroom` varchar(20) NOT NULL,
  `specification` varchar(150) NOT NULL,
  `description` varchar(250) NOT NULL,
  `created_date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `price` int(11) NOT NULL,
  `status` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `addroommaster`
--

INSERT INTO `addroommaster` (`roomid`, `roomtype`, `title`, `roompic`, `totalrooms`, `adult`, `bed`, `bathroom`, `specification`, `description`, `created_date`, `price`, `status`) VALUES
(1, 'standard', 'dream room', 'null', 2, 'yes', 4, 'yes', 'seperate room', 'null', '2024-09-22 14:39:15', 5000, 'yes'),
(2, 'standard', 'dreaqwedfg', 'null', 3, 'yes', 1, 'yes', 'wert', 'qwer', '2024-09-22 14:44:29', 5000, 'yes'),
(3, 'double', 'my dream romm', 'amit4.jpg', 2, 'yes', 4, 'yes', 'seperate room', 'hiiii', '2024-09-23 07:57:33', 9000, 'yes'),
(4, 'triplebed', 'best', 'garden.jpeg', 4, 'yes', 2, 'yes', 'seperate room', 'hiiiiiiiiiiii', '2024-09-23 08:12:33', 8000, 'yes'),
(5, 'standard', 'dream', 'hotel3.jpg', 2, 'yes', 1, 'yes', 'seperate room', 'best services', '2024-09-26 06:40:20', 9000, 'yes'),
(6, 'standard', 'dreamy', 'building3.jpg', 1, 'yes', 1, 'yes', 'seperate room', 'amit yaduvanshi', '2024-09-26 15:12:36', 2000, 'yes'),
(7, 'deluxe', '2', 'familyroom.jpg', 1, 'yes', 1, 'yes', 'seperate room', 'ert4re3w', '2024-09-26 16:03:41', 5000, 'yes'),
(8, 'family', 'dream', 'familyroom.jpg', 1, 'yes', 1, 'yes', 'seperate room', 'rang bahadur', '2024-09-26 16:16:04', 9000, 'yes');

-- --------------------------------------------------------

--
-- Table structure for table `bookingmaster`
--

CREATE TABLE `bookingmaster` (
  `booking_id` int(11) NOT NULL,
  `roomid` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `mobno` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `adult` varchar(50) NOT NULL,
  `address` varchar(50) NOT NULL,
  `selectroom` varchar(50) NOT NULL,
  `price` int(11) NOT NULL,
  `roomtype` varchar(50) NOT NULL,
  `checkindate` varchar(50) NOT NULL,
  `checkoutdate` varchar(50) NOT NULL,
  `bookingondate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `booking_status` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookingmaster`
--

INSERT INTO `bookingmaster` (`booking_id`, `roomid`, `name`, `mobno`, `email`, `adult`, `address`, `selectroom`, `price`, `roomtype`, `checkindate`, `checkoutdate`, `bookingondate`, `booking_status`) VALUES
(1, 0, 'Amit yaduvanshi', '9452086765', 'amityadav14042004@gmail.com', 'yes', 'handia prayagraj', '3', 5000, 'superdeluxe', '2024-09-20', '2024-09-16', '2024-09-25 08:20:27', 'true'),
(2, 0, 'Amit yaduvanshi', '9452676697', 'amityadav14042004@gmail.com', 'yes', 'alllahabad', '2', 7000, 'deluxe', '2024-09-25', '2024-09-27', '2024-09-25 08:20:56', 'true'),
(3, 1, 'ankit kumar', '6307959145', 'amityadav14042004@gmail.com', 'yes', 'handia', '2', 10000, 'single', '2024-09-20', '2024-09-20', '2024-09-26 16:22:39', 'true'),
(4, 6, 'ashish kumar', '7080495832', 'amityadav14042004@gmail.com', 'yes', 'ramapur', '2', 30000, 'superdeluxe', '2024-09-12', '2024-09-19', '2024-09-26 16:23:38', 'true'),
(5, 7, 'ankit kumar', '6307959245', 'karishmamaurya643@gmail.com', 'yes', 'phoolpur', '2', 1000, 'single', '2024-09-18', '2024-09-20', '2024-09-26 16:23:41', 'true'),
(6, 7, 'rang bahadur', '9198303242', 'amityadav14042004@gmail.com', 'yes', 'ramapur', '1', 20000, 'single', '2024-09-24', '2024-09-28', '2024-09-26 16:26:46', 'true'),
(7, 7, 'ran bahadur', '9198303242', 'amityadav14042004@gmail.com', 'yes', 'allahabad', '2', 9000, 'single', '2024-09-30', '2024-09-28', '2024-09-26 16:23:43', 'true'),
(8, 8, 'ashish kumar', '9452086765', 'karishmamaurya643@gmail.com', 'yes', 'handia', '2', 6000, 'single', '2024-09-10', '2024-09-13', '2024-09-26 16:23:46', 'true'),
(9, 8, 'ashish kumar', '9452086765', 'karishmamaurya643@gmail.com', 'yes', 'handia', '2', 6000, 'single', '2024-09-10', '2024-09-13', '2024-09-26 16:22:59', 'true');

-- --------------------------------------------------------

--
-- Table structure for table `enquirymaster`
--

CREATE TABLE `enquirymaster` (
  `enquiryid` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `emailid` varchar(100) NOT NULL,
  `mobileno` varchar(15) NOT NULL,
  `message` varchar(500) NOT NULL,
  `enquiry_dt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `enquirymaster`
--

INSERT INTO `enquirymaster` (`enquiryid`, `name`, `emailid`, `mobileno`, `message`, `enquiry_dt`) VALUES
(1, 'Amit yaduvanshi', 'amityadav14042004@gamil.com', '9452086765', 'who developed this website?', '2024-09-18 11:57:50'),
(2, 'Amit yaduvanshi', 'amityadav14042004@gamil.com', '9452676697', 'what is the opening timing of your resort', '2024-09-26 07:28:42'),
(3, 'Amit yaduvanshi', 'amityadav14042004@gamil.com', '9452086765', 'wesdrcftgvhbjn', '2024-09-26 13:25:24'),
(4, 'ashish kumar', 'amityadav14042004@gamil.com', '7080495832', 'my big brother', '2024-09-26 13:48:10'),
(5, 'ashish kumar', 'amityadav14042004@gamil.com', '7080495832', 'my big brother', '2024-09-26 13:49:41'),
(6, 'Amit yaduvanshi', 'amityadav14042004@gamil.com', '687', 'fjhk', '2024-09-26 14:11:24'),
(7, 'Amit yaduvanshi', 'amityadav14042004@gamil.com', '687', 'fjhk', '2024-09-26 14:24:34'),
(8, 'Amit yaduvanshi', 'amityadav14042004@gamil.com', '9452086765', 'what is the diwali offers', '2024-09-27 11:50:31'),
(9, 'Amit yaduvanshi', 'amityadav14042004@gamil.com', '9452086765', 'what is the diwali offers', '2024-09-27 11:50:33'),
(10, 'Amit yaduvanshi', 'amityadav14042004@gamil.com', '9453086765', 'how much money i need ', '2024-09-27 14:25:00'),
(11, 'Amit yaduvanshi', 'amityadav14042004@gamil.com', '9453086765', 'how much money i need ', '2024-09-27 14:25:02'),
(12, 'neetu kushwaha', 'neetukushwaha0813@gmail.com', '9305363404', 'she is my padhaku sister', '2024-09-27 14:26:32'),
(13, 'Satyam Mishra', 'programmersatyam@gmail.com', '7895678903', 'sdfsd fsdf sd f', '2024-09-27 14:31:42'),
(14, 'neetu kushwaha', 'neetukushwaha0813@gmail.com', '9305363404', 'my dear padhaku topper and seedhi saadhi qute si didi hello', '2024-09-27 14:33:29'),
(15, 'sa', '', '9305', '', '2024-09-27 14:35:43'),
(16, 'Satyam Mishra', 'programmersatyam@gmail.com', '9452086765', 'good evening sir ', '2024-09-27 14:36:17');

-- --------------------------------------------------------

--
-- Table structure for table `feedbackmaster`
--

CREATE TABLE `feedbackmaster` (
  `fid` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `mobno` varchar(15) NOT NULL,
  `email` varchar(100) NOT NULL,
  `address` varchar(500) NOT NULL,
  `feedbackmsg` varchar(500) NOT NULL,
  `datetime` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `feedbackmaster`
--

INSERT INTO `feedbackmaster` (`fid`, `name`, `mobno`, `email`, `address`, `feedbackmsg`, `datetime`) VALUES
(1, 'Amit yaduvanshi', '9452086765', 'amityadav14042004@gmail.com', 'handia prayagraj', 'null', '2024-09-20 11:20:52'),
(2, 'Amit yaduvanshi', '9452086765', 'amityadav14042004@gmail.com', 'handia prayagraj', 'best', '2024-09-20 11:23:02'),
(3, 'neetu kushwaha', '9305363404', 'amityadav14042004@gmail.com', 'meja', 'topper', '2024-09-24 12:32:55'),
(4, 'Amit yaduvanshi', '7080495832', 'amityadav14042004@gmail.com', 'handia prayagraj', 'best services for us', '2024-09-26 06:37:15');

-- --------------------------------------------------------

--
-- Table structure for table `gallerymaster`
--

CREATE TABLE `gallerymaster` (
  `picid` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `picname` varchar(200) NOT NULL,
  `uploadedon` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `gallerymaster`
--

INSERT INTO `gallerymaster` (`picid`, `title`, `picname`, `uploadedon`) VALUES
(2, 'happy room', 'hotel1.jpg', '2024-09-25 13:25:02'),
(3, 'kitchen', 'kitchen.jpg', '2024-09-26 14:27:00'),
(4, 'garden', 'garden.jpeg', '2024-09-26 14:27:21'),
(5, 'hotel', 'hotel4.jpg', '2024-09-26 14:27:44'),
(6, 'deluxe room', 'deluxroom.jpg', '2024-09-28 08:48:53'),
(7, 'diningtable', 'diningtable.jpg', '2024-09-28 08:49:22'),
(8, 'fitness room', 'fitnessroom.jpg', '2024-09-28 08:49:55'),
(9, 'garden', 'garden.jpeg', '2024-09-28 08:50:21'),
(10, 'jaimala', 'jaimala.jpg', '2024-09-28 08:50:47'),
(11, 'meeting room', 'meetingroom.jpg', '2024-09-28 08:51:22'),
(12, 'building', 'resort1.jpg', '2024-09-28 08:52:06'),
(13, 'sadi', 'sadi1.jpg', '2024-09-28 08:52:30'),
(14, 'triplebedroom', 'triplebedroom.jpg', '2024-09-28 08:52:59'),
(15, 'superdeluxroom', 'superdeluxroom.jpg', '2024-09-28 08:53:31'),
(16, 'lobby', 'resort3.jpg', '2024-09-28 08:54:13'),
(17, 'night view', 'building3.jpg', '2024-09-28 08:56:42');

-- --------------------------------------------------------

--
-- Table structure for table `loginmaster`
--

CREATE TABLE `loginmaster` (
  `adminid` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `loginmaster`
--

INSERT INTO `loginmaster` (`adminid`, `password`) VALUES
('amityaduvanshi@gmail.com', '345');

-- --------------------------------------------------------

--
-- Table structure for table `notificationmaster`
--

CREATE TABLE `notificationmaster` (
  `id` int(11) NOT NULL,
  `notimsg` varchar(300) NOT NULL,
  `addedon` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notificationmaster`
--

INSERT INTO `notificationmaster` (`id`, `notimsg`, `addedon`) VALUES
(6, 'anand resort is in chitrakoot', '2024-09-24 15:02:02'),
(7, 'ANAND RESORT IS THE MOST FAMOUS RESORT & HOTEL IN WHOLE CHITRAKOOT FOR THIER SERVICES AND FACILITIES', '2024-09-26 06:42:32'),
(9, 'ANAND RESORT IS THE MOST FAMOUS RESORT & HOTEL IN WHOLE CHITRAKOOT FOR THIER SERVICES AND FACILITIES', '2024-09-26 06:43:45');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `addroommaster`
--
ALTER TABLE `addroommaster`
  ADD PRIMARY KEY (`roomid`);

--
-- Indexes for table `bookingmaster`
--
ALTER TABLE `bookingmaster`
  ADD PRIMARY KEY (`booking_id`),
  ADD KEY `booking_status` (`booking_status`);

--
-- Indexes for table `enquirymaster`
--
ALTER TABLE `enquirymaster`
  ADD PRIMARY KEY (`enquiryid`);

--
-- Indexes for table `feedbackmaster`
--
ALTER TABLE `feedbackmaster`
  ADD PRIMARY KEY (`fid`);

--
-- Indexes for table `gallerymaster`
--
ALTER TABLE `gallerymaster`
  ADD PRIMARY KEY (`picid`);

--
-- Indexes for table `loginmaster`
--
ALTER TABLE `loginmaster`
  ADD PRIMARY KEY (`adminid`);

--
-- Indexes for table `notificationmaster`
--
ALTER TABLE `notificationmaster`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `addroommaster`
--
ALTER TABLE `addroommaster`
  MODIFY `roomid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `bookingmaster`
--
ALTER TABLE `bookingmaster`
  MODIFY `booking_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `enquirymaster`
--
ALTER TABLE `enquirymaster`
  MODIFY `enquiryid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `feedbackmaster`
--
ALTER TABLE `feedbackmaster`
  MODIFY `fid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `gallerymaster`
--
ALTER TABLE `gallerymaster`
  MODIFY `picid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `notificationmaster`
--
ALTER TABLE `notificationmaster`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
