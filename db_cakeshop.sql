-- phpMyAdmin SQL Dump
-- version 5.1.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 18, 2023 at 02:22 PM
-- Server version: 10.4.24-MariaDB
-- PHP Version: 8.1.5

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_cakeshop`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbl_admin`
--

CREATE TABLE `tbl_admin` (
  `admin_id` int(11) NOT NULL,
  `admin_name` varchar(100) NOT NULL,
  `admin_contact` varchar(20) NOT NULL,
  `admin_email` varchar(30) NOT NULL,
  `admin_password` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbl_admin`
--

INSERT INTO `tbl_admin` (`admin_id`, `admin_name`, `admin_contact`, `admin_email`, `admin_password`) VALUES
(15, 'harishanker kj', '989897845', 'sxascd', '789456'),
(22, 'firos muhammed', '98989989', 'sxascd', 'd5t 5hb  tr6');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_baker`
--

CREATE TABLE `tbl_baker` (
  `baker_id` int(11) NOT NULL,
  `baker_name` varchar(100) NOT NULL,
  `baker_email` varchar(100) NOT NULL,
  `baker_contact` varchar(100) NOT NULL,
  `baker_password` varchar(100) NOT NULL,
  `baker_address` varchar(100) NOT NULL,
  `baker_license` varchar(100) NOT NULL,
  `baker_logo` varchar(100) NOT NULL,
  `baker_cname` varchar(100) NOT NULL,
  `baker_vstatus` int(100) NOT NULL DEFAULT 0,
  `place_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbl_baker`
--

INSERT INTO `tbl_baker` (`baker_id`, `baker_name`, `baker_email`, `baker_contact`, `baker_password`, `baker_address`, `baker_license`, `baker_logo`, `baker_cname`, `baker_vstatus`, `place_id`) VALUES
(14, 'Vinayka', 'vb@gmail.com', '9539513452', '123456', 'MPA', 'Jellyfish.jpg', 'Hydrangeas.jpg', 'Vinayka Bakers', 1, 10),
(16, 'John', 'jsweets@gmail.com', '999598663', '123456', 'JN Nagar', 'Tulips.jpg', 'Penguins.jpg', 'J Sweets', 1, 9),
(17, 'Aslam', 'aslam@gmail.com', '985236541', '123456', 'ABS building\r\nPanthalam Town\r\nThiruvananthapuram', 'Koala.jpg', 'Jellyfish.jpg', 'AS Sweets', 1, 12),
(18, 'Haris', 'haris123@gmail.com', '987123456', '123456', '12B\r\nVijaya nagar\r\nMunnar', 'Penguins.jpg', 'Desert.jpg', 'Bhr Shop', 0, 13),
(19, 'Suresh', 'suresh00@gmail.com', '9512365478', '123456', '45J\r\nBijiya Street\r\nWest Marady\r\nMuvattupuzha', 'Hydrangeas.jpg', 'Jellyfish.jpg', 'Twins Bakers', 0, 10),
(20, 'Sreechandra', 'sree876@gmail.com', '9123456780', '123456', 'Sreejaya apartments\r\nPO junction \r\nMuvattupuzha', 'Tulips.jpg', 'Hydrangeas.jpg', 'Sree Bakers', 0, 10);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_booking`
--

CREATE TABLE `tbl_booking` (
  `booking_id` int(11) NOT NULL,
  `booking_amount` varchar(100) NOT NULL,
  `booking_date` date NOT NULL,
  `booking_fordate` date NOT NULL,
  `user_id` int(11) NOT NULL,
  `booking_status` int(11) NOT NULL DEFAULT 0,
  `address_id` int(11) NOT NULL,
  `payment_status` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbl_booking`
--

INSERT INTO `tbl_booking` (`booking_id`, `booking_amount`, `booking_date`, `booking_fordate`, `user_id`, `booking_status`, `address_id`, `payment_status`) VALUES
(26, '3200.00', '2023-10-17', '2023-10-28', 5, 2, 11, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_brand`
--

CREATE TABLE `tbl_brand` (
  `brand_id` int(11) NOT NULL,
  `brand_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbl_brand`
--

INSERT INTO `tbl_brand` (`brand_id`, `brand_name`) VALUES
(11, 'Brand-1'),
(12, 'Brand-1'),
(13, 'brand-4'),
(15, 'brand-7');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_cart`
--

CREATE TABLE `tbl_cart` (
  `cart_id` int(11) NOT NULL,
  `cart_quantity` varchar(100) NOT NULL DEFAULT '1',
  `product_id` int(11) NOT NULL,
  `cart_status` varchar(100) NOT NULL DEFAULT '0',
  `booking_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbl_cart`
--

INSERT INTO `tbl_cart` (`cart_id`, `cart_quantity`, `product_id`, `cart_status`, `booking_id`) VALUES
(12, '1', 3, '4', 26),
(13, '1', 4, '3', 26);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_category`
--

CREATE TABLE `tbl_category` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbl_category`
--

INSERT INTO `tbl_category` (`category_id`, `category_name`) VALUES
(9, 'Caegory-1'),
(11, 'cat2'),
(12, 'cat3'),
(14, 'fef'),
(15, 'fef'),
(16, 'fef'),
(17, 'fef'),
(18, 'fef');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_chat`
--

CREATE TABLE `tbl_chat` (
  `chat_id` int(11) NOT NULL,
  `chat_content` varchar(100) NOT NULL,
  `chat_fromuserid` int(11) NOT NULL,
  `chat_touserid` int(11) NOT NULL,
  `chat_frombakerid` int(11) NOT NULL,
  `chat_tobakerid` int(11) NOT NULL,
  `chat_datetime` datetime NOT NULL,
  `chat_attachment` varchar(400) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_complaint`
--

CREATE TABLE `tbl_complaint` (
  `complaint_id` int(11) NOT NULL,
  `complaint_title` varchar(100) NOT NULL,
  `complaint_content` varchar(200) NOT NULL,
  `complaint_date` date NOT NULL,
  `complaint_photo` varchar(500) NOT NULL,
  `user_id` int(11) NOT NULL,
  `cart_id` int(11) NOT NULL,
  `complaint_reply` varchar(500) NOT NULL,
  `complaint_status` char(1) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbl_complaint`
--

INSERT INTO `tbl_complaint` (`complaint_id`, `complaint_title`, `complaint_content`, `complaint_date`, `complaint_photo`, `user_id`, `cart_id`, `complaint_reply`, `complaint_status`) VALUES
(1, 'aaaa', 'sdgghjdfhd dfghsdg s dfgdfg', '2023-10-17', 'Desert.jpg', 5, 12, 'ok pk', '1'),
(2, 'Sugar content', 'Product contain more sugar.its too sweety !!!', '2023-10-18', 'Tulips.jpg', 5, 12, 'better luck next time', '1');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_deliveryaddress`
--

CREATE TABLE `tbl_deliveryaddress` (
  `address_id` int(11) NOT NULL,
  `address_detail` varchar(200) NOT NULL,
  `place_id` int(11) NOT NULL,
  `address_landmark` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbl_deliveryaddress`
--

INSERT INTO `tbl_deliveryaddress` (`address_id`, `address_detail`, `place_id`, `address_landmark`) VALUES
(5, 'xdfhghgn', 11, 'gfnhnhjsgtrnhjsbnxdfg'),
(6, 'cnmhnmcgbnm', 11, 'cgnmdnmdnmh'),
(7, 'ABC HOUSE', 12, 'NEAR POST OFFICE'),
(8, '', 0, ''),
(9, 'B NBN', 12, 'NEAR po'),
(10, 'xsgsdgf', 11, 'fgjdfg'),
(11, 'dfhgfh', 11, 'dklfjgnklgf');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_district`
--

CREATE TABLE `tbl_district` (
  `district_id` int(11) NOT NULL,
  `district_name` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbl_district`
--

INSERT INTO `tbl_district` (`district_id`, `district_name`) VALUES
(1, ' Thiruvananthapuram'),
(2, ' Kollam'),
(3, ' Pathanamtitta'),
(4, ' Alapuzha'),
(5, ' Kottayam'),
(6, ' Idukki'),
(7, ' Ernakulam'),
(8, ' Thrissur'),
(9, ' Palakkad'),
(10, ' Malappuram'),
(11, ' Kozhikode'),
(12, ' Wayanad'),
(13, ' Kannur'),
(15, 'Kasargode');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_feedback`
--

CREATE TABLE `tbl_feedback` (
  `feedback_id` int(11) NOT NULL,
  `feedback_rating` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `feedback_photo` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_flavour`
--

CREATE TABLE `tbl_flavour` (
  `flavour_id` int(11) NOT NULL,
  `flavour_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbl_flavour`
--

INSERT INTO `tbl_flavour` (`flavour_id`, `flavour_name`) VALUES
(11, 'flavour1'),
(13, 'flavour-2'),
(15, 'flavour-3'),
(16, 'flavour-3'),
(18, 'flavour-4');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_place`
--

CREATE TABLE `tbl_place` (
  `place_id` int(100) NOT NULL,
  `place_name` varchar(100) NOT NULL,
  `district_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbl_place`
--

INSERT INTO `tbl_place` (`place_id`, `place_name`, `district_id`) VALUES
(2, 'vazhappilly', 0),
(4, 'thodupuzha', 0),
(9, 'Thodupuzha', 6),
(10, 'Muvattupuzha', 7),
(11, 'Nettayam', 1),
(12, 'panthalam', 1),
(13, 'Munnar', 6),
(14, 'Vazhapilly', 7),
(15, 'kanjarmattom', 7),
(16, 'pambady', 5),
(17, 'Ettumanoor', 5),
(18, 'Athirampuzha', 5),
(19, 'Nattakom', 5),
(20, 'Puthupally', 5),
(21, 'Kazhakkottam', 1),
(22, 'Pattom', 1),
(23, 'Akkulam', 1),
(24, 'Punkunnam', 8),
(25, 'Kottapuram', 8),
(26, 'Amala Nagar', 8),
(27, 'Chembukkavu', 8);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_product`
--

CREATE TABLE `tbl_product` (
  `product_id` int(11) NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `product_rate` varchar(100) NOT NULL,
  `product_photo` varchar(50) NOT NULL,
  `product_detail` varchar(100) NOT NULL,
  `baker_id` int(11) NOT NULL,
  `type_id` int(11) NOT NULL,
  `shape_id` int(11) NOT NULL,
  `flavour_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbl_product`
--

INSERT INTO `tbl_product` (`product_id`, `product_name`, `product_rate`, `product_photo`, `product_detail`, `baker_id`, `type_id`, `shape_id`, `flavour_id`) VALUES
(3, 'firos', '600', 'Desert.jpg', 'wddw', 17, 2, 1, 13),
(4, 'Chocobrownie', '1000', 'Tulips.jpg', 'Too sweet', 17, 2, 2, 15);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_review`
--

CREATE TABLE `tbl_review` (
  `review_id` int(11) NOT NULL,
  `user_name` varchar(500) NOT NULL,
  `user_rating` varchar(500) NOT NULL,
  `user_review` varchar(500) NOT NULL,
  `review_datetime` varchar(5000) NOT NULL,
  `product_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_shape`
--

CREATE TABLE `tbl_shape` (
  `shape_id` int(11) NOT NULL,
  `shape_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_type`
--

CREATE TABLE `tbl_type` (
  `type_id` int(11) NOT NULL,
  `type_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_user`
--

CREATE TABLE `tbl_user` (
  `user_id` int(11) NOT NULL,
  `user_name` varchar(100) NOT NULL,
  `user_email` varchar(100) NOT NULL,
  `user_password` varchar(100) NOT NULL,
  `user_contact` varchar(100) NOT NULL,
  `user_address` varchar(100) NOT NULL,
  `place_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbl_user`
--

INSERT INTO `tbl_user` (`user_id`, `user_name`, `user_email`, `user_password`, `user_contact`, `user_address`, `place_id`) VALUES
(5, 'firos muhammed', 'firos123@email.com', '123', '9995954845', 'indhira nagar\r\ndelhi', 3);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbl_admin`
--
ALTER TABLE `tbl_admin`
  ADD PRIMARY KEY (`admin_id`);

--
-- Indexes for table `tbl_baker`
--
ALTER TABLE `tbl_baker`
  ADD PRIMARY KEY (`baker_id`);

--
-- Indexes for table `tbl_booking`
--
ALTER TABLE `tbl_booking`
  ADD PRIMARY KEY (`booking_id`);

--
-- Indexes for table `tbl_brand`
--
ALTER TABLE `tbl_brand`
  ADD PRIMARY KEY (`brand_id`);

--
-- Indexes for table `tbl_cart`
--
ALTER TABLE `tbl_cart`
  ADD PRIMARY KEY (`cart_id`);

--
-- Indexes for table `tbl_category`
--
ALTER TABLE `tbl_category`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `tbl_chat`
--
ALTER TABLE `tbl_chat`
  ADD PRIMARY KEY (`chat_id`);

--
-- Indexes for table `tbl_complaint`
--
ALTER TABLE `tbl_complaint`
  ADD PRIMARY KEY (`complaint_id`);

--
-- Indexes for table `tbl_deliveryaddress`
--
ALTER TABLE `tbl_deliveryaddress`
  ADD PRIMARY KEY (`address_id`);

--
-- Indexes for table `tbl_district`
--
ALTER TABLE `tbl_district`
  ADD PRIMARY KEY (`district_id`);

--
-- Indexes for table `tbl_feedback`
--
ALTER TABLE `tbl_feedback`
  ADD PRIMARY KEY (`feedback_id`);

--
-- Indexes for table `tbl_flavour`
--
ALTER TABLE `tbl_flavour`
  ADD PRIMARY KEY (`flavour_id`);

--
-- Indexes for table `tbl_place`
--
ALTER TABLE `tbl_place`
  ADD PRIMARY KEY (`place_id`),
  ADD UNIQUE KEY `place_id` (`place_id`);

--
-- Indexes for table `tbl_product`
--
ALTER TABLE `tbl_product`
  ADD PRIMARY KEY (`product_id`);

--
-- Indexes for table `tbl_review`
--
ALTER TABLE `tbl_review`
  ADD PRIMARY KEY (`review_id`);

--
-- Indexes for table `tbl_shape`
--
ALTER TABLE `tbl_shape`
  ADD PRIMARY KEY (`shape_id`);

--
-- Indexes for table `tbl_type`
--
ALTER TABLE `tbl_type`
  ADD PRIMARY KEY (`type_id`);

--
-- Indexes for table `tbl_user`
--
ALTER TABLE `tbl_user`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbl_admin`
--
ALTER TABLE `tbl_admin`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `tbl_baker`
--
ALTER TABLE `tbl_baker`
  MODIFY `baker_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `tbl_booking`
--
ALTER TABLE `tbl_booking`
  MODIFY `booking_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `tbl_brand`
--
ALTER TABLE `tbl_brand`
  MODIFY `brand_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `tbl_cart`
--
ALTER TABLE `tbl_cart`
  MODIFY `cart_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `tbl_category`
--
ALTER TABLE `tbl_category`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `tbl_chat`
--
ALTER TABLE `tbl_chat`
  MODIFY `chat_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_complaint`
--
ALTER TABLE `tbl_complaint`
  MODIFY `complaint_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_deliveryaddress`
--
ALTER TABLE `tbl_deliveryaddress`
  MODIFY `address_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `tbl_district`
--
ALTER TABLE `tbl_district`
  MODIFY `district_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `tbl_feedback`
--
ALTER TABLE `tbl_feedback`
  MODIFY `feedback_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_flavour`
--
ALTER TABLE `tbl_flavour`
  MODIFY `flavour_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `tbl_place`
--
ALTER TABLE `tbl_place`
  MODIFY `place_id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `tbl_product`
--
ALTER TABLE `tbl_product`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tbl_review`
--
ALTER TABLE `tbl_review`
  MODIFY `review_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_shape`
--
ALTER TABLE `tbl_shape`
  MODIFY `shape_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `tbl_type`
--
ALTER TABLE `tbl_type`
  MODIFY `type_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbl_user`
--
ALTER TABLE `tbl_user`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
