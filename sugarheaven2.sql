-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Jul 15, 2023 at 07:54 AM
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
-- Database: `sugarheaven2`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `creationDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `updationDate` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`, `creationDate`, `updationDate`) VALUES
(1, 'admin', '21232f297a57a5a743894a0e4a801fc3', '2023-01-24 16:21:18', '21-06-2023 08:27:55 PM');

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `categoryName` varchar(255) DEFAULT NULL,
  `categoryDescription` longtext DEFAULT NULL,
  `creationDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `updationDate` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `categoryName`, `categoryDescription`, `creationDate`, `updationDate`) VALUES
(3, 'Birthdays', 'For Birthday', '2023-01-24 19:17:37', '30-01-2023 12:22:24 AM'),
(4, 'Wedding', 'For Wedding', '2023-01-24 19:19:32', ''),
(5, 'Anniversary', 'Anniversary Celebrations', '2023-01-24 19:19:54', ''),
(6, 'Party', 'Party Cakes', '2023-02-20 19:18:52', '');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `userId` int(11) DEFAULT NULL,
  `productId` varchar(255) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `orderDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `paymentMethod` varchar(50) DEFAULT NULL,
  `orderStatus` varchar(55) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `userId`, `productId`, `quantity`, `orderDate`, `paymentMethod`, `orderStatus`) VALUES
(16, 6, '23', 1, '2023-06-27 14:25:51', 'COD', 'Delivered'),
(17, 6, '27', 2, '2023-06-28 06:11:39', 'COD', 'Delivered'),
(18, 6, '26', 1, '2023-06-28 06:27:56', 'COD', 'in Process'),
(26, 6, '27', 1, '2023-07-05 19:46:22', 'Debit / Credit card', NULL),
(27, 6, '27', 1, '2023-07-06 01:55:20', 'Debit / Credit card', NULL),
(28, 6, '27', 1, '2023-07-06 02:07:05', 'Debit / Credit card', NULL),
(29, 6, '27', 1, '2023-07-06 02:08:37', 'COD', NULL),
(30, 6, '27', 1, '2023-07-06 02:13:46', 'COD', 'in Process');

-- --------------------------------------------------------

--
-- Table structure for table `ordertrackhistory`
--

CREATE TABLE `ordertrackhistory` (
  `id` int(11) NOT NULL,
  `orderId` int(11) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `remark` mediumtext DEFAULT NULL,
  `postingDate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `ordertrackhistory`
--

INSERT INTO `ordertrackhistory` (`id`, `orderId`, `status`, `remark`, `postingDate`) VALUES
(10, 16, 'in Process', 'Your cake will be delivered soon!', '2023-06-27 14:27:22'),
(11, 16, 'Delivered', 'Your cake have been successfully delivered to your doorstep, Thankyou for purchasing with us.', '2023-06-27 14:28:49'),
(12, 17, 'in Process', 'Your order in process', '2023-06-28 06:12:55'),
(13, 17, 'Delivered', 'Your order has been delivered. Happy eating!', '2023-06-28 06:14:41'),
(14, 18, 'in Process', 'Will process soon', '2023-06-28 06:28:29'),
(15, 30, 'in Process', 'In process', '2023-07-06 02:14:23');

-- --------------------------------------------------------

--
-- Table structure for table `pato_contactusinfo`
--

CREATE TABLE `pato_contactusinfo` (
  `id` int(11) NOT NULL,
  `Address` tinytext DEFAULT NULL,
  `EmailId` varchar(255) DEFAULT NULL,
  `ContactNo` char(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `pato_contactusinfo`
--

INSERT INTO `pato_contactusinfo` (`id`, `Address`, `EmailId`, `ContactNo`) VALUES
(1, '43000, SELANGOR', 'sugarheaven@gmail.com', '0173013609');

-- --------------------------------------------------------

--
-- Table structure for table `pato_employees`
--

CREATE TABLE `pato_employees` (
  `national_id` varchar(10) NOT NULL,
  `employee_name` varchar(50) NOT NULL,
  `birth_place` varchar(30) NOT NULL,
  `birth_date` varchar(30) NOT NULL,
  `address` varchar(50) NOT NULL,
  `telephone` varchar(10) NOT NULL,
  `department` varchar(15) NOT NULL,
  `status` varchar(15) NOT NULL,
  `username` varchar(15) NOT NULL,
  `password` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `pato_employees`
--

INSERT INTO `pato_employees` (`national_id`, `employee_name`, `birth_place`, `birth_date`, `address`, `telephone`, `department`, `status`, `username`, `password`) VALUES
('2030/235', 'Aiman', 'Selangor', '2003-03-3', 'Bandar Baru Bangi', '0173013609', 'Leader', 'Tetap', 'admin', '7ca20b848d47710');

-- --------------------------------------------------------

--
-- Table structure for table `pato_pages`
--

CREATE TABLE `pato_pages` (
  `id` int(11) NOT NULL,
  `PageName` varchar(255) DEFAULT NULL,
  `type` varchar(255) NOT NULL DEFAULT '',
  `detail` longtext NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `pato_pages`
--

INSERT INTO `pato_pages` (`id`, `PageName`, `type`, `detail`) VALUES
(1, 'aboutus', 'aboutus', 'aboutus');

-- --------------------------------------------------------

--
-- Table structure for table `pato_subscribers`
--

CREATE TABLE `pato_subscribers` (
  `id` int(11) NOT NULL,
  `SubscriberEmail` varchar(120) DEFAULT NULL,
  `PostingDate` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `pato_subscribers`
--

INSERT INTO `pato_subscribers` (`id`, `SubscriberEmail`, `PostingDate`) VALUES
(2, 'aiman@gmail.com', '2023-06-14 18:31:20'),
(3, 'khalis@gmail.com', '2023-06-15 06:00:36');

-- --------------------------------------------------------

--
-- Table structure for table `productreviews`
--

CREATE TABLE `productreviews` (
  `id` int(11) NOT NULL,
  `productId` int(11) DEFAULT NULL,
  `quality` int(11) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `value` int(11) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `summary` varchar(255) DEFAULT NULL,
  `review` longtext DEFAULT NULL,
  `reviewDate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `productreviews`
--

INSERT INTO `productreviews` (`id`, `productId`, `quality`, `price`, `value`, `name`, `summary`, `review`, `reviewDate`) VALUES
(5, 23, 4, 4, 4, 'Aiman', 'Very Good', 'The cake is very good and not too sweet', '2023-06-27 14:24:07'),
(6, 27, 3, 3, 3, 'madam rubiah', 'Good', 'Sweet like me ', '2023-06-28 06:20:08');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category` int(11) NOT NULL,
  `subCategory` int(11) DEFAULT NULL,
  `productName` varchar(255) DEFAULT NULL,
  `productCompany` varchar(255) DEFAULT NULL,
  `productPrice` int(11) DEFAULT NULL,
  `productPriceBeforeDiscount` int(11) DEFAULT NULL,
  `productDescription` longtext DEFAULT NULL,
  `productImage1` varchar(255) DEFAULT NULL,
  `productImage2` varchar(255) DEFAULT NULL,
  `productImage3` varchar(255) DEFAULT NULL,
  `shippingCharge` int(11) DEFAULT NULL,
  `productAvailability` varchar(255) DEFAULT NULL,
  `postingDate` timestamp NULL DEFAULT current_timestamp(),
  `updationDate` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category`, `subCategory`, `productName`, `productCompany`, `productPrice`, `productPriceBeforeDiscount`, `productDescription`, `productImage1`, `productImage2`, `productImage3`, `shippingCharge`, `productAvailability`, `postingDate`, `updationDate`) VALUES
(24, 4, 15, 'Premium Wedding Cake', 'Aiman', 400, 500, 'Wedding \r\nWeighs 3Kg\r\nBrown', 'weddingcake.jpg', 'weddingcake.jpg', 'weddingcake.jpg', 300, 'In Stock', '2023-06-20 15:54:27', NULL),
(25, 6, 16, 'Party Cake', 'Aiman', 500, 600, 'Weighs 2KG\r\nBrown In Color\r\n', 'good.png', 'Screenshot at 2020-08-30 21-38-31.png', 'Screenshot at 2020-08-30 21-41-39.png', 200, 'In Stock', '2023-06-20 10:42:41', NULL),
(26, 5, 15, 'Annivessary Cake', 'Aiman', 550, 700, 'Weight 5Kgs\nColor White\nCustomized', 'anniversary.jpg', 'anniversary2.jpg', 'anniversary.jpg', 300, 'In Stock', '2023-06-20 11:12:48', NULL),
(27, 3, 13, 'Birthday Cake', 'Aiman', 350, 600, 'Weighs 2Kgs\r\nBrown in Color\r\nCustomized name', 'image.jpeg', 'Best-Birthday-Cake-with-milk-chocolate-buttercream-SQUARE.jpg', 'black-forest-cake-thumb.jpg', 200, 'In Stock', '2023-06-19 16:06:28', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `subcategory`
--

CREATE TABLE `subcategory` (
  `id` int(11) NOT NULL,
  `categoryid` int(11) DEFAULT NULL,
  `subcategory` varchar(255) DEFAULT NULL,
  `creationDate` timestamp NULL DEFAULT current_timestamp(),
  `updationDate` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `subcategory`
--

INSERT INTO `subcategory` (`id`, `categoryid`, `subcategory`, `creationDate`, `updationDate`) VALUES
(13, 3, 'Customized name', '2020-08-31 15:31:04', '01-09-2020 01:53:23 PM'),
(14, 3, 'No Name', '2020-08-31 15:32:43', NULL),
(15, 5, 'Premium Quality', '2020-08-31 15:33:26', NULL),
(16, 4, 'Normal Quality', '2020-08-31 15:33:39', NULL),
(17, 5, 'Large', '2020-08-31 15:34:11', NULL),
(18, 5, 'Medium', '2020-08-31 15:34:21', NULL),
(19, 6, 'Large', '2020-08-31 15:34:33', NULL),
(20, 6, 'Medium', '2020-08-31 15:34:49', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `userlog`
--

CREATE TABLE `userlog` (
  `id` int(11) NOT NULL,
  `userEmail` varchar(255) DEFAULT NULL,
  `userip` binary(16) DEFAULT NULL,
  `loginTime` timestamp NULL DEFAULT current_timestamp(),
  `logout` varchar(255) DEFAULT NULL,
  `status` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `userlog`
--

INSERT INTO `userlog` (`id`, `userEmail`, `userip`, `loginTime`, `logout`, `status`) VALUES
(34, 'aiman123@gmail.com', 0x3a3a3100000000000000000000000000, '2023-06-27 13:59:10', NULL, 0),
(35, 'khalis@gmail.com', 0x3a3a3100000000000000000000000000, '2023-06-27 14:01:09', '27-06-2023 07:31:11 PM', 1),
(36, 'aiman@gmail.com', 0x3a3a3100000000000000000000000000, '2023-06-27 14:06:57', NULL, 1),
(37, 'aiman@gmail.com', 0x3a3a3100000000000000000000000000, '2023-06-27 14:30:35', '28-06-2023 11:35:30 AM', 1),
(38, 'aiman@gmail.com', 0x3a3a3100000000000000000000000000, '2023-06-28 06:11:25', NULL, 1),
(39, 'aiman123@gmail.com', 0x3a3a3100000000000000000000000000, '2023-07-05 11:09:36', NULL, 0),
(40, 'aiman123@gmail.com', 0x3a3a3100000000000000000000000000, '2023-07-05 11:09:43', NULL, 0),
(41, 'aiman@gmail.com', 0x3a3a3100000000000000000000000000, '2023-07-05 11:09:53', '05-07-2023 06:37:06 PM', 1),
(42, 'aiman@gmail.com', 0x3a3a3100000000000000000000000000, '2023-07-05 14:50:58', NULL, 1),
(43, 'aiman@gmail.com', 0x3a3a3100000000000000000000000000, '2023-07-05 17:24:49', '06-07-2023 07:31:22 AM', 1),
(44, 'aiman@gmail.com', 0x3a3a3100000000000000000000000000, '2023-07-06 02:02:58', '06-07-2023 07:45:09 AM', 1);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `contactno` bigint(11) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `shippingAddress` longtext DEFAULT NULL,
  `shippingState` varchar(255) DEFAULT NULL,
  `shippingCity` varchar(255) DEFAULT NULL,
  `shippingPincode` int(11) DEFAULT NULL,
  `billingAddress` longtext DEFAULT NULL,
  `billingState` varchar(255) DEFAULT NULL,
  `billingCity` varchar(255) DEFAULT NULL,
  `billingPincode` int(11) DEFAULT NULL,
  `regDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `updationDate` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `contactno`, `password`, `shippingAddress`, `shippingState`, `shippingCity`, `shippingPincode`, `billingAddress`, `billingState`, `billingCity`, `billingPincode`, `regDate`, `updationDate`) VALUES
(6, 'Aiman', 'aiman@gmail.com', 173013609, '24775f4c046499d6494654258352495a', 'persiaran bestari', 'SELANGOR', 'cyberjaya', 63000, 'persiaran bestari', 'SELANGOR', 'cyberjaya', 63000, '2023-06-27 13:59:45', NULL),
(7, 'Khalis', 'khalis@gmail.com', 116531031, 'c02da128d249bd481a63194fa84e34e9', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2023-06-27 14:01:00', NULL),
(8, 'Ilman', 'ilman@gmail.com', 142307239, '8e633fe77acab4fdf3a7f45f29a2af91', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2023-06-27 14:01:41', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `wishlist`
--

CREATE TABLE `wishlist` (
  `id` int(11) NOT NULL,
  `userId` int(11) DEFAULT NULL,
  `productId` int(11) DEFAULT NULL,
  `postingDate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ordertrackhistory`
--
ALTER TABLE `ordertrackhistory`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pato_contactusinfo`
--
ALTER TABLE `pato_contactusinfo`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pato_pages`
--
ALTER TABLE `pato_pages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pato_subscribers`
--
ALTER TABLE `pato_subscribers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `productreviews`
--
ALTER TABLE `productreviews`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subcategory`
--
ALTER TABLE `subcategory`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `userlog`
--
ALTER TABLE `userlog`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `ordertrackhistory`
--
ALTER TABLE `ordertrackhistory`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `pato_contactusinfo`
--
ALTER TABLE `pato_contactusinfo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pato_pages`
--
ALTER TABLE `pato_pages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pato_subscribers`
--
ALTER TABLE `pato_subscribers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `productreviews`
--
ALTER TABLE `productreviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `subcategory`
--
ALTER TABLE `subcategory`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `userlog`
--
ALTER TABLE `userlog`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `wishlist`
--
ALTER TABLE `wishlist`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
