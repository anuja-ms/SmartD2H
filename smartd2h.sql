-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Mar 22, 2025 at 05:30 AM
-- Server version: 5.7.36
-- PHP Version: 7.4.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `smartd2h`
--

-- --------------------------------------------------------

--
-- Table structure for table `adminapp_tbl_channel`
--

DROP TABLE IF EXISTS `adminapp_tbl_channel`;
CREATE TABLE IF NOT EXISTS `adminapp_tbl_channel` (
  `channelid` int(11) NOT NULL AUTO_INCREMENT,
  `channelname` varchar(25) NOT NULL,
  `language` varchar(25) NOT NULL,
  `logo` varchar(100) NOT NULL,
  PRIMARY KEY (`channelid`)
) ENGINE=MyISAM AUTO_INCREMENT=29 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `adminapp_tbl_channel`
--

INSERT INTO `adminapp_tbl_channel` (`channelid`, `channelname`, `language`, `logo`) VALUES
(17, 'We', 'malayalam', 'we_JDu0G5d.jpg'),
(2, 'Surya', 'malayalam', 'Surya_g3uYXxU.png'),
(3, 'Asianet', 'malayalam', 'asianet_7vDpM6t.png'),
(4, 'Pogo', 'english', 'pogo.jpg'),
(5, 'CN', 'english', 'cartoon_network.png'),
(6, 'DD sport', 'malayalam', 'dd-sports.png'),
(16, 'Mazhavil manorama', 'malayalam', 'mazhavil_manorama_Ie4hE0m.jpg'),
(15, 'Amrita', 'malayalam', 'amrita_C0wlv7R.jpg'),
(18, 'Zee Keralam', 'malayalam', 'ZeeKeralam.jpg'),
(19, 'BabyTv', 'hindi', 'baby_tv.png'),
(20, 'KochuTv', 'malayalam', 'Kochu_TV.webp'),
(21, 'DiscoveryKids', 'english', 'discovery_kids.png'),
(22, 'SportsD', 'english', 'd-sport.jpeg'),
(23, 'Hungama', 'hindi', 'hungama.png'),
(24, 'Indian Sport', 'english', 'India-sports.png'),
(25, 'ReporterTv', 'malayalam', 'Reporter.jpg'),
(26, 'Manorama News', 'malayalam', 'manorama_news.jpg'),
(27, 'SportsTv', 'english', 'sports_tv.png');

-- --------------------------------------------------------

--
-- Table structure for table `adminapp_tbl_district`
--

DROP TABLE IF EXISTS `adminapp_tbl_district`;
CREATE TABLE IF NOT EXISTS `adminapp_tbl_district` (
  `districtid` int(11) NOT NULL AUTO_INCREMENT,
  `districtname` varchar(25) NOT NULL,
  PRIMARY KEY (`districtid`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `adminapp_tbl_location`
--

DROP TABLE IF EXISTS `adminapp_tbl_location`;
CREATE TABLE IF NOT EXISTS `adminapp_tbl_location` (
  `locationid` int(11) NOT NULL AUTO_INCREMENT,
  `locationname` varchar(25) NOT NULL,
  `districtid_id` int(11) NOT NULL,
  PRIMARY KEY (`locationid`),
  KEY `adminapp_tbl_location_districtid_id_582f66a5` (`districtid_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `adminapp_tbl_package`
--

DROP TABLE IF EXISTS `adminapp_tbl_package`;
CREATE TABLE IF NOT EXISTS `adminapp_tbl_package` (
  `packageid` int(11) NOT NULL AUTO_INCREMENT,
  `packagename` varchar(25) NOT NULL,
  `amount` bigint(20) NOT NULL,
  `days` bigint(20) NOT NULL,
  PRIMARY KEY (`packageid`)
) ENGINE=MyISAM AUTO_INCREMENT=32 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `adminapp_tbl_package`
--

INSERT INTO `adminapp_tbl_package` (`packageid`, `packagename`, `amount`, `days`) VALUES
(1, 'Family Pack', 599, 58),
(2, 'Kids pack', 977, 157),
(3, 'Sports', 779, 456),
(16, 'Movies pack', 699, 356),
(27, 'News packs', 345, 168),
(28, 'Entertainment pack', 678, 456);

-- --------------------------------------------------------

--
-- Table structure for table `adminapp_tbl_packagechannel`
--

DROP TABLE IF EXISTS `adminapp_tbl_packagechannel`;
CREATE TABLE IF NOT EXISTS `adminapp_tbl_packagechannel` (
  `packagechannelid` int(11) NOT NULL AUTO_INCREMENT,
  `channelid_id` int(11) NOT NULL,
  `packageid_id` int(11) NOT NULL,
  PRIMARY KEY (`packagechannelid`),
  KEY `adminapp_tbl_packagechannel_channelid_id_b361d573` (`channelid_id`),
  KEY `adminapp_tbl_packagechannel_packageid_id_145d760f` (`packageid_id`)
) ENGINE=MyISAM AUTO_INCREMENT=57 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `adminapp_tbl_packagechannel`
--

INSERT INTO `adminapp_tbl_packagechannel` (`packagechannelid`, `channelid_id`, `packageid_id`) VALUES
(2, 2, 1),
(3, 3, 1),
(4, 4, 2),
(5, 5, 2),
(12, 17, 1),
(13, 4, 1),
(14, 5, 1),
(15, 6, 1),
(16, 16, 1),
(17, 15, 1),
(18, 18, 1),
(19, 19, 1),
(20, 20, 1),
(21, 21, 1),
(22, 22, 1),
(23, 23, 1),
(24, 24, 1),
(25, 25, 1),
(26, 26, 1),
(27, 19, 2),
(28, 20, 2),
(29, 21, 2),
(31, 22, 3),
(32, 24, 3),
(33, 23, 2),
(34, 17, 16),
(35, 2, 16),
(36, 3, 16),
(37, 16, 16),
(38, 15, 16),
(39, 18, 16),
(40, 25, 27),
(41, 26, 27),
(42, 17, 28),
(43, 2, 28),
(44, 3, 28),
(45, 4, 28),
(46, 5, 28),
(47, 6, 28),
(48, 16, 28),
(49, 15, 28),
(50, 18, 28),
(51, 19, 28),
(52, 20, 28),
(53, 21, 28),
(54, 22, 28),
(55, 23, 28);

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
CREATE TABLE IF NOT EXISTS `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
CREATE TABLE IF NOT EXISTS `auth_group_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissions_group_id_b120cbf9` (`group_id`),
  KEY `auth_group_permissions_permission_id_84c5c92e` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
CREATE TABLE IF NOT EXISTS `auth_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  KEY `auth_permission_content_type_id_2f476e4b` (`content_type_id`)
) ENGINE=MyISAM AUTO_INCREMENT=65 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add tbl_login', 7, 'add_tbl_login'),
(26, 'Can change tbl_login', 7, 'change_tbl_login'),
(27, 'Can delete tbl_login', 7, 'delete_tbl_login'),
(28, 'Can view tbl_login', 7, 'view_tbl_login'),
(29, 'Can add tbl_district', 8, 'add_tbl_district'),
(30, 'Can change tbl_district', 8, 'change_tbl_district'),
(31, 'Can delete tbl_district', 8, 'delete_tbl_district'),
(32, 'Can view tbl_district', 8, 'view_tbl_district'),
(33, 'Can add tbl_package', 9, 'add_tbl_package'),
(34, 'Can change tbl_package', 9, 'change_tbl_package'),
(35, 'Can delete tbl_package', 9, 'delete_tbl_package'),
(36, 'Can view tbl_package', 9, 'view_tbl_package'),
(37, 'Can add tbl_channel', 10, 'add_tbl_channel'),
(38, 'Can change tbl_channel', 10, 'change_tbl_channel'),
(39, 'Can delete tbl_channel', 10, 'delete_tbl_channel'),
(40, 'Can view tbl_channel', 10, 'view_tbl_channel'),
(41, 'Can add tbl_location', 11, 'add_tbl_location'),
(42, 'Can change tbl_location', 11, 'change_tbl_location'),
(43, 'Can delete tbl_location', 11, 'delete_tbl_location'),
(44, 'Can view tbl_location', 11, 'view_tbl_location'),
(45, 'Can add tbl_packagechannel', 12, 'add_tbl_packagechannel'),
(46, 'Can change tbl_packagechannel', 12, 'change_tbl_packagechannel'),
(47, 'Can delete tbl_packagechannel', 12, 'delete_tbl_packagechannel'),
(48, 'Can view tbl_packagechannel', 12, 'view_tbl_packagechannel'),
(49, 'Can add tbl_customer', 13, 'add_tbl_customer'),
(50, 'Can change tbl_customer', 13, 'change_tbl_customer'),
(51, 'Can delete tbl_customer', 13, 'delete_tbl_customer'),
(52, 'Can view tbl_customer', 13, 'view_tbl_customer'),
(53, 'Can add tbl_recharge', 14, 'add_tbl_recharge'),
(54, 'Can change tbl_recharge', 14, 'change_tbl_recharge'),
(55, 'Can delete tbl_recharge', 14, 'delete_tbl_recharge'),
(56, 'Can view tbl_recharge', 14, 'view_tbl_recharge'),
(57, 'Can add tbl_payment', 15, 'add_tbl_payment'),
(58, 'Can change tbl_payment', 15, 'change_tbl_payment'),
(59, 'Can delete tbl_payment', 15, 'delete_tbl_payment'),
(60, 'Can view tbl_payment', 15, 'view_tbl_payment'),
(61, 'Can add tbl_complaint', 16, 'add_tbl_complaint'),
(62, 'Can change tbl_complaint', 16, 'change_tbl_complaint'),
(63, 'Can delete tbl_complaint', 16, 'delete_tbl_complaint'),
(64, 'Can view tbl_complaint', 16, 'view_tbl_complaint');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
CREATE TABLE IF NOT EXISTS `auth_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
CREATE TABLE IF NOT EXISTS `auth_user_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_user_id_6a12ed8b` (`user_id`),
  KEY `auth_user_groups_group_id_97559544` (`group_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
CREATE TABLE IF NOT EXISTS `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permissions_user_id_a95ead1b` (`user_id`),
  KEY `auth_user_user_permissions_permission_id_1fbb5f2c` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `customerapp_tbl_complaint`
--

DROP TABLE IF EXISTS `customerapp_tbl_complaint`;
CREATE TABLE IF NOT EXISTS `customerapp_tbl_complaint` (
  `complaintid` int(11) NOT NULL AUTO_INCREMENT,
  `complaintdate` date NOT NULL,
  `complaint` varchar(100) NOT NULL,
  `customerid_id` int(11) NOT NULL,
  `status` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`complaintid`),
  KEY `customerapp_tbl_complaint_customerid_id_d8dacf29` (`customerid_id`)
) ENGINE=MyISAM AUTO_INCREMENT=16 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `customerapp_tbl_complaint`
--

INSERT INTO `customerapp_tbl_complaint` (`complaintid`, `complaintdate`, `complaint`, `customerid_id`, `status`) VALUES
(1, '2025-03-14', 'Pure connection', 1, 'Responded'),
(2, '2025-03-14', 'Channels Missing', 14, 'Responded'),
(3, '2025-03-17', 'jhdxfhn', 1, 'Responded'),
(4, '2025-03-17', 'sdfgvfdsdfvfc', 1, 'Responded'),
(5, '2025-03-17', 'something went wrong', 1, 'Responded'),
(6, '2025-03-17', 'pack is not activated', 1, 'Responded'),
(7, '2025-03-19', 'site is not working properly\r\n', 1, 'Responded'),
(8, '2025-03-20', 'bad', 27, 'Responded'),
(9, '2025-03-20', 'sdfg', 27, 'Responded'),
(10, '2025-03-21', 'jhgfghj', 29, 'Responded'),
(11, '2025-03-13', 'Site is not working', 29, 'Responded'),
(12, '2025-03-18', 'No response in the site', 6, 'requested'),
(13, '2025-03-21', 'Why you are not considering my complaint?\r\nThis site is not working properly', 6, 'requested'),
(14, '2025-03-21', 'The subscription is not activated', 4, 'requested'),
(15, '2025-03-21', 'Site works very slowly', 1, 'Responded');

-- --------------------------------------------------------

--
-- Table structure for table `customerapp_tbl_payment`
--

DROP TABLE IF EXISTS `customerapp_tbl_payment`;
CREATE TABLE IF NOT EXISTS `customerapp_tbl_payment` (
  `paymentid` int(11) NOT NULL AUTO_INCREMENT,
  `paydate` date NOT NULL,
  `amount` int(11) NOT NULL,
  `status` varchar(25) NOT NULL,
  `rechargeid_id` int(11) NOT NULL,
  PRIMARY KEY (`paymentid`),
  KEY `customerapp_tbl_payment_rechargeid_id_176e1648` (`rechargeid_id`)
) ENGINE=MyISAM AUTO_INCREMENT=14 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `customerapp_tbl_payment`
--

INSERT INTO `customerapp_tbl_payment` (`paymentid`, `paydate`, `amount`, `status`, `rechargeid_id`) VALUES
(7, '2025-03-19', 599, 'Completed', 7),
(5, '2025-03-19', 977, 'Completed', 5),
(3, '2025-03-14', 299, 'Completed', 3),
(6, '2025-03-19', 599, 'Completed', 6),
(8, '2025-03-21', 599, 'Completed', 8),
(9, '2025-03-21', 599, 'Completed', 9),
(11, '2025-03-21', 779, 'Completed', 11),
(12, '2025-03-21', 678, 'Completed', 12),
(13, '2025-03-21', 977, 'Completed', 13);

-- --------------------------------------------------------

--
-- Table structure for table `customerapp_tbl_recharge`
--

DROP TABLE IF EXISTS `customerapp_tbl_recharge`;
CREATE TABLE IF NOT EXISTS `customerapp_tbl_recharge` (
  `rechargeid` int(11) NOT NULL AUTO_INCREMENT,
  `startdate` date NOT NULL,
  `enddate` date NOT NULL,
  `amount` int(11) NOT NULL,
  `customerid_id` int(11) NOT NULL,
  `packageid_id` int(11) NOT NULL,
  PRIMARY KEY (`rechargeid`),
  KEY `customerapp_tbl_recharge_customerid_id_b9c3383d` (`customerid_id`),
  KEY `customerapp_tbl_recharge_packageid_id_acf1b5a1` (`packageid_id`)
) ENGINE=MyISAM AUTO_INCREMENT=14 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `customerapp_tbl_recharge`
--

INSERT INTO `customerapp_tbl_recharge` (`rechargeid`, `startdate`, `enddate`, `amount`, `customerid_id`, `packageid_id`) VALUES
(7, '2025-03-19', '2025-05-16', 599, 1, 1),
(5, '2025-03-19', '2025-08-23', 977, 1, 2),
(3, '2025-03-14', '2025-04-18', 299, 6, 2),
(6, '2025-03-19', '2025-05-16', 599, 1, 1),
(8, '2025-03-21', '2025-05-18', 599, 1, 1),
(9, '2025-03-21', '2025-05-18', 599, 1, 1),
(11, '2025-03-21', '2026-06-20', 779, 29, 3),
(12, '2025-03-21', '2026-06-20', 678, 29, 28),
(13, '2025-03-21', '2025-08-25', 977, 4, 2);

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
CREATE TABLE IF NOT EXISTS `django_admin_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6` (`user_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
CREATE TABLE IF NOT EXISTS `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=MyISAM AUTO_INCREMENT=17 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(2, 'auth', 'permission'),
(3, 'auth', 'group'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(6, 'sessions', 'session'),
(7, 'guestapp', 'tbl_login'),
(8, 'adminapp', 'tbl_district'),
(9, 'adminapp', 'tbl_package'),
(10, 'adminapp', 'tbl_channel'),
(11, 'adminapp', 'tbl_location'),
(12, 'adminapp', 'tbl_packagechannel'),
(13, 'guestapp', 'tbl_customer'),
(14, 'customerapp', 'tbl_recharge'),
(15, 'customerapp', 'tbl_payment'),
(16, 'customerapp', 'tbl_complaint');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
CREATE TABLE IF NOT EXISTS `django_migrations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=34 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2025-01-08 09:35:08.172685'),
(2, 'auth', '0001_initial', '2025-01-08 09:35:08.542597'),
(3, 'admin', '0001_initial', '2025-01-08 09:35:08.637816'),
(4, 'admin', '0002_logentry_remove_auto_add', '2025-01-08 09:35:08.648390'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2025-01-08 09:35:08.660749'),
(6, 'contenttypes', '0002_remove_content_type_name', '2025-01-08 09:35:08.718281'),
(7, 'auth', '0002_alter_permission_name_max_length', '2025-01-08 09:35:08.751144'),
(8, 'auth', '0003_alter_user_email_max_length', '2025-01-08 09:35:08.783172'),
(9, 'auth', '0004_alter_user_username_opts', '2025-01-08 09:35:08.797818'),
(10, 'auth', '0005_alter_user_last_login_null', '2025-01-08 09:35:08.832307'),
(11, 'auth', '0006_require_contenttypes_0002', '2025-01-08 09:35:08.835326'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2025-01-08 09:35:08.850734'),
(13, 'auth', '0008_alter_user_username_max_length', '2025-01-08 09:35:08.881655'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2025-01-08 09:35:08.910020'),
(15, 'auth', '0010_alter_group_name_max_length', '2025-01-08 09:35:08.937444'),
(16, 'auth', '0011_update_proxy_permissions', '2025-01-08 09:35:08.952017'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2025-01-08 09:35:08.986047'),
(18, 'guestapp', '0001_initial', '2025-01-08 09:35:08.998017'),
(19, 'sessions', '0001_initial', '2025-01-08 09:35:09.034139'),
(20, 'adminapp', '0001_initial', '2025-01-09 04:14:20.514313'),
(21, 'adminapp', '0002_tbl_package', '2025-01-09 04:59:27.687539'),
(22, 'adminapp', '0003_tbl_channel', '2025-01-09 05:32:50.011798'),
(23, 'adminapp', '0004_tbl_location', '2025-01-13 04:56:18.388191'),
(24, 'adminapp', '0005_tbl_packagechannel', '2025-01-16 08:23:39.969303'),
(25, 'guestapp', '0002_tbl_customer', '2025-01-20 07:10:36.635570'),
(26, 'guestapp', '0003_remove_tbl_customer_locationid', '2025-01-23 08:49:37.697686'),
(27, 'guestapp', '0004_alter_tbl_customer_packenddate', '2025-01-23 09:04:38.530493'),
(28, 'guestapp', '0005_alter_tbl_customer_packenddate', '2025-01-23 09:21:02.323071'),
(29, 'customerapp', '0001_initial', '2025-01-28 06:38:38.698287'),
(30, 'customerapp', '0002_tbl_payment', '2025-02-03 04:28:47.340323'),
(31, 'customerapp', '0003_tbl_complaint', '2025-02-03 06:04:58.905025'),
(32, 'guestapp', '0006_alter_tbl_customer_email', '2025-03-07 05:56:40.316353'),
(33, 'customerapp', '0004_tbl_complaint_status', '2025-03-12 05:25:35.138427');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
CREATE TABLE IF NOT EXISTS `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('sbpuq2xg9ol1o1a956j9r8y76qtdwjmx', 'eyJsb2dpbmlkIjoxfQ:1tvgec:GMhh4fUQ1VgiGdrrNfAhKZBcCXq4pCdD4z65MN7WNvs', '2025-04-04 17:59:34.693976');

-- --------------------------------------------------------

--
-- Table structure for table `guestapp_tbl_customer`
--

DROP TABLE IF EXISTS `guestapp_tbl_customer`;
CREATE TABLE IF NOT EXISTS `guestapp_tbl_customer` (
  `customerid` int(11) NOT NULL AUTO_INCREMENT,
  `customername` varchar(25) NOT NULL,
  `email` varchar(50) NOT NULL,
  `contactnumber` bigint(20) NOT NULL,
  `aadharnumber` bigint(20) NOT NULL,
  `smartcardnumber` bigint(20) NOT NULL,
  `status` varchar(25) NOT NULL,
  `packenddate` date DEFAULT NULL,
  `loginid_id` int(11) NOT NULL,
  PRIMARY KEY (`customerid`),
  KEY `guestapp_tbl_customer_loginid_id_e5d5f754` (`loginid_id`)
) ENGINE=MyISAM AUTO_INCREMENT=30 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `guestapp_tbl_customer`
--

INSERT INTO `guestapp_tbl_customer` (`customerid`, `customername`, `email`, `contactnumber`, `aadharnumber`, `smartcardnumber`, `status`, `packenddate`, `loginid_id`) VALUES
(1, 'Meera Aziz', 'meeraaziz@gmail.com', 5678678967, 345678934569, 89790789980, 'active', '2025-03-31', 16),
(4, 'Jeena Jacob', 'jeena@gmail.com', 7890567890, 567899536789, 777888907890, 'active', '2025-08-25', 19),
(5, 'Maya', 'maya12345@gmail.com', 8345234565, 567487903456784567, 34567834564567, 'active', NULL, 20),
(6, 'Dona', 'dona@gmail.com', 7899765689765, 235654345654, 654327876545678, 'active', '2025-04-18', 21),
(29, 'Meghana Reji', 'meghanareji@gmail.com', 9234567890, 123456789088, 783456789092, 'active', '2026-06-20', 47),
(27, 'Anuja', 'anujams2002@gmail.com', 7902332448, 789056748399, 23456789, 'active', NULL, 45),
(25, 'Varun', 'varun@gmail.com', 8905674890, 678905678904, 5678, 'active', NULL, 43),
(23, 'Sarath', 'sarath@gmail.com', 7890234567, 234567890234, 1234, 'active', '2025-05-03', 41),
(14, 'Adithya Sunil', 'adithyasunil370@gmail.com', 987654679090, 2345678234567, 34567345678, 'active', '2025-05-17', 31);

-- --------------------------------------------------------

--
-- Table structure for table `guestapp_tbl_login`
--

DROP TABLE IF EXISTS `guestapp_tbl_login`;
CREATE TABLE IF NOT EXISTS `guestapp_tbl_login` (
  `loginid` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(25) NOT NULL,
  `password` varchar(25) NOT NULL,
  `role` varchar(25) NOT NULL,
  PRIMARY KEY (`loginid`)
) ENGINE=MyISAM AUTO_INCREMENT=48 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `guestapp_tbl_login`
--

INSERT INTO `guestapp_tbl_login` (`loginid`, `username`, `password`, `role`) VALUES
(1, 'admin', 'admin', 'admin'),
(19, 'jeena', 'jeena', 'customer'),
(20, 'maya', 'maya', 'customer'),
(21, 'dona', 'dona', 'customer'),
(22, 'keerthy', 'keerthy', 'customer'),
(16, 'meera', 'mnnj', 'customer'),
(47, 'meghana', 'meghana', 'customer'),
(23, 'keerthy', 'keerthy', 'customer'),
(45, 'anuja', 'Anuja2002', 'customer'),
(46, 'hghj', 'hjkl', 'customer'),
(41, 'sarath', 'Sarath123', 'customer'),
(43, 'varun', 'Varun12345', 'customer'),
(31, 'adhi', 'adhi', 'customer');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
