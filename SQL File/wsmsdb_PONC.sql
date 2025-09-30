-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 16, 2024 at 03:28 PM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 8.2.0

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `wsmsdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbladmin`
--

CREATE TABLE `tbladmin` (
  `ID` int(10) NOT NULL,
  `AdminName` varchar(120) DEFAULT NULL,
  `UserName` varchar(120) DEFAULT NULL,
  `MobileNumber` bigint(10) DEFAULT NULL,
  `Email` varchar(120) DEFAULT NULL,
  `Password` varchar(120) DEFAULT NULL,
  `AdminRegdate` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbladmin`
--

INSERT INTO `tbladmin` (`ID`, `AdminName`, `UserName`, `MobileNumber`, `Email`, `Password`, `AdminRegdate`) VALUES
(1, 'Admin', 'admin', 7889898015, 'admin@gmail.com', '21232f297a57a5a743894a0e4a801fc3', '2024-03-16 06:41:27');

-- --------------------------------------------------------

--
-- Table structure for table `tblcart`
--

CREATE TABLE `tblcart` (
  `ID` int(10) NOT NULL,
  `UserId` char(10) DEFAULT NULL,
  `BottleId` char(10) DEFAULT NULL,
  `IsOrderPlaced` int(11) DEFAULT NULL,
  `OrderNumber` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblcart`
--

INSERT INTO `tblcart` (`ID`, `UserId`, `BottleId`, `IsOrderPlaced`, `OrderNumber`) VALUES
(1, '1', '5', 1, '558348635'),
(2, '1', '1', 1, '697833200'),
(3, '1', '1', 1, '499828956'),
(4, '1', '5', 1, '499828956'),
(5, '1', '6', 1, '499828956'),
(6, '2', '1', 1, '634975972'),
(7, '2', '4', 1, '634975972'),
(9, '1', '5', 1, '117204599'),
(10, '1', '5', 1, '117204599'),
(14, '1', '2', 1, '263880631'),
(15, '1', '5', 1, '263880631'),
(18, '3', '2', 1, '983739274'),
(20, '3', '8', 1, '983739274'),
(21, '3', '6', 1, '983739274'),
(22, '4', '1', 1, '340827311'),
(24, '4', '7', 1, '340827311'),
(26, '5', '12', 1, '254862851'),
(27, '5', '10', 1, '254862851'),
(28, '6', '8', 1, '871769508'),
(29, '6', '6', 1, '871769508');

-- --------------------------------------------------------

--
-- Table structure for table `tblcompany`
--

CREATE TABLE `tblcompany` (
  `ID` int(10) NOT NULL,
  `CompanyName` varchar(120) DEFAULT NULL,
  `CompanyImage` varchar(120) DEFAULT NULL,
  `CompanyRegdate` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblcompany`
--

INSERT INTO `tblcompany` (`ID`, `CompanyName`, `CompanyImage`, `CompanyRegdate`) VALUES
(1, 'Aquafina', '284727d73f31a112ab3773d6e84d92ff.png', '2024-03-16 06:41:27'),
(2, 'Dasani', '8e6e8c34178f5b7a91f1766f150796f7.jpg', '2024-03-16 06:41:27'),
(3, 'Nestle Waters', 'cdfcb8c13e33a5ddc5a24b0675e91d7c.jpg', '2024-03-16 06:41:27'),
(4, 'Glaceau SmartWater', '7ab7243ec16d3d4bbee4c59bd7479ebb.jpg', '2024-03-16 06:41:27'),
(5, 'Poland Spring', '34795dc08ff81897943880e9c5468e51.jpg', '2024-03-16 06:41:27'),
(6, 'Natural Water', '7ba6cecbd8a8cebb9440192c8d717f8a.jpg', '2024-03-16 06:41:27'),
(7, 'Bisleri', 'fb5363a294b10ad27e959c6084ec03bf.jpg', '2024-03-16 06:41:27'),
(8, 'Bailey', 'ac1cc25e4ab0ccd982b876b37b4a8859.png', '2024-03-16 06:41:27'),
(9, 'Himalayan', '495b3e480c45994373d9391fb8733a62.png', '2024-03-16 06:41:27'),
(10, 'Kinley', 'c26be60cfd1ba40772b5ac48b95ab19b.png', '2024-03-16 06:41:27'),
(14, 'Bailley', '8ab022605b4333dfd966923999324667.jpg', '2024-03-16 14:03:13');

-- --------------------------------------------------------

--
-- Table structure for table `tblnews`
--

CREATE TABLE `tblnews` (
  `ID` int(10) NOT NULL,
  `Title` varchar(200) DEFAULT NULL,
  `Description` mediumtext DEFAULT NULL,
  `NewsDate` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblnews`
--

INSERT INTO `tblnews` (`ID`, `Title`, `Description`, `NewsDate`) VALUES
(1, 'Price of Biselri Increase', '2 Rs Price increases on bisleri bottles.                ', '2024-03-16 06:41:27'),
(2, 'How Much Water Should You Drink Per Day?', '<p style=\"box-sizing: inherit; margin-bottom: 25px; font-size: 18px; line-height: 26px; padding-top: 0px; color: rgb(35, 31, 32); font-family: &quot;Proxima Nova&quot;, system-ui, sans-serif;\">The body is about 60% water, give or take.</p><p style=\"box-sizing: inherit; margin-bottom: 25px; margin-top: 25px; font-size: 18px; line-height: 26px; color: rgb(35, 31, 32); font-family: &quot;Proxima Nova&quot;, system-ui, sans-serif;\">You are constantly losing water from your body, primarily via urine and sweat. To prevent dehydration, you need to drink adequate amounts of water.</p><p style=\"box-sizing: inherit; margin-bottom: 25px; margin-top: 25px; font-size: 18px; line-height: 26px; color: rgb(35, 31, 32); font-family: &quot;Proxima Nova&quot;, system-ui, sans-serif;\">There are many different opinions on how much water you should be drinking every day.</p><p style=\"box-sizing: inherit; margin-bottom: 25px; margin-top: 25px; font-size: 18px; line-height: 26px; color: rgb(35, 31, 32); font-family: &quot;Proxima Nova&quot;, system-ui, sans-serif;\">Health authorities commonly recommend eight 8-ounce glasses, which equals about 2 liters, or half a gallon. This is called the 8Ã—8 rule and is very easy to remember.</p><p style=\"box-sizing: inherit; margin-bottom: 25px; margin-top: 25px; font-size: 18px; line-height: 26px; color: rgb(35, 31, 32); font-family: &quot;Proxima Nova&quot;, system-ui, sans-serif;\">However, some health gurus believe that you need to sip on water constantly throughout the day, even when youâ€™re not thirsty.</p><p style=\"box-sizing: inherit; margin-bottom: 25px; margin-top: 25px; font-size: 18px; line-height: 26px; color: rgb(35, 31, 32); font-family: &quot;Proxima Nova&quot;, system-ui, sans-serif;\">As with most things, this depends on the individual. Many factors (both internal and external) ultimately affect your need for water.</p><p style=\"box-sizing: inherit; margin-bottom: 25px; margin-top: 25px; font-size: 18px; line-height: 26px; color: rgb(35, 31, 32); font-family: &quot;Proxima Nova&quot;, system-ui, sans-serif;\">This article takes a look at some water intake studies to separate fact from fiction and explains how to easily match water intake to your individual needs.</p>        ', '2024-03-16 06:41:27'),
(3, 'Does Water Intake Affect Energy Levels and Brain Function?', '<p style=\"box-sizing: inherit; margin-bottom: 25px; margin-top: 25px; font-size: 18px; line-height: 26px; color: rgb(35, 31, 32); font-family: &quot;Proxima Nova&quot;, system-ui, sans-serif;\">Many people claim that if you donâ€™t stay hydrated throughout the day, your energy levels and brain function start to suffer.</p><div><br></div>        ', '2024-03-16 06:41:27'),
(4, 'Does Drinking a Lot of Water Help You Lose Weight?', '<p style=\"box-sizing: inherit; margin-bottom: 25px; margin-top: 25px; font-size: 18px; line-height: 26px; color: rgb(35, 31, 32); font-family: &quot;Proxima Nova&quot;, system-ui, sans-serif;\">There are many claims that increased water intake may reduce body weight by increasing your metabolism and reducing your appetite.</p><div><br></div>        ', '2024-03-16 06:41:27'),
(5, 'Price of Biselri Increases', 'Prices of water bottle increase', '2024-03-16 06:41:27'),
(8, 'Bailley Botels are available ', '<span style=\"font-family: Poppins, arial;\">Bailley is a packaged drinking water brand owned by Parle Agro. It was launched in 1993 and is known as a trusted brand in the country. It is a symbol of purity and is widely loved for being a safe source of drinking water. This brand has 52 state-of-the-art bottling plants across the country and is known for delivering service for different needs and occasions.</span>        ', '2024-03-16 14:27:10');

-- --------------------------------------------------------

--
-- Table structure for table `tblorderaddresses`
--

CREATE TABLE `tblorderaddresses` (
  `ID` int(10) NOT NULL,
  `UserId` char(100) DEFAULT NULL,
  `MobileNumber` bigint(10) NOT NULL,
  `Ordernumber` char(100) DEFAULT NULL,
  `BottleQty` int(10) NOT NULL,
  `Flatnobuldngno` varchar(120) DEFAULT NULL,
  `StreetName` varchar(120) DEFAULT NULL,
  `Area` varchar(120) DEFAULT NULL,
  `Landmark` varchar(120) DEFAULT NULL,
  `City` varchar(120) DEFAULT NULL,
  `OrderTime` timestamp NOT NULL DEFAULT current_timestamp(),
  `OrderFinalStatus` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblorderaddresses`
--

INSERT INTO `tblorderaddresses` (`ID`, `UserId`, `MobileNumber`, `Ordernumber`, `BottleQty`, `Flatnobuldngno`, `StreetName`, `Area`, `Landmark`, `City`, `OrderTime`, `OrderFinalStatus`) VALUES
(1, '1', 7879797979, '558348635', 1, 'B-150', 'Jamner Road', 'Behind College ', 'Near Hanuman Mandir', 'Bhusawal', '2024-03-16 06:41:27', 'Bottle Delivered'),
(10, '6', 8569745896, '871769508', 0, 'Building No 456', 'Near Gajanan Maharaj Temple', 'Shanti Nagar', 'NA', 'Bhusawal', '2024-03-16 13:52:13', 'Bottle Delivered');

-- --------------------------------------------------------

--
-- Table structure for table `tblpage`
--

CREATE TABLE `tblpage` (
  `ID` int(10) NOT NULL,
  `PageType` varchar(200) DEFAULT NULL,
  `PageTitle` mediumtext DEFAULT NULL,
  `PageDescription` mediumtext DEFAULT NULL,
  `Email` varchar(200) NOT NULL,
  `MobileNumber` bigint(10) NOT NULL,
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblpage`
--

INSERT INTO `tblpage` (`ID`, `PageType`, `PageTitle`, `PageDescription`, `Email`, `MobileNumber`, `UpdationDate`) VALUES
(1, 'aboutus', 'About Us', '                <b>        Our Mission is to deliver pure water at the tap of a button.</b><div>Potable water being one of the most critical needs of mankind, next to oxygen, triggered our journey to deliver pure &amp; hygienic drinking water at the doorstep of every resident at an affordable price, quality &amp; timely service.<br></div><div><br></div>', '', 0, '2024-03-16 06:41:27'),
(2, 'contactus', 'Contact Us', '                <div>#890 CFG Apartment, Mayur Vihar, Bhusawal - MS India.<br></div><div>&nbsp;</div>', 'info@gmail.com', 8988858695, '2024-03-16 13:39:38');

-- --------------------------------------------------------

--
-- Table structure for table `tbltracking`
--

CREATE TABLE `tbltracking` (
  `ID` int(10) NOT NULL,
  `OrderId` char(100) DEFAULT NULL,
  `remark` varchar(200) DEFAULT NULL,
  `status` char(100) DEFAULT NULL,
  `StatusDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `OrderCanclledByUser` int(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbltracking`
--

INSERT INTO `tbltracking` (`ID`, `OrderId`, `remark`, `status`, `StatusDate`, `OrderCanclledByUser`) VALUES
(1, '558348635', 'Order Accepted', 'Order Accept', '2024-03-16 06:41:27', NULL),
(2, '558348635', 'Delivery person on the way', 'Order On its Way', '2024-03-16 06:41:27', NULL),
(3, '558348635', 'Delivery person on the way', 'Order On its Way', '2024-03-16 06:41:27', NULL),
(4, '558348635', 'Bottle has been deliverd', 'Bottle Delivered', '2024-03-16 06:41:27', NULL),
(21, '871769508', 'OK Your Order is Accepted', 'Order Accept', '2024-03-16 14:19:09', NULL),
(22, '871769508', 'On the way', 'Order On its Way', '2024-03-16 14:20:16', NULL),
(23, '871769508', 'Order Delivered', 'Bottle Delivered', '2024-03-16 14:21:36', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tbluser`
--

CREATE TABLE `tbluser` (
  `ID` int(10) NOT NULL,
  `FullName` varchar(120) DEFAULT NULL,
  `MobileNo` bigint(10) DEFAULT NULL,
  `Email` varchar(120) DEFAULT NULL,
  `Password` varchar(120) DEFAULT NULL,
  `RegDate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbluser`
--

INSERT INTO `tbluser` (`ID`, `FullName`, `MobileNo`, `Email`, `Password`, `RegDate`) VALUES
(1, 'Sushil Patil', 8956457896, 'sushil@gmail.com', '202cb962ac59075b964b07152d234b70', '2024-03-16 06:41:27'),
(2, 'Rajesh Singh', 6546546546, 'raj@gmail.com', '202cb962ac59075b964b07152d234b70', '2024-03-16 06:41:27'),
(3, 'Hemant Patil', 7896520145, 'hemant@gmail.com', '5c428d8875d2948607f3e3fe134d71b4', '2024-03-16 06:41:27'),
(4, 'Naman Mahajan', 8242347236, 'naman@gmail.com', 'f925916e2754e5e03f75dd58a5733251', '2024-03-16 06:41:27'),
(5, 'Tushar Zope', 9658632014, 'tushar@gmail.com', 'f925916e2754e5e03f75dd58a5733251', '2024-03-16 06:41:27'),
(6, 'Suresh Jangale', 8569745896, 'suresh@gmail.com', 'ee11cbb19052e40b07aac0ca060c23ee', '2024-03-16 13:45:01');

-- --------------------------------------------------------

--
-- Table structure for table `tblwaterbottle`
--

CREATE TABLE `tblwaterbottle` (
  `ID` int(10) NOT NULL,
  `CompanyName` varchar(120) DEFAULT NULL,
  `BottleSize` varchar(120) DEFAULT NULL,
  `Price` int(10) DEFAULT NULL,
  `Image` varchar(120) DEFAULT NULL,
  `BottleEntrydate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblwaterbottle`
--

INSERT INTO `tblwaterbottle` (`ID`, `CompanyName`, `BottleSize`, `Price`, `Image`, `BottleEntrydate`) VALUES
(1, 'Bisleri', '1 ltr', 15, 'bcec4c949f554a4d62387b03422a7b29.jpg', '2024-03-16 06:41:27'),
(2, 'Bisleri', '1 ltr', 20, 'aa83b2bb503ecb8ae132c99e36261e93.jpg', '2024-03-16 06:41:27'),
(3, 'Bisleri', '2 ltr', 30, '9917ee175c3e4d653c37f5306be3aed8.jpg', '2024-03-16 06:41:27'),
(4, 'Bisleri', '5 ltr', 45, 'e529f972de9a367e1b86d01a2cd050aa.jpg', '2024-03-16 06:41:27'),
(5, 'Bisleri', '10 ltr', 65, '07b75328fb7163e6d092debc690179d1.jpg', '2024-03-16 06:41:27'),
(6, 'Bisleri', '20 ltr', 80, '8bfa9ff68bd102311302b1b1935c2ebd.jpg', '2024-03-16 06:41:27'),
(7, 'Aquafina', '20 ltr', 75, 'aa3645e5bd0ee1800220c23e518b89cb.jpg', '2024-03-16 06:41:27'),
(8, 'Dasani', '2 ltr', 75, 'c2ccda13298200d9ee50da88c86f7d64.jpg', '2024-03-16 06:41:27'),
(9, 'Aquafina', '500 ml', 440, '8c5413e3cd91ad32f98eb048f1a8fc93.jpg', '2024-03-16 06:41:27'),
(10, 'Aquafina', '20 ltr', 200, '8c5413e3cd91ad32f98eb048f1a8fc93.jpg', '2024-03-16 06:41:27'),
(12, 'Bisleri', '10 ltr', 77, 'b526bbb140d07fc1199d184cf04a9be4.jpg', '2024-03-16 06:41:27'),
(13, 'Bailley', '1 ltr', 20, 'a4e31c2ef5e0d4c85aaac2c017952e44.jpg', '2024-03-16 14:11:46');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbladmin`
--
ALTER TABLE `tbladmin`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblcart`
--
ALTER TABLE `tblcart`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblcompany`
--
ALTER TABLE `tblcompany`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblnews`
--
ALTER TABLE `tblnews`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblorderaddresses`
--
ALTER TABLE `tblorderaddresses`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `Ordernumber` (`Ordernumber`);

--
-- Indexes for table `tblpage`
--
ALTER TABLE `tblpage`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tbltracking`
--
ALTER TABLE `tbltracking`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tbluser`
--
ALTER TABLE `tbluser`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblwaterbottle`
--
ALTER TABLE `tblwaterbottle`
  ADD PRIMARY KEY (`ID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbladmin`
--
ALTER TABLE `tbladmin`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblcart`
--
ALTER TABLE `tblcart`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `tblcompany`
--
ALTER TABLE `tblcompany`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `tblnews`
--
ALTER TABLE `tblnews`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `tblorderaddresses`
--
ALTER TABLE `tblorderaddresses`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `tblpage`
--
ALTER TABLE `tblpage`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbltracking`
--
ALTER TABLE `tbltracking`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `tbluser`
--
ALTER TABLE `tbluser`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `tblwaterbottle`
--
ALTER TABLE `tblwaterbottle`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
