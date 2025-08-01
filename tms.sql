-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 22, 2025 at 02:19 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `tms`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `UserName` varchar(100) DEFAULT NULL,
  `Name` varchar(250) DEFAULT NULL,
  `EmailId` varchar(250) DEFAULT NULL,
  `MobileNumber` bigint(10) DEFAULT NULL,
  `Password` varchar(100) DEFAULT NULL,
  `updationDate` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `UserName`, `Name`, `EmailId`, `MobileNumber`, `Password`, `updationDate`) VALUES
(1, 'admin', 'Administrator ', 'addisu974@gmail.com', 251970792469, 'a6db23d7cdb65a03a327283531901350', '2024-01-10 11:18:49');

-- --------------------------------------------------------

--
-- Table structure for table `tblbooking`
--

CREATE TABLE `tblbooking` (
  `BookingId` int(11) NOT NULL,
  `PackageId` int(11) DEFAULT NULL,
  `UserEmail` varchar(100) DEFAULT NULL,
  `FromDate` varchar(100) DEFAULT NULL,
  `ToDate` varchar(100) DEFAULT NULL,
  `Comment` mediumtext DEFAULT NULL,
  `RegDate` timestamp NULL DEFAULT current_timestamp(),
  `status` int(11) DEFAULT NULL,
  `CancelledBy` varchar(5) DEFAULT NULL,
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblbooking`
--

INSERT INTO `tblbooking` (`BookingId`, `PackageId`, `UserEmail`, `FromDate`, `ToDate`, `Comment`, `RegDate`, `status`, `CancelledBy`, `UpdationDate`) VALUES
(1, 1, 'test@gmail.com', '2020-07-11', '2020-07-18', 'I want this package.', '2024-01-16 06:38:36', 2, 'u', '2024-01-30 05:18:29'),
(2, 2, 'test@gmail.com', '2020-07-10', '2020-07-13', 'There is some discount', '2024-01-17 06:43:25', 1, NULL, '2024-01-31 01:21:17'),
(3, 4, 'abir@gmail.com', '2020-07-11', '2020-07-15', 'When I get conformation', '2024-01-17 06:44:39', 2, 'a', '2024-01-30 05:18:52'),
(4, 2, 'test@gmail.com', '2024-02-02', '2024-02-08', 'NA', '2024-01-31 02:03:27', 1, NULL, '2024-01-31 06:35:08'),
(5, 3, 'test@gmail.com', '2024-01-31', '2024-02-05', 'please offer some discount', '2024-01-31 05:21:52', 0, NULL, NULL),
(6, 2, 'garima12@gmail.com', '2024-03-01', '2024-03-05', 'NA', '2024-02-03 13:04:33', 1, NULL, '2024-02-03 13:05:29');

-- --------------------------------------------------------

--
-- Table structure for table `tblenquiry`
--

CREATE TABLE `tblenquiry` (
  `id` int(11) NOT NULL,
  `FullName` varchar(100) DEFAULT NULL,
  `EmailId` varchar(100) DEFAULT NULL,
  `MobileNumber` char(10) DEFAULT NULL,
  `Subject` varchar(100) DEFAULT NULL,
  `Description` mediumtext DEFAULT NULL,
  `PostingDate` timestamp NULL DEFAULT current_timestamp(),
  `Status` int(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblenquiry`
--

INSERT INTO `tblenquiry` (`id`, `FullName`, `EmailId`, `MobileNumber`, `Subject`, `Description`, `PostingDate`, `Status`) VALUES
(2, 'Addisu Molla', 'addisu974@gmial.com', '0970792469', 'Enquiry', 'Any Offer for North Trip', '2024-01-18 06:31:38', 1),
(3, 'Jacaob', 'Jai@gmail.com', '1646689721', 'Any offer for North', 'Any Offer for north', '2024-01-19 06:32:41', 1),
(5, 'hohn Doe', 'John12@gmail.com', '142536254', 'Test Subject', 'this is for testing', '2024-02-03 13:07:50', 1),
(6, 'Addisu Agimas', 'addisu974@gmail.com', '0970792469', 'hotele', 'give a discount ', '2025-03-06 13:30:30', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tblissues`
--

CREATE TABLE `tblissues` (
  `id` int(11) NOT NULL,
  `UserEmail` varchar(100) DEFAULT NULL,
  `Issue` varchar(100) DEFAULT NULL,
  `Description` mediumtext DEFAULT NULL,
  `PostingDate` timestamp NULL DEFAULT current_timestamp(),
  `AdminRemark` mediumtext DEFAULT NULL,
  `AdminremarkDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblissues`
--

INSERT INTO `tblissues` (`id`, `UserEmail`, `Issue`, `Description`, `PostingDate`, `AdminRemark`, `AdminremarkDate`) VALUES
(7, 'test@gmail.com', 'Refund', 'I want my refund', '2024-01-25 06:56:29', NULL, '2024-01-30 05:20:14'),
(10, 'test@gmail.com', 'Other', 'Test Sample', '2024-01-31 05:24:40', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblpages`
--

CREATE TABLE `tblpages` (
  `id` int(11) NOT NULL,
  `type` varchar(255) DEFAULT '',
  `detail` longtext DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblpages`
--

INSERT INTO `tblpages` (`id`, `type`, `detail`) VALUES
(1, 'terms', '																																																		<h2><span style=\"font-weight: bold;\">1. Acceptance of Terms</span></h2><p><span style=\"font-weight: bold;\">By accessing or using the Tourism Management System (\"the System\"), you agree to comply with and be bound by these Terms of Use. If you do not agree to these terms, please refrain from using the System.</span></p><h2><span style=\"font-weight: bold;\">2. User Registration</span></h2><p><span style=\"font-weight: bold;\">To access certain features of the System, you may need to register and create an account. You agree to provide accurate, current, and complete information during the registration process and to update such information to keep it accurate, current, and complete.</span></p><h2><span style=\"font-weight: bold;\">3. Use of the System</span></h2><p><span style=\"font-weight: bold;\">You agree to use the System only for lawful purposes and in accordance with these Terms. You will not use the System in any way that violates any applicable local, national, or international law or regulation.</span></p><h2><span style=\"font-weight: bold;\">4. User Accounts</span></h2><p><span style=\"font-weight: bold;\">You are responsible for maintaining the confidentiality of your account information, including your password. You agree to notify us immediately of any unauthorized use of your account or any other breach of security.</span></p><h2><span style=\"font-weight: bold;\">5. Content Ownership</span></h2><p><span style=\"font-weight: bold;\">All content available through the System, including text, graphics, logos, and software, is the property of the tourism administration zone or its licensors and is protected by copyright, trademark, and other intellectual property laws.</span></p><h2><span style=\"font-weight: bold;\">6. Limitation of Liability</span></h2><p><span style=\"font-weight: bold;\">To the fullest extent permitted by law, the tourism administration zone will not be liable for any direct, indirect, incidental, special, or consequential damages arising from your use of the System.</span></p><h2><span style=\"font-weight: bold;\">7. Changes to Terms</span></h2><p><span style=\"font-weight: bold;\">We may revise these Terms of Use at any time by updating this page. Your continued use of the System after any changes indicates your acceptance of the new Terms.</span></p><h2><span style=\"font-weight: bold;\">8. Governing Law</span></h2><p align=\"justify\">\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n</p><p><span style=\"font-weight: bold;\">These Terms shall be governed by and construed in accordance with the laws of the jurisdiction in which the tourism administration zone operates.</span></p>\r\n										\r\n										\r\n										\r\n										\r\n										'),
(2, 'privacy', '<h2><span style=\"font-weight: bold;\">1. Introduction</span></h2>\r\n<p><span style=\"font-weight: bold;\">&nbsp;we are committed to protecting your privacy. This Privacy Policy outlines how we collect, use, and safeguard your information when you use the Tourism Management System (\"the System\").</span></p>\r\n<h2><span style=\"font-weight: bold;\">2. Information We Collect</span></h2>\r\n<p><span style=\"font-weight: bold;\">We may collect personal information from you when you:</span></p>\r\n<ul>\r\n<li><span style=\"font-weight: bold;\">Register for an account</span></li>\r\n<li><span style=\"font-weight: bold;\">Make a booking or reservation</span></li>\r\n<li><span style=\"font-weight: bold;\">Subscribe to our newsletters</span></li>\r\n<li><span style=\"font-weight: bold;\">Contact us for support</span></li>\r\n</ul>\r\n<p><span style=\"font-weight: bold;\">The information we may collect includes:</span></p>\r\n<ul>\r\n<li><span style=\"font-weight: bold;\">Name</span></li>\r\n<li><span style=\"font-weight: bold;\">Email address</span></li>\r\n<li><span style=\"font-weight: bold;\">Phone number</span></li>\r\n<li><span style=\"font-weight: bold;\">Payment information (if applicable)</span></li>\r\n<li><span style=\"font-weight: bold;\">Any other information you provide</span></li>\r\n</ul>\r\n<h2><span style=\"font-weight: bold;\">3. How We Use Your Information</span></h2>\r\n<p><span style=\"font-weight: bold;\">We use your information for the following purposes:</span></p>\r\n<ul>\r\n<li><span style=\"font-weight: bold;\">To provide and manage our services</span></li>\r\n<li><span style=\"font-weight: bold;\">To process transactions and send you confirmations</span></li>\r\n<li><span style=\"font-weight: bold;\">To send you updates, newsletters, and promotional materials</span></li>\r\n<li><span style=\"font-weight: bold;\">To respond to your inquiries and provide customer support</span></li>\r\n<li><span style=\"font-weight: bold;\">To improve our services and user experience</span></li>\r\n</ul>\r\n<h2><span style=\"font-weight: bold;\">4. Data Security</span></h2>\r\n<p><span style=\"font-weight: bold;\">We implement reasonable security measures to protect your personal information from unauthorized access, use, or disclosure. However, no method of transmission over the Internet or electronic storage is 100% secure.</span></p>\r\n<h2><span style=\"font-weight: bold;\">5. Sharing Your Information</span></h2>\r\n<p><span style=\"font-weight: bold;\">We do not sell, trade, or otherwise transfer your personal information to outside parties without your consent, except to trusted third parties who assist us in operating our System or conducting our business, as long as those parties agree to keep this information confidential.</span></p>\r\n<h2><span style=\"font-weight: bold;\">6. Your Rights</span></h2>\r\n<p><span style=\"font-weight: bold;\">You have the right to:</span></p>\r\n<ul>\r\n<li><span style=\"font-weight: bold;\">Access the personal information we hold about you</span></li>\r\n<li><span style=\"font-weight: bold;\">Request corrections to your personal information</span></li>\r\n<li><span style=\"font-weight: bold;\">Request the deletion of your personal information</span></li>\r\n<li><span style=\"font-weight: bold;\">Withdraw consent to the processing of your information</span></li>\r\n</ul>\r\n<h2><span style=\"font-weight: bold;\">7. Changes to This Privacy Policy</span></h2>\r\n<p><span style=\"font-weight: bold;\">We may update this Privacy Policy from time to time. We will notify you of any changes by posting the new policy on this page and updating the effective date.</span></p>'),
(3, 'aboutus', '																																																		<div><br></div><p><span style=\"font-weight: bold;\">Welcome to the Tourism Management System for the Awi Administration Zone!</span></p>\r\n<p><span style=\"font-weight: bold;\">we are dedicated to promoting and enhancing tourism experiences within the Awi Administration Zone. Our mission is to connect travelers with the rich cultural heritage, stunning landscapes, and vibrant communities that make our region unique.</span></p>\r\n<h2><span style=\"font-weight: bold;\">Our Vision</span></h2>\r\n<p><span style=\"font-weight: bold;\">We envision a thriving tourism environment that benefits both visitors and local communities. Through our innovative platform, we aim to streamline travel planning, provide valuable information, and foster sustainable tourism practices.</span></p>\r\n<h2><span style=\"font-weight: bold;\">What We Offer</span></h2>\r\n<ul>\r\n<li><span style=\"font-weight: bold;\">Comprehensive Information: Discover attractions, activities, accommodations, and dining options tailored to your interests.</span></li>\r\n<li><span style=\"font-weight: bold;\">User-Friendly Platform: Easily navigate our system to plan your perfect trip with just a few clicks.</span></li>\r\n<li><span style=\"font-weight: bold;\">Community Engagement: We collaborate with local businesses and residents to ensure that tourism benefits everyone in the Awi Administration Zone.</span></li>\r\n</ul>\r\n<h2><span style=\"font-weight: bold;\">Our Commitment</span></h2>\r\n<p><span style=\"font-weight: bold;\">We are committed to providing exceptional service and support to both travelers and local stakeholders. Our team is passionate about showcasing the beauty and diversity of our region while promoting responsible tourism practices.</span></p>\r\n<p><span style=\"font-weight: bold;\">Thank you for choosing us as your guide to exploring the Awi Administration Zone. We look forward to helping you create unforgettable memories!</span></p>\r\n										\r\n										'),
(11, 'contact', '<h1><span style=\"font-weight: bold; font-family: Roboto, sans-serif; font-size: 16px;\">We’d love to hear from you! Whether you have questions, feedback, or need assistance, our team is here to help.</span></h1>\r\n<h2><span style=\"font-weight: bold;\">Get in Touch</span></h2>\r\n<p><span style=\"font-weight: bold;\">Email:<br>\r\nFor inquiries, please reach out to us at awitourism@gmail.com.</span></p>\r\n<p><span style=\"font-weight: bold;\">Phone:<br>\r\nYou can call us at 05823845678. Our support team is available 24/7.</span></p>\r\n<p><span style=\"font-weight: bold;\">Address:<br>\r\nVisit us at:<br>\r\nInjibara toun Awi&nbsp; Administration Zone building 207<br>Awi Administration Zone</span></p>\r\n<h2><span style=\"font-weight: bold;\">Follow Us</span></h2>\r\n<p><span style=\"font-weight: bold;\">Stay connected with us on social media for the latest updates and travel tips:</span></p>\r\n<ul>\r\n<li><span style=\"font-weight: bold;\">Facebook</span></li>\r\n<li><span style=\"font-weight: bold;\">Twitter</span></li>\r\n<li><span style=\"font-weight: bold;\">Instagram</span></li>\r\n</ul>\r\n<p><span style=\"font-weight: bold;\">We look forward to assisting you and helping you explore the beautiful Awi Administration Zone!</span></p>');

-- --------------------------------------------------------

--
-- Table structure for table `tbltourpackages`
--

CREATE TABLE `tbltourpackages` (
  `PackageId` int(11) NOT NULL,
  `PackageName` varchar(200) DEFAULT NULL,
  `PackageType` varchar(150) DEFAULT NULL,
  `PackageLocation` varchar(100) DEFAULT NULL,
  `PackagePrice` int(11) DEFAULT NULL,
  `PackageFetures` varchar(255) DEFAULT NULL,
  `PackageDetails` longtext DEFAULT NULL,
  `PackageImage` varchar(100) DEFAULT NULL,
  `Creationdate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tbltourpackages`
--

INSERT INTO `tbltourpackages` (`PackageId`, `PackageName`, `PackageType`, `PackageLocation`, `PackagePrice`, `PackageFetures`, `PackageDetails`, `PackageImage`, `Creationdate`, `UpdationDate`) VALUES
(1, 'Fang water fall', 'Group Package', 'Agew midir around tilili town', 6000, 'It has a free agent', 'Fang Waterfall, nestled in the Agew Tilil area of Ethiopia, is a breathtaking natural wonder that draws visitors with its stunning beauty and serene environment. Located in the Amhara region, this waterfall offers an enchanting escape into nature, making it a popular destination for both locals and tourists alike.\n\nThe waterfall is characterized by its impressive height and multiple tiers, creating a mesmerizing cascade that plunges into a lush landscape below. The surrounding area is rich in vegetation, providing a picturesque backdrop that enhances the overall experience. Visitors to Fang Waterfall are treated to a tranquil setting where the sounds of cascading water blend harmoniously with the rustling leaves, creating a peaceful atmosphere ideal for relaxation and reflection.', 'w1.jpg', '2024-07-15 05:21:58', '2025-07-21 00:15:22'),
(2, 'Discover Dangila town', 'Family Package', 'Dangila', 9000, 'Free Wi-fi, Free Breakfast, Free Pickup and drop facility ', 'Dangila: A Cultural and Economic Center in Ethiopia\r\nDangila is a prominent town located in the Agew Awi Zone of the Amhara region in Ethiopia. Known for its rich cultural heritage and strategic economic significance, Dangila serves as a vital hub for local communities and travelers alike.\r\n\r\nHistorical Background\r\nDangila has a deep historical significance, with roots tracing back to ancient times. The town has been influenced by various cultures and ethnic groups over the centuries, contributing to its diverse social fabric. This historical legacy is reflected in the town\'s architecture, traditions, and community practices.\r\n\r\nGeography and Climate\r\nSituated in a picturesque landscape, Dangila is surrounded by rolling hills and fertile agricultural land. The region enjoys a temperate climate, which supports the cultivation of various crops, including grains, vegetables, and fruits. This agricultural abundance plays a crucial role in the local economy.\r\n\r\nCultural Significance\r\nDangila is home to a mix of ethnic groups, primarily the Agew people. The town hosts numerous cultural events and festivals that celebrate local traditions, music, and dance. These gatherings not only preserve the cultural heritage of the community but also foster unity and social cohesion among residents.', 't1.png', '2024-07-15 05:21:58', '2025-07-22 00:17:34'),
(3, 'Agew horse festival', 'international', 'Injibara', 5000, 'Free Pickup and drop facility, Free Wi-fi , Free professional guide', 'The Agew Horse Festival is a vibrant cultural event that takes place in the Agew region of Ethiopia, showcasing the rich heritage and traditions of the Agew people. This festival is not only a celebration of equestrian skills but also a significant social event that fosters community bonds and cultural identity.\n\nHistorical Background\nThe origins of the Agew Horse Festival are deeply rooted in the customs and traditions of the Agew people. Horses have long been a symbol of status, strength, and community pride in this region. The festival serves as a way to honor these values while celebrating the bond between the community and their equine companions.', 'f4.png', '2024-07-15 05:21:58', '2025-07-21 00:39:09'),
(5, 'Discover dondor water fall', 'Friendship with Addisu', 'chagni', 4500, 'Free pick up and drop facility, Free Wi-fi, Free breakfast', 'Dondor, located in Chagni, a town in the Agew region of Ethiopia, is a notable cultural and historical site that reflects the rich heritage of the area. Known for its unique architecture and historical significance, Dondor serves as an important landmark for both locals and visitors.\n\nHistorical Significance\nDondor is often associated with the ancient traditions and histories of the Agew people. The site is believed to have played a role in the region\'s socio-political dynamics over the centuries. Its structures showcase traditional Ethiopian architectural styles, which are characterized by intricate designs and local materials.\n\nCultural Heritage\nThe cultural significance of Dondor extends beyond its physical structures. The site is a focal point for local festivals and gatherings, where community members celebrate their heritage through music, dance, and traditional rituals. These events offer a glimpse into the vibrant cultural practices of the Agew people, preserving their history and traditions for future generations.', 'dondor.png', '2024-07-02 05:21:58', '2025-07-21 00:34:34'),
(6, 'Discover Tilil town', 'Group', 'Tilil', 3500, 'Free Breakfast, Free Pick up drop facility', 'Tilil: A Cultural and Historical Site in Ethiopia\nTilil is a noteworthy town located in the Agew region of Ethiopia, known for its rich cultural heritage and historical significance. Situated within the Agew Awi Zone, Tilil serves as a vital center for local communities, reflecting the traditions and customs of the Agew people.\n\nHistorical Background\nTilil has a long and storied history, contributing to the cultural tapestry of the Agew region. The town has witnessed various historical events and influences, which have shaped its identity over the centuries. This rich history is evident in the local architecture, traditions, and community practices.\n\nGeography and Climate\nNestled among the rolling hills and fertile landscapes of the Agew region, Tilil enjoys a temperate climate ideal for agriculture. The surrounding area is characterized by rich soil, allowing for the cultivation of diverse crops, which are essential to the local economy.\n\nCultural Significance\nThe town of Tilil is home to a vibrant community, primarily composed of the Agew people. The residents celebrate their heritage through various cultural events, including traditional music, dance, and festivals. These gatherings foster a sense of community and help preserve the unique customs and traditions of the Agew culture.\n\nEconomic Activities\nAgriculture plays a central role in the economy of Tilil, with many residents engaged in farming activities. The fertile land supports the growth of various crops, including grains and vegetables. Additionally, local markets provide a platform for farmers to sell their produce, contributing to the economic vitality of the town.', 'download (2).jpg', '2024-07-15 05:21:58', '2025-07-21 01:00:10'),
(11, 'Visit injibara ', 'whole pakake', 'injibara', 3500, 'free agent', 'Injibara is a vibrant town located in the Agew region of Ethiopia, known for its rich cultural heritage, breathtaking landscapes, and strategic significance. As the administrative center of the Agew Awi Zone, Injibara serves as a hub for commerce and community activities in the area.\n\nHistorical Background\nInjibara has a long history that reflects the diverse cultural influences in Ethiopia. The town is situated in a region that has been inhabited for centuries, with evidence of ancient settlements nearby. This historical backdrop contributes to Injibara\'s unique identity and cultural richness.\n\nGeography and Climate\nNestled among rolling hills and lush greenery, Injibara boasts stunning natural scenery. The area is characterized by a temperate climate, making it suitable for agriculture. The fertile land surrounding the town supports various crops, including grains and fruits, which are essential to the local economy.\n\nCultural Significance\nInjibara is home to a diverse population, primarily consisting of the Agew people, who have their own distinct traditions and customs. The town hosts various cultural events and festivals, celebrating local heritage through music, dance, and traditional rituals. These gatherings foster community spirit and preserve the rich cultural tapestry of the region.', 'f2.jpg', '2025-03-18 10:44:29', '2025-07-21 00:42:51');

-- --------------------------------------------------------

--
-- Table structure for table `tblusers`
--

CREATE TABLE `tblusers` (
  `id` int(11) NOT NULL,
  `FullName` varchar(100) DEFAULT NULL,
  `MobileNumber` char(10) DEFAULT NULL,
  `EmailId` varchar(70) DEFAULT NULL,
  `Password` varchar(100) DEFAULT NULL,
  `RegDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblusers`
--

INSERT INTO `tblusers` (`id`, `FullName`, `MobileNumber`, `EmailId`, `Password`, `RegDate`, `UpdationDate`) VALUES
(1, 'Addisu Molla', '0970797246', 'addisu2921@gmail.com', '202cb962ac59075b964b07152d234b70', '2024-01-16 06:33:20', '2025-03-07 14:21:00'),
(2, 'Kishan', '9871987979', 'kishan@gmail.com', '202cb962ac59075b964b07152d234b70', '2024-01-16 06:33:20', '2024-01-31 02:00:48'),
(3, 'Salvi Chandra', '1398756416', 'salvi@gmail.com', '202cb962ac59075b964b07152d234b70', '2024-01-16 06:33:20', '2024-01-31 02:00:48'),
(4, 'Abir', '4789756456', 'abir@gmail.com', '202cb962ac59075b964b07152d234b70', '2024-01-16 06:33:20', '2024-01-31 02:00:48'),
(5, 'Test', '1987894654', 'test@gmail.com', 'f925916e2754e5e03f75dd58a5733251', '2024-01-16 06:33:20', '2024-01-31 02:00:48');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblbooking`
--
ALTER TABLE `tblbooking`
  ADD PRIMARY KEY (`BookingId`);

--
-- Indexes for table `tblenquiry`
--
ALTER TABLE `tblenquiry`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblissues`
--
ALTER TABLE `tblissues`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblpages`
--
ALTER TABLE `tblpages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbltourpackages`
--
ALTER TABLE `tbltourpackages`
  ADD PRIMARY KEY (`PackageId`);

--
-- Indexes for table `tblusers`
--
ALTER TABLE `tblusers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `EmailId` (`EmailId`),
  ADD KEY `EmailId_2` (`EmailId`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblbooking`
--
ALTER TABLE `tblbooking`
  MODIFY `BookingId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `tblenquiry`
--
ALTER TABLE `tblenquiry`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `tblissues`
--
ALTER TABLE `tblissues`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `tblpages`
--
ALTER TABLE `tblpages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `tbltourpackages`
--
ALTER TABLE `tbltourpackages`
  MODIFY `PackageId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `tblusers`
--
ALTER TABLE `tblusers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
