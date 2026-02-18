-- phpMyAdmin SQL Dump
-- version 4.7.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jan 10, 2018 at 10:20 AM
-- Server version: 5.6.38
-- PHP Version: 5.6.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `raxjatt_rax`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `password` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `level` int(1) NOT NULL,
  `is_superadmin` varchar(1) COLLATE utf8_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`, `level`, `is_superadmin`) VALUES
(1, 'admin', '83b0fa8318f15d9b6b57339a476d48a9', 1, 'Y'),
(2, 'admin', 'e00cf25ad42683b3df678c61f42c6bda', 1, 'Y'),
(3, 'rax', 'd78b154c99fe7f06ebc02ebd63d1c87c', 1, 'N');

-- --------------------------------------------------------

--
-- Table structure for table `artist`
--

CREATE TABLE `artist` (
  `id` int(11) NOT NULL,
  `name` varchar(100) COLLATE utf8_unicode_ci DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `artist`
--

INSERT INTO `artist` (`id`, `name`) VALUES
(1, 'Pawan Singh');

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `category_name` varchar(100) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text,
  `parents` varchar(100) DEFAULT '|',
  `parentsarray` text,
  `status` varchar(1) DEFAULT 'A',
  `child` varchar(1) DEFAULT 'N',
  `list_ord` int(1) DEFAULT '0',
  `ord` int(4) DEFAULT '0',
  `flag_new` int(2) DEFAULT '0',
  `flag_updated` int(2) DEFAULT '0',
  `flag_hot` int(2) DEFAULT '0',
  `files` int(5) DEFAULT '0',
  `url` varchar(255) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `category_name`, `title`, `description`, `parents`, `parentsarray`, `status`, `child`, `list_ord`, `ord`, `flag_new`, `flag_updated`, `flag_hot`, `files`, `url`) VALUES
(17, 'Videos', '', '', '|', '', 'A', 'D', 0, 0, 0, 0, 0, 53, ''),
(18, 'Tv Serial Full Episode Video', '', '', '|17|', '||17||Videos', 'A', 'D', 0, 0, 0, 0, 0, 18, ''),
(22, 'Hindi Tv Serial Video Songs ', '', '', '|17|18|', '||17||Videos||18||Tv Serial Full Episode Video', 'A', 'D', 0, 0, 0, 0, 0, 5, ''),
(23, 'Tv Advertisements Videos ', '', '', '|17|18|', '||17||Videos||18||Tv Serial Full Episode Video', 'A', 'D', 0, 0, 0, 0, 0, 12, ''),
(24, 'Bengali Tv Serial Video Songs ', '', '', '|17|18|', '||17||Videos||18||Tv Serial Full Episode Video', 'A', 'D', 0, 0, 0, 0, 0, 0, ''),
(25, 'A - B - C ', '', '', '|17|18|22|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ', 'A', 'D', 0, 0, 0, 0, 0, 0, ''),
(26, 'D - E - F ', '', '', '|17|18|22|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(27, 'G - H - I ', '', '', '|17|18|22|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ', 'A', 'D', 0, 0, 0, 0, 0, 0, ''),
(28, 'J - K - L ', '', '', '|17|18|22|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(29, 'M - N - O ', '', '', '|17|18|22|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ', 'A', 'D', 0, 0, 0, 0, 0, 1, ''),
(30, 'P - Q - R ', '', '', '|17|18|22|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(31, 'S - T - U ', '', '', '|17|18|22|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ', 'A', 'D', 0, 0, 0, 0, 0, 4, ''),
(32, 'V - W - X ', '', '', '|17|18|22|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(33, 'Y - Z ', '', '', '|17|18|22|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ', 'A', 'D', 0, 0, 0, 0, 0, 0, ''),
(34, 'Y - Z ', '', '', '|17|18|24|', '||17||Videos||18||Tv Serial Full Episode Video||24||Bengali Tv Serial Video Songs ', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(35, 'V - W - X ', '', '', '|17|18|24|', '||17||Videos||18||Tv Serial Full Episode Video||24||Bengali Tv Serial Video Songs ', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(36, 'S - T - U ', '', '', '|17|18|24|', '||17||Videos||18||Tv Serial Full Episode Video||24||Bengali Tv Serial Video Songs ', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(37, 'M - N - O ', '', '', '|17|18|24|', '||17||Videos||18||Tv Serial Full Episode Video||24||Bengali Tv Serial Video Songs ', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(38, 'P - Q - R ', '', '', '|17|18|24|', '||17||Videos||18||Tv Serial Full Episode Video||24||Bengali Tv Serial Video Songs ', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(39, 'J - K - L ', '', '', '|17|18|24|', '||17||Videos||18||Tv Serial Full Episode Video||24||Bengali Tv Serial Video Songs ', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(40, 'G - H - I ', '', '', '|17|18|24|', '||17||Videos||18||Tv Serial Full Episode Video||24||Bengali Tv Serial Video Songs ', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(41, 'D - E - F ', '', '', '|17|18|24|', '||17||Videos||18||Tv Serial Full Episode Video||24||Bengali Tv Serial Video Songs ', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(42, 'A - B - C ', '', '', '|17|18|24|', '||17||Videos||18||Tv Serial Full Episode Video||24||Bengali Tv Serial Video Songs ', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(43, 'Raftaar Performance IPL 2017 Video ', '', '', '|17|18|23|', '||17||Videos||18||Tv Serial Full Episode Video||23||Tv Advertisements Videos ', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(44, 'Baaton Ko Teri - Never Let You Go (Zain Worldwide) HD Video', '', '', '|17|18|23|', '||17||Videos||18||Tv Serial Full Episode Video||23||Tv Advertisements Videos ', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(45, 'Selfiestan Humara (Virat Kohli) Gionee A1 Video ', '', '', '|17|18|23|', '||17||Videos||18||Tv Serial Full Episode Video||23||Tv Advertisements Videos ', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(46, 'Clash of Clans Welcome To The Builder Base (New Update) Video ', '', '', '|17|18|23|', '||17||Videos||18||Tv Serial Full Episode Video||23||Tv Advertisements Videos ', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(47, 'Aarambh (Dravidagam) All Episode Videos', '', '', '|17|18|22|25|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ||25||A - B - C ', 'A', 'D', 0, 0, 0, 0, 0, 0, ''),
(48, 'Aarambh (Episode 6) 9th July 2017 ', '', '', '|17|18|22|25|47|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ||25||A - B - C ||47||Aarambh (Dravidagam) All Episode Videos', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(49, 'Naagin Season 2 (Colors Tv ) All Episode Video', '', '', '|17|18|22|29|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ||29||M - N - O ', 'A', 'F', 0, 0, 0, 0, 0, 1, ''),
(50, 'G', '', '', '|17|18|22|27|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ||27||G - H - I ', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(51, 'H', '', '', '|17|18|22|27|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ||27||G - H - I ', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(52, 'I', '', '', '|17|18|22|27|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ||27||G - H - I ', 'A', 'D', 0, 0, 0, 0, 0, 0, ''),
(53, 'Ichhapyaari Naagin (June 2017) All Episode Videos ', '', '', '|17|18|22|27|52|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ||27||G - H - I ||52||I', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(54, 'Ichhapyaari Naagin All Episode Video May 2017 ', '', '', '|17|18|22|27|52|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ||27||G - H - I ||52||I', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(55, 'Ichhapyaari Naagin Full Episode Video Songs ', '', '', '|17|18|22|27|52|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ||27||G - H - I ||52||I', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(56, 'S', '', '', '|17|18|22|31|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ||31||S - T - U ', 'A', 'D', 0, 0, 0, 0, 0, 4, ''),
(57, 'Sony Tv Serial Full Episode Video Songs ', '', '', '|17|18|22|31|56|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ||31||S - T - U ||56||S', 'A', 'D', 0, 0, 0, 0, 0, 3, ''),
(58, 'Sab Tv Serial Video Songs ', '', '', '|17|18|22|31|56|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ||31||S - T - U ||56||S', 'A', 'D', 0, 0, 0, 0, 0, 1, ''),
(59, 'Star Plus Tv Serial Video ', '', '', '|17|18|22|31|56|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ||31||S - T - U ||56||S', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(60, 'Sab Tv Serial Video Songs', '', '', '|17|18|22|31|56|58|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ||31||S - T - U ||56||S||58||Sab Tv Serial Video Songs ', 'A', 'D', 0, 0, 0, 0, 0, 1, ''),
(61, 'Taarak Mehta Ka Ooltah Chashmah All Full Episodes Video Songs', '', '', '|17|18|22|31|56|58|60|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ||31||S - T - U ||56||S||58||Sab Tv Serial Video Songs ||60||Sab Tv Serial Video Songs', 'A', 'F', 0, 0, 0, 0, 0, 1, ''),
(62, 'Z', '', '', '|17|18|22|33|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ||33||Y - Z ', 'A', 'D', 0, 0, 0, 0, 0, 0, ''),
(63, 'Zee Tv Serial Video', '', '', '|17|18|22|33|62|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ||33||Y - Z ||62||Z', 'A', 'D', 0, 0, 0, 0, 0, 0, ''),
(64, 'Kumkum Bhagya Zee Tv Full Episode Video ', '', '', '|17|18|22|33|62|63|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ||33||Y - Z ||62||Z||63||Zee Tv Serial Video', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(65, 'Ringtones', '', 'Download free bollywood music & hindi mp3 songs from wapking Huge Collection.', '|', '', 'A', 'D', 0, 0, 0, 0, 0, 19, ''),
(66, 'Full MP3 Songs', '', 'Download free bollywood music & hindi mp3 songs from wapking Huge Collection.', '|', '', 'A', 'D', 0, 0, 0, 0, 0, 180, ''),
(67, 'Upcoming Movie Info', '', '', '|', '', 'A', 'D', 0, 0, 0, 0, 0, 9, ''),
(68, 'Special Download', '', '', '|', '', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(69, 'Upcoming Kannada Movie', '', '', '|67|', '||67||Upcoming Movie Info', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(70, 'Upcoming Marathi Movie', '', '', '|67|', '||67||Upcoming Movie Info', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(71, 'Upcoming Bhojpuri Movie Song', '', '', '|67|', '||67||Upcoming Movie Info', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(72, 'Upcoming Bengali Movie Mp3', '', '', '|67|', '||67||Upcoming Movie Info', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(73, 'Upcoming Bollywood Movie', '', '', '|67|', '||67||Upcoming Movie Info', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(74, 'Upcoming Songs', '', '', '|67|', '||67||Upcoming Movie Info', 'A', 'D', 0, 0, 0, 0, 0, 9, ''),
(75, 'General - Zack Knight New Mp3 Song', '', '', '|67|74|', '||67||Upcoming Movie Info||74||Upcoming Songs', 'A', 'F', 0, 0, 0, 0, 0, 1, ''),
(76, 'Bhojpuri MP3 Songs', '', '', '|66|', '||66||Full MP3 Songs', 'A', 'D', 0, 0, 0, 0, 0, 1, ''),
(77, 'Instrumental Songs', '', '', '|66|', '||66||Full MP3 Songs', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(78, 'English MP3 Songs', '', '', '|66|', '||66||Full MP3 Songs', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(79, 'DJ Remix MP3 Songs', '', '', '|66|', '||66||Full MP3 Songs', 'A', 'D', 0, 0, 0, 0, 0, 5, ''),
(80, 'Tv Serial MP3 Songs', '', '', '|66|', '||66||Full MP3 Songs', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(81, 'Indipop MP3 Songs', '', '', '|66|', '||66||Full MP3 Songs', 'A', 'D', 0, 0, 0, 0, 0, 49, ''),
(82, 'Punjabi MP3 Songs', '', '', '|66|', '||66||Full MP3 Songs', 'A', 'D', 0, 0, 0, 0, 0, 35, ''),
(83, 'Bangladesi MP3 Songs', '', '', '|66|', '||66||Full MP3 Songs', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(84, 'Bengali MP3 Songs', '', '', '|66|', '||66||Full MP3 Songs', 'A', 'D', 0, 0, 0, 0, 0, 31, ''),
(85, 'Bollywood MP3 Songs', '', '', '|66|', '||66||Full MP3 Songs', 'A', 'D', 0, 0, 0, 0, 0, 59, ''),
(86, 'Bengali Single Songs', '', '', '|66|84|', '||66||Full MP3 Songs||84||Bengali MP3 Songs', 'A', 'D', 0, 0, 0, 0, 0, 7, ''),
(87, 'Say No To Drugs - Tanmoy Saadhak', '', '', '|66|84|86|', '||66||Full MP3 Songs||84||Bengali MP3 Songs||86||Bengali Single Songs', 'A', 'F', 0, 0, 0, 0, 0, 2, ''),
(88, 'Tattooz - SP Ft.Arob', '', '', '|66|84|86|', '||66||Full MP3 Songs||84||Bengali MP3 Songs||86||Bengali Single Songs', 'A', 'F', 0, 0, 0, 0, 0, 2, ''),
(89, 'Bengali Movie (2017) MP3 Songs', '', '', '|66|84|', '||66||Full MP3 Songs||84||Bengali MP3 Songs', 'A', 'D', 0, 0, 0, 0, 0, 24, ''),
(91, 'Noor Jahan (2017) Mp3 Song', '', '', '|66|84|89|', '||66||Full MP3 Songs||84||Bengali MP3 Songs||89||Bengali Movie (2017) MP3 Songs', 'A', 'D', 0, 0, 0, 0, 0, 2, ''),
(92, 'Dekh Kemon Lage (2017) Mp3 Song', '', '', '|66|84|89|', '||66||Full MP3 Songs||84||Bengali MP3 Songs||89||Bengali Movie (2017) MP3 Songs', 'A', 'D', 0, 0, 0, 0, 0, 6, ''),
(93, 'Shona Bondhu (Noor Jahan) Raj Barman Prashmita', '', 'Shona Bondhu (Noor Jahan) Raj Barman Prashmita 320Kbps, Shona Bondhu (Noor Jahan) Raj Barman Prashmita 128Kbps Full Mp3 Song Download, Download  Shona Bondhu (Noor Jahan) Raj Barman Prashmita WebMusic', '|66|84|89|91|', '||66||Full MP3 Songs||84||Bengali MP3 Songs||89||Bengali Movie (2017) MP3 Songs||91||Noor Jahan (2017) Mp3 Song', 'A', 'F', 0, 0, 0, 0, 0, 2, ''),
(94, 'Lets Dance Kolkata (Dekh Kemon Lage) by Jubin Nautiyal Palak Muchhal', '', '', '|66|84|89|92|', '||66||Full MP3 Songs||84||Bengali MP3 Songs||89||Bengali Movie (2017) MP3 Songs||92||Dekh Kemon Lage (2017) Mp3 Song', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(95, 'Menoka (Dekh Kemon Lage) Jeet Gannguli', '', 'Menoka (Dekh Kemon Lage) Jeet Gannguli 320kbps Full Mp3 Song', '|66|84|89|92|', '||66||Full MP3 Songs||84||Bengali MP3 Songs||89||Bengali Movie (2017) MP3 Songs||92||Dekh Kemon Lage (2017) Mp3 Song', 'A', 'F', 0, 0, 0, 0, 0, 1, ''),
(96, 'Baje Bina (Dekh Kemon Lage) Jimut Roy, Mekhla Dasgupta', '', 'Jimut Roy, Mekhla Dasgupta Baje Bina (Dekh Kemon Lage) Full Song', '|66|84|89|92|', '||66||Full MP3 Songs||84||Bengali MP3 Songs||89||Bengali Movie (2017) MP3 Songs||92||Dekh Kemon Lage (2017) Mp3 Song', 'A', 'F', 0, 0, 0, 0, 0, 1, ''),
(97, 'Babar Biye (Dekh Kemon Lage) Arnob Shayan Chowdhury, Chorus', '', 'Arnob Shayan Chowdhury, Chorus Download by Babar Biye (Dekh Kemon Lage)', '|66|84|89|92|', '||66||Full MP3 Songs||84||Bengali MP3 Songs||89||Bengali Movie (2017) MP3 Songs||92||Dekh Kemon Lage (2017) Mp3 Song', 'A', 'F', 0, 0, 0, 0, 0, 1, ''),
(98, 'Raktokarobi (2017) Mp3 Song', '', '', '|66|84|89|', '||66||Full MP3 Songs||84||Bengali MP3 Songs||89||Bengali Movie (2017) MP3 Songs', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(99, 'Jawker Dhan (2017) Mp3 Song', '', '', '|66|84|89|', '||66||Full MP3 Songs||84||Bengali MP3 Songs||89||Bengali Movie (2017) MP3 Songs', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(100, 'Messi (2017) Mp3 Song', '', '', '|66|84|89|', '||66||Full MP3 Songs||84||Bengali MP3 Songs||89||Bengali Movie (2017) MP3 Songs', 'A', 'F', 0, 0, 0, 0, 0, 1, ''),
(101, 'Nabab (2017) Mp3 Songs', '', '', '|66|84|89|', '||66||Full MP3 Songs||84||Bengali MP3 Songs||89||Bengali Movie (2017) MP3 Songs', 'A', 'F', 0, 0, 0, 0, 0, 4, ''),
(102, 'Bolo Dugga Maiki (2017) Mp3 Song', '', 'Bolo Dugga Maiki (2017) Mp3 Song, Bolo Dugga Maiki (2017) New Song, download durga puja new  bengali song Bolo Dugga Maiki (2017) by webmusic, Bolo Dugga Maiki (2017) Full Album 320Kbps 128Kbps 64Kbps Zip Download, Bolo Dugga Maiki (2017) Arijit Singh Mp3 Song.', '|66|84|89|', '||66||Full MP3 Songs||84||Bengali MP3 Songs||89||Bengali Movie (2017) MP3 Songs', 'A', 'D', 0, 0, 0, 0, 0, 3, ''),
(103, 'Bolo Dugga Maiki (2017) First Look (Poster)', '', '', '|66|84|89|102|', '||66||Full MP3 Songs||84||Bengali MP3 Songs||89||Bengali Movie (2017) MP3 Songs||102||Bolo Dugga Maiki (2017) Mp3 Song', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(104, 'Bengali Video Songs', '', '', '|17|', '||17||Videos', 'A', 'D', 0, 0, 0, 0, 0, 4, ''),
(105, 'Bengali Movie (2017) Video Songs', '', '', '|17|104|', '||17||Videos||104||Bengali Video Songs', 'A', 'D', 0, 0, 0, 0, 0, 4, ''),
(106, 'Bolo Dugga Maiki (2017) Video Song', '', '', '|17|104|105|', '||17||Videos||104||Bengali Video Songs||105||Bengali Movie (2017) Video Songs', 'A', 'D', 0, 0, 0, 0, 0, 4, ''),
(107, 'Bolo Dugga Maiki (Official Trailer) Video Song', '', 'Bolo Dugga Maiki (Official Trailer) Video Song, Dwonlaod Bolo Dugga Maiki (Official Trailer) HD Full Video Song Download, Bolo Dugga Maiki (Official Trailer) 1080p 720p 360p 480p 3Gp Video Free Download, Bolo Dugga Maiki (Official Trailer) Ankush Hazra, Nusrat Jahan Video Song Download By Webmusic', '|17|104|105|106|', '||17||Videos||104||Bengali Video Songs||105||Bengali Movie (2017) Video Songs||106||Bolo Dugga Maiki (2017) Video Song', 'A', 'F', 0, 0, 0, 0, 0, 4, ''),
(108, 'Punjabi Single', '', '', '|66|82|', '||66||Full MP3 Songs||82||Punjabi MP3 Songs', 'A', 'D', 0, 0, 0, 0, 0, 35, ''),
(109, 'Punjabi Single Track', '', '', '|66|82|108|', '||66||Full MP3 Songs||82||Punjabi MP3 Songs||108||Punjabi Single', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(110, 'Punjabi New Hits', '', '', '|66|82|108|', '||66||Full MP3 Songs||82||Punjabi MP3 Songs||108||Punjabi Single', 'A', 'D', 0, 0, 0, 0, 0, 32, ''),
(111, 'Punjabi Video Song', '', '', '|17|', '||17||Videos', 'A', 'D', 0, 0, 0, 0, 0, 10, ''),
(112, 'All Punjabi Hits Videos', '', '', '|17|111|', '||17||Videos||111||Punjabi Video Song', 'A', 'D', 0, 0, 0, 0, 0, 10, ''),
(113, 'Gall Goriye - Raftaar Feat. Manindar Buttar HD Video Song', '', '', '|17|111|112|', '||17||Videos||111||Punjabi Video Song||112||All Punjabi Hits Videos', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(114, 'Bollywood Single Mp3 Song', '', '', '|66|85|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs', 'A', 'D', 0, 0, 0, 0, 0, 17, ''),
(115, 'Bollywood A to Z Mp3 Song', '', '', '|66|85|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs', 'A', 'D', 0, 0, 0, 0, 0, 42, ''),
(116, '0 - 9', '', '', '|66|85|115|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||115||Bollywood A to Z Mp3 Song', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(117, 'V - W - X', '', '', '|66|85|115|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||115||Bollywood A to Z Mp3 Song', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(118, 'S - T - U', '', '', '|66|85|115|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||115||Bollywood A to Z Mp3 Song', 'A', 'D', 0, 0, 0, 0, 0, 10, ''),
(119, 'P - Q - R', '', '', '|66|85|115|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||115||Bollywood A to Z Mp3 Song', 'A', 'D', 0, 0, 0, 0, 0, 12, ''),
(120, 'M - N - O', '', '', '|66|85|115|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||115||Bollywood A to Z Mp3 Song', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(121, 'J - K - L', '', '', '|66|85|115|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||115||Bollywood A to Z Mp3 Song', 'A', 'D', 0, 0, 0, 0, 0, 10, ''),
(122, 'G - H - I', '', '', '|66|85|115|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||115||Bollywood A to Z Mp3 Song', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(123, 'D - E - F', '', '', '|66|85|115|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||115||Bollywood A to Z Mp3 Song', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(124, 'A - B - C', '', '', '|66|85|115|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||115||Bollywood A to Z Mp3 Song', 'A', 'D', 0, 0, 0, 0, 0, 10, ''),
(125, 'Q', '', '', '|66|85|115|119|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||115||Bollywood A to Z Mp3 Song||119||P - Q - R', 'A', 'D', 0, 0, 0, 0, 0, 10, ''),
(126, 'Qaidi Band (2017) Mp3 Songs', '', '', '|66|85|115|119|125|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||115||Bollywood A to Z Mp3 Song||119||P - Q - R||125||Q', 'A', 'F', 0, 0, 0, 0, 0, 10, ''),
(127, 'J', '', '', '|66|85|115|121|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||115||Bollywood A to Z Mp3 Song||121||J - K - L', 'A', 'D', 0, 0, 0, 0, 0, 10, ''),
(128, 'Jab Harry Met Sejal (2017) Mp3 Songs', '', '', '|66|85|115|121|127|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||115||Bollywood A to Z Mp3 Song||121||J - K - L||127||J', 'A', 'F', 0, 0, 0, 0, 0, 10, ''),
(129, 'Bollywood Video Song', '', '', '|17|', '||17||Videos', 'A', 'D', 0, 0, 0, 0, 0, 6, ''),
(130, 'Bollywood (3GP, MP4 & HD MP4)', '', '', '|17|129|', '||17||Videos||129||Bollywood Video Song', 'A', 'D', 0, 0, 0, 0, 0, 6, ''),
(131, 'J - K - L', '', '', '|17|129|130|', '||17||Videos||129||Bollywood Video Song||130||Bollywood (3GP, MP4 & HD MP4)', 'A', 'D', 0, 0, 0, 0, 0, 3, ''),
(132, 'Jab Harry Met Sejal (2017) HD Video Song', '', '', '|17|129|130|131|', '||17||Videos||129||Bollywood Video Song||130||Bollywood (3GP, MP4 & HD MP4)||131||J - K - L', 'A', 'D', 0, 0, 0, 0, 0, 3, ''),
(133, 'Hawayein (Jab Harry Met Sejal) HD Video Song', '', 'Hawayein (Jab Harry Met Sejal) HD Video Song By SR, Sing By Arijit Singh Full HD Video 1080p 720p 360p 240p Full Video Song Feee Download.', '|17|129|130|131|132|', '||17||Videos||129||Bollywood Video Song||130||Bollywood (3GP, MP4 & HD MP4)||131||J - K - L||132||Jab Harry Met Sejal (2017) HD Video Song', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(134, 'Single Indian POP', '', '', '|66|81|', '||66||Full MP3 Songs||81||Indipop MP3 Songs', 'A', 'D', 0, 1, 0, 0, 0, 10, ''),
(135, 'Indipop Albums', '', '', '|66|81|', '||66||Full MP3 Songs||81||Indipop MP3 Songs', 'A', 'D', 0, 2, 0, 0, 0, 29, ''),
(136, 'Bollywood Special Female Cover Mp3 Songs', '', '', '|66|81|135|', '||66||Full MP3 Songs||81||Indipop MP3 Songs||135||Indipop Albums', 'A', 'D', 0, 0, 0, 0, 0, 15, ''),
(137, 'Tseries Mixtape 2017 - MP3 Songs', '', '', '|66|81|135|', '||66||Full MP3 Songs||81||Indipop MP3 Songs||135||Indipop Albums', 'A', 'F', 0, 0, 0, 0, 0, 6, ''),
(138, 'Hawayein (Jab Harry Met Sejal) Female Cover Version Mp3 Song', '', 'Hawayein (Jab Harry Met Sejal) Female Cover Version Full Mp3 Song,	Hawayein (Jab Harry Met Sejal) Female Cover Version 320Kbps 128Kbps 64Kbps Ringtone Free Download.', '|66|81|135|136|', '||66||Full MP3 Songs||81||Indipop MP3 Songs||135||Indipop Albums||136||Bollywood Special Female Cover Mp3 Songs', 'A', 'F', 0, 0, 0, 0, 0, 5, ''),
(139, 'B', '', '', '|66|85|115|124|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||115||Bollywood A to Z Mp3 Song||124||A - B - C', 'A', 'D', 0, 0, 0, 0, 0, 2, ''),
(140, 'Babumoshai Bandookbaaz (2017) Mp3 Songs', '', '', '|66|85|115|124|139|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||115||Bollywood A to Z Mp3 Song||124||A - B - C||139||B', 'A', 'F', 0, 0, 0, 0, 0, 2, ''),
(141, 'Piya More (Baadshaho) Female Cover Version Mp3 Song', '', '', '|66|81|135|136|', '||66||Full MP3 Songs||81||Indipop MP3 Songs||135||Indipop Albums||136||Bollywood Special Female Cover Mp3 Songs', 'A', 'F', 0, 0, 0, 0, 0, 5, ''),
(142, 'Dada Giri By Bohemia Sab Bhanot', '', 'Dada Giri By Bohemia Sab Bhanot 320Kbps 128Kbps 64Kbps Free Download.', '|66|82|108|110|', '||66||Full MP3 Songs||82||Punjabi MP3 Songs||108||Punjabi Single||110||Punjabi New Hits', 'A', 'F', 0, 0, 0, 0, 0, 2, ''),
(143, 'Dada Giri By Bohemia Sab Bhanot HD Video Song', '', '', '|17|111|112|', '||17||Videos||111||Punjabi Video Song||112||All Punjabi Hits Videos', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(144, 'Indian Pop Video Song', '', '', '|17|', '||17||Videos', 'A', 'D', 0, 0, 0, 0, 0, 15, ''),
(145, 'Indian Pop New Video Songs', '', '', '|17|144|', '||17||Videos||144||Indian Pop Video Song', 'A', 'D', 0, 0, 0, 0, 0, 15, ''),
(146, 'Duniya Ab Jo Kahe (Atif Aslam) Meesha Shafi Video Song', '', 'Duniya Ab Jo Kahe (Atif Aslam) Meesha Shafi Video Download, Duniya Ab Jo Kahe (Atif Aslam) Meesha Shafi Video Free Download, Duniya Ab Jo Kahe (Atif Aslam) Meesha Shafi Video 1080p Download.', '|17|144|145|', '||17||Videos||144||Indian Pop Video Song||145||Indian Pop New Video Songs', 'A', 'F', 0, 0, 0, 0, 0, 4, ''),
(147, 'Duniya Ab Jo Kahe (Atif Aslam) - Meesha Shafi ', '', 'Duniya Ab Jo Kahe (Atif Aslam) Meesha Shafi Full Mp3 Song 320Kbps 128Kbps 64Kbps Free Download ', '|66|81|134|', '||66||Full MP3 Songs||81||Indipop MP3 Songs||134||Single Indian POP', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(148, 'The Kapil Sharma Show - All Episodes', '', '', '|17|18|22|31|56|57|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ||31||S - T - U ||56||S||57||Sony Tv Serial Full Episode Video Songs ', 'A', 'F', 0, 0, 0, 0, 0, 1, ''),
(149, 'The Drama Company (Sony Tv) All Episodes', '', '', '|17|18|22|31|56|57|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ||31||S - T - U ||56||S||57||Sony Tv Serial Full Episode Video Songs ', 'A', 'D', 0, 0, 0, 0, 0, 2, ''),
(150, 'The Drama Company 22nd July 2017 Episode 2', '', '', '|17|18|22|31|56|57|149|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ||31||S - T - U ||56||S||57||Sony Tv Serial Full Episode Video Songs ||149||The Drama Company (Sony Tv) All Episodes', 'A', 'F', 0, 0, 0, 0, 0, 2, ''),
(151, 'The Drama Company 29th July 2017 Episode 3 Video Song', '', '', '|17|18|22|31|56|57|149|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ||31||S - T - U ||56||S||57||Sony Tv Serial Full Episode Video Songs ||149||The Drama Company (Sony Tv) All Episodes', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(152, 'The Drama Company 30th July 2017 Episode 3 Video Song', '', '', '|17|18|22|31|56|57|149|', '||17||Videos||18||Tv Serial Full Episode Video||22||Hindi Tv Serial Video Songs ||31||S - T - U ||56||S||57||Sony Tv Serial Full Episode Video Songs ||149||The Drama Company (Sony Tv) All Episodes', 'A', 'N', 0, 0, 0, 0, 0, 0, ''),
(153, 'Ambarsariya Suit Suit (T-Series Mixtape) Kanika Kapoor, Guru Randhawa Video Song', '', '', '|17|144|145|', '||17||Videos||144||Indian Pop Video Song||145||Indian Pop New Video Songs', 'A', 'F', 0, 0, 0, 0, 0, 5, ''),
(154, 'A', '', '', '|66|85|115|124|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||115||Bollywood A to Z Mp3 Song||124||A - B - C', 'A', 'D', 0, 0, 0, 0, 0, 8, ''),
(155, 'A Gentleman (2017) Mp3 Songs', '', '', '|66|85|115|124|154|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||115||Bollywood A to Z Mp3 Song||124||A - B - C||154||A', 'A', 'D', 0, 0, 0, 0, 0, 8, ''),
(156, 'Baat Ban Jaye (A Gentleman) Priya Saraiya Siddharth Basrur', '', 'Baat Ban Jaye (A Gentleman) Priya Saraiya Siddharth Basrur Mp3 Song Download,Baat Ban Jaye (A Gentleman) Priya Saraiya Siddharth Basrur 320Kbps Full Mp3 Song.', '|66|85|115|124|154|155|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||115||Bollywood A to Z Mp3 Song||124||A - B - C||154||A||155||A Gentleman (2017) Mp3 Songs', 'A', 'F', 0, 0, 0, 0, 0, 2, ''),
(157, 'Disco Disco (A Gentleman) Benny Dayal Shirley Setia', '', 'Baat Ban Jaye (A Gentleman) Priya Saraiya Siddharth Basrur Mp3 Song Download,Baat Ban Jaye (A Gentleman) Priya Saraiya Siddharth Basrur 320Kbps Full Mp3 Song.', '|66|85|115|124|154|155|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||115||Bollywood A to Z Mp3 Song||124||A - B - C||154||A||155||A Gentleman (2017) Mp3 Songs', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(158, 'Indi-Pop NEW Hits', '', '', '|66|81|', '||66||Full MP3 Songs||81||Indipop MP3 Songs', 'A', 'F', 0, 0, 0, 0, 0, 10, ''),
(159, 'Mp3 Tones', '', '', '|65|', '||65||Ringtones', 'A', 'D', 0, 0, 0, 0, 0, 19, ''),
(160, 'Indian POP Ringtone', '', '', '|65|159|', '||65||Ringtones||159||Mp3 Tones', 'A', 'F', 0, 0, 0, 0, 0, 5, ''),
(161, 'Punjabi Pop Ringtone', '', '', '|65|159|', '||65||Ringtones||159||Mp3 Tones', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(162, 'New Bollywood Ringtone', '', '', '|65|159|', '||65||Ringtones||159||Mp3 Tones', 'A', 'D', 0, 0, 0, 0, 0, 3, ''),
(163, 'A Gentleman (2017) Ringtone', '', '', '|65|159|162|', '||65||Ringtones||159||Mp3 Tones||162||New Bollywood Ringtone', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(164, 'Rap Battle By Whistle Millind Gaba', '', 'download Whistle Millind Gaba Rap Battle mp3 song. download Rap Battle Whistle Millind Gaba 320Kbps 128Kbps 64Kbps 48Kbps mp3 song', '|66|82|108|110|', '||66||Full MP3 Songs||82||Punjabi MP3 Songs||108||Punjabi Single||110||Punjabi New Hits', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(165, 'Think Once By Prabh Gill Roach killa', '', 'download Prabh Gill Roach killa Think Once mp3 song. download Think Once Prabh Gill Roach killa 320Kbps 128Kbps 64Kbps 48Kbps mp3 song', '|66|82|108|110|', '||66||Full MP3 Songs||82||Punjabi MP3 Songs||108||Punjabi Single||110||Punjabi New Hits', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(166, 'Koka By Tee Thapar Ft.Juggy D, DJ Dips', '', '', '|66|82|108|110|', '||66||Full MP3 Songs||82||Punjabi MP3 Songs||108||Punjabi Single||110||Punjabi New Hits', 'A', 'F', 0, 0, 0, 0, 0, 2, ''),
(167, '66 Da Flat By Sukhy Maan', '', '', '|66|82|108|110|', '||66||Full MP3 Songs||82||Punjabi MP3 Songs||108||Punjabi Single||110||Punjabi New Hits', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(168, 'Zero Figure Tera - Prince Narula', '', '', '|66|82|108|110|', '||66||Full MP3 Songs||82||Punjabi MP3 Songs||108||Punjabi Single||110||Punjabi New Hits', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(169, 'Jhooth - Gitaz Bindrakhia', '', '', '|66|82|108|110|', '||66||Full MP3 Songs||82||Punjabi MP3 Songs||108||Punjabi Single||110||Punjabi New Hits', 'A', 'F', 0, 0, 0, 0, 0, 1, ''),
(170, 'Soniye - Bhinda Aujla', '', '', '|66|82|108|110|', '||66||Full MP3 Songs||82||Punjabi MP3 Songs||108||Punjabi Single||110||Punjabi New Hits', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(171, 'Single DJ Remix Mp3', '', '', '|66|79|', '||66||Full MP3 Songs||79||DJ Remix MP3 Songs', 'A', 'D', 0, 0, 0, 0, 0, 5, ''),
(172, 'Bollywood Singel DJ Remix Mp3 Songs', '', '', '|66|79|171|', '||66||Full MP3 Songs||79||DJ Remix MP3 Songs||171||Single DJ Remix Mp3', 'A', 'F', 0, 0, 0, 0, 0, 5, ''),
(173, 'Vanjhali - Nooran Sisters HD Videos', '', '', '|17|111|112|', '||17||Videos||111||Punjabi Video Song||112||All Punjabi Hits Videos', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(174, 'Single Ringtone', '', '', '|65|159|', '||65||Ringtones||159||Mp3 Tones', 'A', 'D', 0, 0, 0, 0, 0, 8, ''),
(175, 'Vanjhali - Nooran Sisters Ringtone', '', 'Main Vich Tain Di Main Vich Tain Di Tunak Tunak Vich Tunak Tunak Vich Tu Appe Ranjha Appe Ranjha Te Aap Vanjhali Aap Kare Foon Foon Nimmi Nimmi Mithi Mithi Duron Kite Ranjhna Ve Aawe Teri Vanjhali Di Hook Nimmi Nimmi Mithi Mithi Duron Kite Ranjhna Ve Aawe Teri Vanjhali Di Hook Nimmi Nimmi Mithi Mithi Duron Kite Ranjhna Ve Aawe Teri Vanjhali Di Hook Ho Dange Teri Vanjhali Di Hook Aawe Teri Vanjhali Di Hook', '|65|159|174|', '||65||Ringtones||159||Mp3 Tones||174||Single Ringtone', 'A', 'F', 0, 0, 0, 0, 0, 5, ''),
(176, 'Tere Message Ringtone Karan Sra Ft Sara Gurpal', '', '', '|65|159|174|', '||65||Ringtones||159||Mp3 Tones||174||Single Ringtone', 'A', 'F', 0, 0, 0, 0, 0, 2, ''),
(177, 'Tere Message Karan Sra Ft Sara Gurpal', '', '', '|66|82|108|110|', '||66||Full MP3 Songs||82||Punjabi MP3 Songs||108||Punjabi Single||110||Punjabi New Hits', 'A', 'F', 0, 0, 0, 0, 0, 1, ''),
(178, 'Tere Message Karan Sra Ft Sara Gurpal HD Video', '', 'Tere Message Karan Sra Ft Sara Gurpal Full HD Video 1080p 720p 480p 360p Free Download.', '|17|111|112|', '||17||Videos||111||Punjabi Video Song||112||All Punjabi Hits Videos', 'A', 'F', 0, 0, 0, 0, 0, 1, ''),
(179, 'Chandralekha (A Gentleman)', '', 'Chandralekha (A Gentleman) Full Mp3 Song, Chandralekha (A Gentleman) Remix Mp3 Song, Chandralekha (A Gentleman) 320Kbps 128Kbps 64Kbps Ringtone Free Download, Chandralekha (A Gentleman) MrJatt.', '|66|85|115|124|154|155|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||115||Bollywood A to Z Mp3 Song||124||A - B - C||154||A||155||A Gentleman (2017) Mp3 Songs', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(180, 'Raftaar (The Rally) Nakash Aziz', '', 'Raftaar (The Rally) Nakash Aziz Full Mp3 Song 320Kbps 128Kbps Ringtone.', '|66|85|114|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||114||Bollywood Single Mp3 Song', 'A', 'F', 0, 0, 0, 0, 0, 2, ''),
(181, 'P', '', '', '|66|85|115|119|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||115||Bollywood A to Z Mp3 Song||119||P - Q - R', 'A', 'D', 0, 0, 0, 0, 0, 2, ''),
(182, 'Pappa Tamne Nahi Samjaay (2017) MP3 Song', '', 'Pappa Tamne Nahi Samjaay (2017) Full Album Free Download, Pappa Tamne Nahi Samjaay (2017)  320Kbps 128Kbps 64Kbps 192Kbps, Pappa Tamne Nahi Samjaay (2017)  Ringtone Free Download, Pappa Tamne Nahi Samjaay (2017)  Singers By Shaan, Nakash Aziz, Mirande Shah, Binny Sharma (Rap).', '|66|85|115|119|181|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||115||Bollywood A to Z Mp3 Song||119||P - Q - R||181||P', 'A', 'F', 0, 0, 0, 0, 0, 2, ''),
(183, 'Bye Bye Builder (Clash of Clans) New Videos', '', 'Bye Bye Builder (Clash of Clans) New Video Sing, Bye Bye Builder (Clash of Clans)?, Bye Bye Builder (Clash of Clans)Full Hd videos 1080p 720p 460p 360p free download.', '|17|144|145|', '||17||Videos||144||Indian Pop Video Song||145||Indian Pop New Video Songs', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(184, 'Sunakhi by Kaur B', '', '', '|66|82|108|110|', '||66||Full MP3 Songs||82||Punjabi MP3 Songs||108||Punjabi Single||110||Punjabi New Hits', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(185, 'Ghungta (Babumoshai Bandookbaaz) Ringtone Neha Kakkar', '', 'Abhi To Bas Sabh ki Nazar Dekhe Bas Mera Figure(x2) Dil Aankhon Mein Tharak Jaye Re Socho Kya Haal Hoga Kya Bawal Hoga Jo Ye Chehre Se Sarak Jaye Hye Re Hye Mera Ghungta(x2) Hosh Udaye Mera Ghungta Hye Re Hye Mera Ghungta Laaj Se Main Mar Jau Re Koi Udaye Mera Ghungta', '|65|159|174|', '||65||Ringtones||159||Mp3 Tones||174||Single Ringtone', 'A', 'F', 0, 0, 0, 0, 0, 1, ''),
(186, 'Back In Game by Aarsh Benipal Deep Jandu', '', '', '|66|82|108|110|', '||66||Full MP3 Songs||82||Punjabi MP3 Songs||108||Punjabi Single||110||Punjabi New Hits', 'A', 'F', 0, 0, 0, 0, 0, 2, ''),
(187, 'G Wagon by Goldy Goraya Ft Bohemia', '', '', '|66|82|108|110|', '||66||Full MP3 Songs||82||Punjabi MP3 Songs||108||Punjabi Single||110||Punjabi New Hits', 'A', 'F', 0, 0, 0, 0, 0, 2, ''),
(188, 'Cockpit (2017)', '', '', '|66|84|89|', '||66||Full MP3 Songs||84||Bengali MP3 Songs||89||Bengali Movie (2017) MP3 Songs', 'A', 'F', 0, 0, 0, 0, 0, 2, ''),
(189, 'Shama Hai Jali by Sanam Puri', '', 'Download Shama Hai Jali Sanam Puri, Shama Hai Jali Sanam Puri Full Song 320Kbps 128Kbps 64 Kbps free download ringtone download', '|66|81|134|', '||66||Full MP3 Songs||81||Indipop MP3 Songs||134||Single Indian POP', 'A', 'F', 0, 0, 0, 0, 0, 4, ''),
(190, 'Kudiya Shehar Di (Poster Boys) Daler Mehndi Neha Kakkar', '', '', '|66|85|114|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||114||Bollywood Single Mp3 Song', 'A', 'F', 0, 0, 0, 0, 0, 5, ''),
(191, 'Coke Studio Season 10', '', '', '|66|81|135|', '||66||Full MP3 Songs||81||Indipop MP3 Songs||135||Indipop Albums', 'A', 'D', 0, 0, 0, 0, 0, 8, ''),
(192, 'Allahu Akbar (Coke Studio Season 10) Ahmed Jehanzeb Shafqat Amanat Ali', '', '', '|66|81|135|191|', '||66||Full MP3 Songs||81||Indipop MP3 Songs||135||Indipop Albums||191||Coke Studio Season 10', 'A', 'F', 0, 0, 0, 0, 0, 4, ''),
(193, 'Muntazir (Coke Studio Season 10) Danyal Zafar, Momina Mustehsan', '', '', '|66|81|135|191|', '||66||Full MP3 Songs||81||Indipop MP3 Songs||135||Indipop Albums||191||Coke Studio Season 10', 'A', 'F', 0, 0, 0, 0, 0, 2, ''),
(194, 'Ranjish Hi Sahi (Coke Studio Season 10) Ali Sethi', '', '', '|66|81|135|191|', '||66||Full MP3 Songs||81||Indipop MP3 Songs||135||Indipop Albums||191||Coke Studio Season 10', 'A', 'F', 0, 0, 0, 0, 0, 2, ''),
(195, 'Tere Bin Nahi Lagda By Armaan Malik', '', 'download Armaan Malik Tere Bin Nahi Lagda mp3 song. download Tere Bin Nahi Lagda Armaan Malik 320Kbps 128Kbps 64Kbps 48Kbps mp3 song. Tere Bin Nahi Lagda Is A Single Track released on 2017.Tere Bin Nahi Lagda single track music by & lyrics by Download', '|66|85|114|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||114||Bollywood Single Mp3 Song', 'A', 'F', 0, 0, 0, 0, 0, 4, ''),
(196, 'Friends by Justin Bieber', '', '', '|66|85|114|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||114||Bollywood Single Mp3 Song', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(197, 'Thoda Aur (T-Series Acoustics) Neha Kakkar', '', 'Thoda Aur - T-Series Acoustics Neha Kakkar Video Song Download, Thoda Aur - T-Series Acoustics Neha Kakkar Download HD Video Song, Thoda Aur - T-Series Acoustics Neha Kakkar 1080p Full HD Video Download', '|66|81|134|', '||66||Full MP3 Songs||81||Indipop MP3 Songs||134||Single Indian POP', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(198, 'Unchi Hai Building (Revibed) Mashup Dj Lijo George DJ Chetas', '', '', '|17|144|145|', '||17||Videos||144||Indian Pop Video Song||145||Indian Pop New Video Songs', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(199, 'Bhojpuri Movies Mp3 Song', '', '', '|66|76|', '||66||Full MP3 Songs||76||Bhojpuri MP3 Songs', 'A', 'D', 0, 0, 0, 0, 0, 1, ''),
(200, 'Bhojpuri New Movies Mp3 Song', '', '', '|66|76|199|', '||66||Full MP3 Songs||76||Bhojpuri MP3 Songs||199||Bhojpuri Movies Mp3 Song', 'A', 'D', 0, 0, 0, 0, 0, 1, ''),
(201, 'Arjun (2017)', '', 'Arjun (Mayur Kumar, Shreya Mishra) (2017) Bhojpuri Movie Mp3 Songs Full Album Mp3 Song Download, Zip Download 320Kbps.', '|66|76|199|200|', '||66||Full MP3 Songs||76||Bhojpuri MP3 Songs||199||Bhojpuri Movies Mp3 Song||200||Bhojpuri New Movies Mp3 Song', 'A', 'F', 0, 0, 0, 0, 0, 1, ''),
(202, 'S', '', '', '|66|85|115|118|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||115||Bollywood A to Z Mp3 Song||118||S - T - U', 'A', 'D', 0, 0, 0, 0, 0, 10, ''),
(203, 'Shaadi Mein Zaroor Aana (2017)', '', '', '|66|85|115|118|202|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||115||Bollywood A to Z Mp3 Song||118||S - T - U||202||S', 'A', 'D', 0, 0, 0, 0, 0, 10, ''),
(204, 'Main Hoon Saath Tere (Shaadi Mein Zaroor Aana) Arijit Singh', '', '', '|66|85|115|118|202|203|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||115||Bollywood A to Z Mp3 Song||118||S - T - U||202||S||203||Shaadi Mein Zaroor Aana (2017)', 'A', 'F', 0, 0, 0, 0, 0, 5, ''),
(205, 'Aasman Sitaro Se chamakne Laga (Shaadi Mein Zaroor Aana) Arijit Singh', '', '', '|66|85|115|118|202|203|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||115||Bollywood A to Z Mp3 Song||118||S - T - U||202||S||203||Shaadi Mein Zaroor Aana (2017)', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(206, 'Kkill By Bunny S Ft. Enzo', '', '', '|66|82|108|110|', '||66||Full MP3 Songs||82||Punjabi MP3 Songs||108||Punjabi Single||110||Punjabi New Hits', 'A', 'F', 0, 0, 0, 0, 0, 4, ''),
(207, 'Hum Nahi Sudhrenge (Golmaal Again) Female Cover Version Mp3 Song', '', 'download Neha Kakkar, Sonu Kakkar, Suprabha KV, Ritu Agarwal Hum Nahi Sudhrenge (Golmaal Again) Female Cover Version 320Kbps.', '|66|81|135|136|', '||66||Full MP3 Songs||81||Indipop MP3 Songs||135||Indipop Albums||136||Bollywood Special Female Cover Mp3 Songs', 'A', 'F', 0, 0, 0, 0, 0, 4, ''),
(208, 'Kya Tumhe Yaad He (RAAZ) Female Cover by Suprabha KV', '', '', '|66|81|135|136|', '||66||Full MP3 Songs||81||Indipop MP3 Songs||135||Indipop Albums||136||Bollywood Special Female Cover Mp3 Songs', 'A', 'F', 0, 0, 0, 0, 0, 1, ''),
(209, 'Paalinchara Pilloda (Adirindhi) HD Video', '', 'Adirindhi - Paalinchara Pilloda Telugu Song Promo | Vijay | A R Rahman | Atlee', '|67|74|', '||67||Upcoming Movie Info||74||Upcoming Songs', 'A', 'F', 0, 0, 0, 0, 0, 4, ''),
(210, 'Itna Naa Milo Sonu Kakkar HD Video', '', '', '|67|74|', '||67||Upcoming Movie Info||74||Upcoming Songs', 'A', 'F', 0, 0, 0, 0, 0, 4, ''),
(211, 'Jogi (Shaadi Mein Zaroor Aana) Yasser Desai, Aakanksha Sharma', '', '', '|66|85|115|118|202|203|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||115||Bollywood A to Z Mp3 Song||118||S - T - U||202||S||203||Shaadi Mein Zaroor Aana (2017)', 'A', 'F', 0, 0, 0, 0, 0, 2, ''),
(212, 'S-T-U', '', '', '|17|129|130|', '||17||Videos||129||Bollywood Video Song||130||Bollywood (3GP, MP4 & HD MP4)', 'A', 'D', 0, 0, 0, 0, 0, 3, ''),
(213, 'S', '', '', '|17|129|130|212|', '||17||Videos||129||Bollywood Video Song||130||Bollywood (3GP, MP4 & HD MP4)||212||S-T-U', 'A', 'D', 0, 0, 0, 0, 0, 3, ''),
(214, 'Shaadi Mein Zaroor Aana (2017) HD Videos', '', '', '|17|129|130|212|213|', '||17||Videos||129||Bollywood Video Song||130||Bollywood (3GP, MP4 & HD MP4)||212||S-T-U||213||S', 'A', 'D', 0, 0, 0, 0, 0, 3, ''),
(215, 'Jogi (Shaadi Mein Zaroor Aana) HD Video', '', '', '|17|129|130|212|213|214|', '||17||Videos||129||Bollywood Video Song||130||Bollywood (3GP, MP4 & HD MP4)||212||S-T-U||213||S||214||Shaadi Mein Zaroor Aana (2017) HD Videos', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(216, 'Tere Ishq Mein by Arijit Singh', '', '', '|66|85|114|', '||66||Full MP3 Songs||85||Bollywood MP3 Songs||114||Bollywood Single Mp3 Song', 'A', 'F', 0, 0, 0, 0, 0, 3, ''),
(217, 'Chol Naa Jai (Amazon Obhijaan) Arijit Singh', '', 'Chol Naa Jai (Amazon Obhijaan) Arijit Singh Full Mp3.', '|66|84|86|', '||66||Full MP3 Songs||84||Bengali MP3 Songs||86||Bengali Single Songs', 'A', 'F', 0, 0, 0, 0, 0, 3, '');

-- --------------------------------------------------------

--
-- Table structure for table `download_history`
--

CREATE TABLE `download_history` (
  `id` int(11) NOT NULL,
  `date` varchar(8) DEFAULT NULL,
  `file_id` int(11) DEFAULT NULL,
  `extension` varchar(4) DEFAULT NULL,
  `hits` int(5) DEFAULT '0'
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `files`
--

CREATE TABLE `files` (
  `id` int(11) NOT NULL,
  `file_name` varchar(255) DEFAULT NULL,
  `category_id` int(11) DEFAULT '0',
  `description` text,
  `singer` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci DEFAULT NULL,
  `tags` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci DEFAULT NULL,
  `size` int(9) DEFAULT '0',
  `today` int(5) DEFAULT '0',
  `download` int(6) DEFAULT '0',
  `extension` varchar(4) DEFAULT NULL,
  `ord` int(4) DEFAULT '0',
  `status` varchar(1) DEFAULT 'A',
  `url` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `files`
--

INSERT INTO `files` (`id`, `file_name`, `category_id`, `description`, `singer`, `tags`, `size`, `today`, `download`, `extension`, `ord`, `status`, `url`, `created_at`) VALUES
(5, 'Raftaar Performance IPL 2017 1080p Full HD Video(RaxJatt.com).mp4', 43, '', '', 'Tv Serial Full Episode Video, Tv Advertisements Videos , Raftaar Performance IPL 2017 Video , Raftaar Performance IPL 2017 1080p Full HD Video', 3248, 11, 11, 'MP4', 0, 'F', '', '2017-07-25 14:03:39'),
(6, 'Raftaar Performance IPL 2017 720p Full HD Video(RaxJatt.com).mp4', 43, '', '', 'Tv Serial Full Episode Video, Tv Advertisements Videos , Raftaar Performance IPL 2017 Video , Raftaar Performance IPL 2017 720p Full HD Video', 3248, 6, 6, 'MP4', 0, 'F', '', '2017-07-25 14:03:49'),
(7, 'Raftaar Performance IPL 2017 480p Full HD Video(RaxJatt.com).mp4', 43, '', '', 'Tv Serial Full Episode Video, Tv Advertisements Videos , Raftaar Performance IPL 2017 Video , Raftaar Performance IPL 2017 480p Full HD Video', 3248, 9, 9, 'MP4', 0, 'F', '', '2017-07-25 14:04:03'),
(8, 'Baaton Ko Teri - Never Let You Go (Zain Worldwide) 1080p Full HD Video(RaxJatt.com).mp4', 44, '', '', 'Tv Serial Full Episode Video, Tv Advertisements Videos , Baaton Ko Teri - Never Let You Go (Zain Worldwide) HD Video, Baaton Ko Teri - Never Let You Go (Zain Worldwide) 1080p Full HD Video', 3248, 7, 7, 'MP4', 0, 'A', '', '2017-07-25 14:05:01'),
(9, 'Baaton Ko Teri - Never Let You Go (Zain Worldwide) 720p Full HD Video(RaxJatt.com).mp4', 44, '', '', 'Tv Serial Full Episode Video, Tv Advertisements Videos , Baaton Ko Teri - Never Let You Go (Zain Worldwide) HD Video, Baaton Ko Teri - Never Let You Go (Zain Worldwide) 720p Full HD Video', 3248, 2, 2, 'MP4', 0, 'A', '', '2017-07-25 14:05:26'),
(10, 'Baaton Ko Teri - Never Let You Go (Zain Worldwide) 480p Full HD Video(RaxJatt.com).mp4', 44, '', '', 'Tv Serial Full Episode Video, Tv Advertisements Videos , Baaton Ko Teri - Never Let You Go (Zain Worldwide) HD Video, Baaton Ko Teri - Never Let You Go (Zain Worldwide) 480p Full HD Video', 3248, 2, 2, 'MP4', 0, 'A', '', '2017-07-25 14:05:37'),
(11, 'Selfiestan Humara (Virat Kohli) 720p Video(RaxJatt.com).mp4', 45, '', '', 'Tv Serial Full Episode Video, Tv Advertisements Videos , Selfiestan Humara (Virat Kohli) Gionee A1 Video , Selfiestan Humara (Virat Kohli) 720p Video', 3248, 5, 5, 'MP4', 0, 'A', '', '2017-07-25 14:06:32'),
(12, 'Selfiestan Humara (Virat Kohli) 480p Video(RaxJatt.com).mp4', 45, '', '', 'Tv Serial Full Episode Video, Tv Advertisements Videos , Selfiestan Humara (Virat Kohli) Gionee A1 Video , Selfiestan Humara (Virat Kohli) 480p Video', 3248, 10, 10, 'MP4', 0, 'A', '', '2017-07-25 14:06:45'),
(13, 'Selfiestan Humara (Virat Kohli) 360p Video(RaxJatt.com).mp4', 45, '', '', 'Tv Serial Full Episode Video, Tv Advertisements Videos , Selfiestan Humara (Virat Kohli) Gionee A1 Video , Selfiestan Humara (Virat Kohli) 360p Video', 3248, 5, 5, 'MP4', 0, 'A', '', '2017-07-25 14:07:02'),
(14, 'Clash of Clans Welcome To The Builder Base (New Update) 1080p Full HD Video(RaxJatt.com).mp4', 46, '', '', 'Tv Serial Full Episode Video, Tv Advertisements Videos , Clash of Clans Welcome To The Builder Base (New Update) Video , Clash of Clans Welcome To The Builder Base (New Update) 1080p Full HD Video', 3248, 4, 4, 'MP4', 0, 'A', '', '2017-07-25 14:08:34'),
(15, 'Clash of Clans Welcome To The Builder Base (New Update) 720p Full HD Video(RaxJatt.com).mp4', 46, '', '', 'Tv Serial Full Episode Video, Tv Advertisements Videos , Clash of Clans Welcome To The Builder Base (New Update) Video , Clash of Clans Welcome To The Builder Base (New Update) 720p Full HD Video', 3248, 6, 6, 'MP4', 0, 'A', '', '2017-07-25 14:08:48'),
(16, 'Clash of Clans Welcome To The Builder Base (New Update) 360p Full HD Video(RaxJatt.com).mp4', 46, '', '', 'Tv Serial Full Episode Video, Tv Advertisements Videos , Clash of Clans Welcome To The Builder Base (New Update) Video , Clash of Clans Welcome To The Builder Base (New Update) 360p Full HD Video', 3248, 5, 5, 'MP4', 0, 'A', '', '2017-07-25 14:09:02'),
(17, 'Naagin 2 (Episode 80) 31th May 2017(RaxJatt.com).mp4', 49, '', '', 'Hindi Tv Serial Video Songs , M - N - O , Naagin Season 2 (Colors Tv ) All Episode Video, Naagin 2 (Episode 80) 31th May 2017', 3248, 0, 0, 'MP4', 0, 'A', '', '2017-07-25 14:11:28'),
(18, 'Taarak Mehta Ka Ooltah Chashmah Episode 3025 - 16th June 2017(RaxJatt.com).mp4', 61, '', '', 'Sab Tv Serial Video Songs , Sab Tv Serial Video Songs, Taarak Mehta Ka Ooltah Chashmah All Full Episodes Video Songs, Taarak Mehta Ka Ooltah Chashmah Episode 3025 - 16th June 2017', 3248, 0, 0, 'MP4', 0, 'A', '', '2017-07-25 14:22:09'),
(19, 'General (Zack Knight)(RaxJatt.com).mp3', 75, 'Zack Knight', '', '', 3215051, 8, 8, 'MP3', 0, 'F', '', '2017-07-25 14:55:58'),
(20, 'Say No To Drugs (Tanmoy Saadhak)(RaxJatt.com).mp3', 87, 'Tanmoy Saadhak', '', 'Bengali MP3 Songs, Bengali Single Songs, Say No To Drugs - Tanmoy Saadhak, Say No To Drugs (Tanmoy Saadhak)', 3299631, 13, 13, 'MP3', 0, 'A', '', '2017-07-25 15:03:35'),
(21, 'Say No To Drugs (Tanmoy Saadhak) - 320Kbps(RaxJatt.com).mp3', 87, 'Tanmoy Saadhak', '', 'Bengali MP3 Songs, Bengali Single Songs, Say No To Drugs - Tanmoy Saadhak, Say No To Drugs (Tanmoy Saadhak) - 320Kbps', 7851636, 7, 7, 'MP3', 0, 'A', '', '2017-07-25 15:04:05'),
(22, 'Tattooz - SP Ft.Arob 320Kbps(RaxJatt.com).mp3', 88, 'SP Ft.Arob', '', 'Bengali MP3 Songs, Bengali Single Songs, Tattooz - SP Ft.Arob, Tattooz - SP Ft.Arob 320Kbps', 6014767, 3, 3, 'MP3', 0, 'A', '', '2017-07-25 15:06:24'),
(23, 'Tattooz - SP Ft.Arob(RaxJatt.com).mp3', 88, 'SP Ft.Arob', '', 'Bengali MP3 Songs, Bengali Single Songs, Tattooz - SP Ft.Arob, Tattooz - SP Ft.Arob', 2723965, 3, 3, 'MP3', 0, 'A', '', '2017-07-25 15:06:47'),
(24, 'Shona Bondhu (Noor Jahan) Raj Barman Prashmita 320Kbps(RaxJatt.com).mp3', 93, '', '', 'Bengali Movie (2017) MP3 Songs, Noor Jahan (2017) Mp3 Song, Shona Bondhu (Noor Jahan) Raj Barman Prashmita, Shona Bondhu (Noor Jahan) Raj Barman Prashmita 320Kbps', 7181063, 11, 11, 'MP3', 0, 'A', '', '2017-07-25 15:17:12'),
(25, 'Shona Bondhu (Noor Jahan) Raj Barman Prashmita 128Kbps(RaxJatt.com).mp3', 93, '', '', 'Bengali Movie (2017) MP3 Songs, Noor Jahan (2017) Mp3 Song, Shona Bondhu (Noor Jahan) Raj Barman Prashmita, Shona Bondhu (Noor Jahan) Raj Barman Prashmita 128Kbps', 2868622, 8, 8, 'MP3', 0, 'A', '', '2017-07-25 15:17:40'),
(26, 'Lets Dance Kolkata (Dekh Kemon Lage) Jubin Nautiyal Palak Muchhal 128Kbps(RaxJatt.com).mp3', 94, 'Jubin Nautiyal Palak Muchhal', '', 'Bengali Movie (2017) MP3 Songs, Dekh Kemon Lage (2017) Mp3 Song, Lets Dance Kolkata (Dekh Kemon Lage) by Jubin Nautiyal Palak Muchhal, Lets Dance Kolkata (Dekh Kemon Lage) Jubin Nautiyal Palak Muchhal 128Kbps', 3899310, 3, 3, 'MP3', 0, 'A', '', '2017-07-25 15:28:34'),
(27, 'Lets Dance Kolkata (Dekh Kemon Lage) Jubin Nautiyal Palak Muchhal 320Kbps(RaxJatt.com).mp3', 94, 'Jubin Nautiyal Palak Muchhal', '', 'Bengali Movie (2017) MP3 Songs, Dekh Kemon Lage (2017) Mp3 Song, Lets Dance Kolkata (Dekh Kemon Lage) by Jubin Nautiyal Palak Muchhal, Lets Dance Kolkata (Dekh Kemon Lage) Jubin Nautiyal Palak Muchhal 320Kbps', 9747542, 10, 10, 'MP3', 0, 'A', '', '2017-07-25 15:28:57'),
(28, 'Lets Dance Kolkata (Dekh Kemon Lage) Jubin Nautiyal Palak Muchhal 64Kbps(RaxJatt.com).mp3', 94, 'Jubin Nautiyal Palak Muchhal', '', 'Bengali Movie (2017) MP3 Songs, Dekh Kemon Lage (2017) Mp3 Song, Lets Dance Kolkata (Dekh Kemon Lage) by Jubin Nautiyal Palak Muchhal, Lets Dance Kolkata (Dekh Kemon Lage) Jubin Nautiyal Palak Muchhal 64Kbps', 2090085, 3, 3, 'MP3', 0, 'A', '', '2017-07-25 15:29:37'),
(29, 'Menoka (Dekh Kemon Lage) Jeet Gannguli(RaxJatt.com).mp3', 95, 'Jeet Gannguli', '', 'Bengali Movie (2017) MP3 Songs, Dekh Kemon Lage (2017) Mp3 Song, Menoka (Dekh Kemon Lage) Jeet Gannguli, Menoka (Dekh Kemon Lage) Jeet Gannguli', 4450639, 6, 6, 'MP3', 0, 'F', '', '2017-07-25 17:32:49'),
(30, 'Baje Bina (Dekh Kemon Lage) Jimut Roy, Mekhla Dasgupta(RaxJatt.com).mp3', 96, 'Jimut Roy, Mekhla Dasgupta', '', 'Bengali Movie (2017) MP3 Songs, Dekh Kemon Lage (2017) Mp3 Song, Baje Bina (Dekh Kemon Lage) Jimut Roy, Mekhla Dasgupta, Baje Bina (Dekh Kemon Lage) Jimut Roy, Mekhla Dasgupta', 5789762, 6, 6, 'MP3', 0, 'F', '', '2017-07-25 17:34:26'),
(31, 'Babar Biye (Dekh Kemon Lage) Arnob Shayan Chowdhury, Chorus(RaxJatt.com).mp3', 97, 'Arnob Shayan Chowdhury, Chorus', '', 'Bengali Movie (2017) MP3 Songs, Dekh Kemon Lage (2017) Mp3 Song, Babar Biye (Dekh Kemon Lage) Arnob Shayan Chowdhury, Chorus, Babar Biye (Dekh Kemon Lage) Arnob Shayan Chowdhury, Chorus', 5111438, 6, 6, 'MP3', 0, 'F', '', '2017-07-25 17:35:49'),
(32, 'Poush Toder Dak Diyeche(RaxJatt.com).mp3', 98, '', '', 'Bengali MP3 Songs, Bengali Movie (2017) MP3 Songs, Raktokarobi (2017) Mp3 Song, Poush Toder Dak Diyeche', 3001050, 10, 10, 'MP3', 0, 'A', '', '2017-07-25 17:43:29'),
(33, 'Dheu Pagol Hawa Tumul(RaxJatt.com).mp3', 98, '', '', 'Bengali MP3 Songs, Bengali Movie (2017) MP3 Songs, Raktokarobi (2017) Mp3 Song, Dheu Pagol Hawa Tumul', 2798716, 5, 5, 'MP3', 0, 'A', '', '2017-07-25 17:43:43'),
(34, 'Phagun Legeche Bone Bone(RaxJatt.com).mp3', 98, '', '', 'Bengali MP3 Songs, Bengali Movie (2017) MP3 Songs, Raktokarobi (2017) Mp3 Song, Phagun Legeche Bone Bone', 3123515, 5, 5, 'MP3', 0, 'A', '', '2017-07-25 17:43:58'),
(35, 'Abhijaan(RaxJatt.com).mp3', 99, 'Shaan', '', 'Bengali MP3 Songs, Bengali Movie (2017) MP3 Songs, Jawker Dhan (2017) Mp3 Song, Abhijaan', 2366066, 6, 6, 'MP3', 0, 'A', '', '2017-07-25 17:45:23'),
(36, 'Chhaya Juddho(RaxJatt.com).mp3', 99, 'Rupam Islam, Sanchari Chowdhury', '', 'Bengali MP3 Songs, Bengali Movie (2017) MP3 Songs, Jawker Dhan (2017) Mp3 Song, Chhaya Juddho', 4976926, 7, 7, 'MP3', 0, 'A', '', '2017-07-25 17:45:44'),
(37, 'Kistimaat(RaxJatt.com).mp3', 99, 'Silajit Majumder', '', 'Bengali MP3 Songs, Bengali Movie (2017) MP3 Songs, Jawker Dhan (2017) Mp3 Song, Kistimaat', 3400038, 5, 5, 'MP3', 0, 'A', '', '2017-07-25 17:46:07'),
(38, 'Bhanga Khaelna(RaxJatt.com).mp3', 100, 'Rupsha Guha', '', 'Bengali MP3 Songs, Bengali Movie (2017) MP3 Songs, Messi (2017) Mp3 Song, Bhanga Khaelna', 3834485, 6, 6, 'MP3', 0, 'A', '', '2017-07-25 17:47:12'),
(39, 'O DJ (Nabab)(RaxJatt.com).mp3', 101, 'Akassh, Kona', '', 'Bengali MP3 Songs, Bengali Movie (2017) MP3 Songs, Nabab (2017) Mp3 Songs, O DJ (Nabab)', 4665814, 7, 7, 'MP3', 0, 'A', '', '2017-07-25 17:48:41'),
(40, 'Jabo Niye (Nabab) Ankit Tiwari, Madhuraa Bhattacharya(RaxJatt.com).mp3', 101, 'Ankit Tiwari, Madhuraa Bhattacharya', '', 'Bengali MP3 Songs, Bengali Movie (2017) MP3 Songs, Nabab (2017) Mp3 Songs, Jabo Niye (Nabab) Ankit Tiwari, Madhuraa Bhattacharya', 4863472, 7, 7, 'MP3', 0, 'A', '', '2017-07-25 17:49:35'),
(41, 'Sholoana (Nabab) Shadaab Hashmi, Akriti Kakkar(RaxJatt.com).mp3', 101, 'Shadaab Hashmi, Akriti Kakkar', '', 'Bengali MP3 Songs, Bengali Movie (2017) MP3 Songs, Nabab (2017) Mp3 Songs, Sholoana (Nabab) Shadaab Hashmi, Akriti Kakkar', 5401539, 4, 4, 'MP3', 0, 'A', '', '2017-07-25 17:50:15'),
(42, 'Nabab 2017 Offical Poster(RaxJatt.com).jpg', 101, '', '', 'Bengali MP3 Songs, Bengali Movie (2017) MP3 Songs, Nabab (2017) Mp3 Songs, Nabab 2017 Offical Poster', 24322, 65, 65, 'JPG', 0, 'A', '', '2017-07-25 17:51:26'),
(43, 'Bolo Dugga Maiki (2017) First Look (Poster)(RaxJatt.com).jpg', 103, '', '', 'Bengali Movie (2017) MP3 Songs, Bolo Dugga Maiki (2017) Mp3 Song, Bolo Dugga Maiki (2017) First Look (Poster), Bolo Dugga Maiki (2017) First Look (Poster)', 78270, 64, 64, 'JPG', 0, 'A', '', '2017-07-25 18:01:23'),
(44, 'Bolo Dugga Maiki (First Look) Ankush(RaxJatt.com).jpg', 103, '', '', 'Bengali Movie (2017) MP3 Songs, Bolo Dugga Maiki (2017) Mp3 Song, Bolo Dugga Maiki (2017) First Look (Poster), Bolo Dugga Maiki (First Look) Ankush', 78270, 99, 99, 'JPG', 0, 'A', '', '2017-07-25 18:03:03'),
(45, 'Bolo Dugga Maiki (Official Trailer) Full HD Video(RaxJatt.com).mp4', 107, '', '', '', 9857, 90, 90, 'MP4', 0, 'A', '', '2017-07-25 18:10:37'),
(49, 'Bolo Dugga Maiki (First Look) Ankush Nusrat Jahan(RaxJatt.com).jpg', 103, '', '', 'Bengali Movie (2017) MP3 Songs, Bolo Dugga Maiki (2017) Mp3 Song, Bolo Dugga Maiki (2017) First Look (Poster), Bolo Dugga Maiki (First Look) Ankush Nusrat Jahan', 172931, 88, 88, 'JPG', 0, 'A', '', '2017-07-25 19:02:27'),
(46, 'Bolo Dugga Maiki (Official Trailer) HD Video(RaxJatt.com).mp4', 107, '', '', '', 9857, 41, 41, 'MP4', 0, 'A', '', '2017-07-25 18:10:44'),
(47, 'Bolo Dugga Maiki (Official Trailer) 3Gp Video(RaxJatt.com).mp4', 107, '', '', '', 9857, 145, 145, 'MP4', 0, 'A', '', '2017-07-25 18:10:53'),
(50, 'Gall Goriye -  Raftaar Feat. Maninder Buttar(RaxJatt.com).mp3', 109, 'Raftaar Maninder Buttar', '', '', 3499364, 37, 37, 'MP3', 0, 'A', '', '2017-07-25 19:17:31'),
(48, 'Bolo Dugga Maiki (Official Trailer) Video(RaxJatt.com).mp4', 107, '', '', '', 9857, 140, 140, 'MP4', 0, 'A', '', '2017-07-25 18:11:02'),
(51, 'Gall Goriye - Raftaar Feat. Manindar Buttar Full HD(RaxJatt.com).mp4', 113, '', '', 'Punjabi Video Song, All Punjabi Hits Videos, Gall Goriye - Raftaar Feat. Manindar Buttar HD Video Song, Gall Goriye - Raftaar Feat. Manindar Buttar Full HD', 68021273, 11, 11, 'MP4', 0, 'A', '', '2017-07-25 19:21:09'),
(52, 'Gall Goriye - Raftaar Feat. Manindar Buttar HD(RaxJatt.com).mp4', 113, '', '', 'Punjabi Video Song, All Punjabi Hits Videos, Gall Goriye - Raftaar Feat. Manindar Buttar HD Video Song, Gall Goriye - Raftaar Feat. Manindar Buttar HD', 40802665, 12, 12, 'MP4', 0, 'A', '', '2017-07-25 19:21:49'),
(53, 'Gall Goriye - Raftaar Feat. Manindar Buttar(RaxJatt.com).mp4', 113, '', '', 'Punjabi Video Song, All Punjabi Hits Videos, Gall Goriye - Raftaar Feat. Manindar Buttar HD Video Song, Gall Goriye - Raftaar Feat. Manindar Buttar', 24719302, 7, 7, 'MP4', 0, 'A', '', '2017-07-25 19:22:22'),
(54, 'I Am India (Qaidi Band) Arijit Singh Yashita Sharma(RaxJatt.com).mp3', 126, 'Arijit Singh Yashita Sharma', '', 'P - Q - R, Q, Qaidi Band (2017) Mp3 Songs, I Am India (Qaidi Band) Arijit Singh Yashita Sharma', 3678257, 23, 23, 'MP3', 0, 'A', '', '2017-07-25 20:02:28'),
(55, 'I Am India - Escape (Qaidi Band)(RaxJatt.com).mp3', 126, 'Yashita Sharma Amit Trivedi', '', 'P - Q - R, Q, Qaidi Band (2017) Mp3 Songs, I Am India - Escape (Qaidi Band)', 3277538, 8, 8, 'MP3', 0, 'A', '', '2017-07-26 04:56:03'),
(56, 'Phir Wohi (Qaidi Band)(RaxJatt.com).mp3', 126, 'Yashita Sharma', '', 'P - Q - R, Q, Qaidi Band (2017) Mp3 Songs, Phir Wohi (Qaidi Band)', 3703608, 5, 5, 'MP3', 0, 'A', '', '2017-07-26 04:56:38'),
(57, 'Poshampa (Qaidi Band)(RaxJatt.com).mp3', 126, 'Arijit Singh Yashita Sharma', '', 'P - Q - R, Q, Qaidi Band (2017) Mp3 Songs, Poshampa (Qaidi Band)', 4391323, 9, 9, 'MP3', 0, 'A', '', '2017-07-26 04:57:04'),
(58, 'Jag Mag (Qaidi Band)(RaxJatt.com).mp3', 126, 'Arijit Singh Peter Muxka Manuel Yashita Sharma', '', 'P - Q - R, Q, Qaidi Band (2017) Mp3 Songs, Jag Mag (Qaidi Band)', 3177554, 7, 7, 'MP3', 0, 'A', '', '2017-07-26 04:57:30'),
(59, 'Udanchoo (Qaidi Band)(RaxJatt.com).mp3', 126, 'Arijit Singh Yashita Sharma', '', 'P - Q - R, Q, Qaidi Band (2017) Mp3 Songs, Udanchoo (Qaidi Band)', 3419296, 7, 7, 'MP3', 0, 'A', '', '2017-07-26 04:57:58'),
(60, 'Junooni (Qaidi Band)(RaxJatt.com).mp3', 126, 'Arijit Singh Yashita Sharma', '', 'P - Q - R, Q, Qaidi Band (2017) Mp3 Songs, Junooni (Qaidi Band)', 4843349, 14, 14, 'MP3', 0, 'A', '', '2017-07-26 04:58:23'),
(61, 'Phir Nayi (Qaidi Band)(RaxJatt.com).mp3', 126, 'Yashita Sharma', '', 'P - Q - R, Q, Qaidi Band (2017) Mp3 Songs, Phir Nayi (Qaidi Band)', 4315347, 16, 16, 'MP3', 0, 'A', '', '2017-07-26 04:58:51'),
(62, 'Hulchul (Qaidi Band)(RaxJatt.com).mp3', 126, 'Arijit Singh Yashita Sharma', '', 'P - Q - R, Q, Qaidi Band (2017) Mp3 Songs, Hulchul (Qaidi Band)', 3906350, 16, 16, 'MP3', 0, 'A', '', '2017-07-26 04:59:20'),
(63, 'Official Poster(RaxJatt.com).jpg', 126, '', '', 'P - Q - R, Q, Qaidi Band (2017) Mp3 Songs, Official Poster', 77985, 79, 79, 'JPG', 0, 'A', '', '2017-07-26 04:59:59'),
(64, 'Beech Beech Mein - Electro Funk Mix(RaxJatt.com).mp3', 128, 'Arijit Singh\r\nLady Bee\r\nPritam\r\nShalmali Kholgade\r\nShefali Alvares', '', 'J - K - L, J, Jab Harry Met Sejal (2017) Mp3 Songs, Beech Beech Mein - Electro Funk Mix', 3425143, 4, 4, 'MP3', 0, 'A', '', '2017-07-26 18:09:47'),
(65, 'Butterfly (Jab Harry Met Sejal)(RaxJatt.com).mp3', 128, 'Aman Trikha\r\nDev Negi\r\nNooran Sisters\r\nSunidhi Chauhan', '', 'J - K - L, J, Jab Harry Met Sejal (2017) Mp3 Songs, Butterfly (Jab Harry Met Sejal)', 4613236, 10, 10, 'MP3', 0, 'A', '', '2017-07-26 18:10:39'),
(66, 'Safar (Jab Harry Met Sejal)(RaxJatt.com).mp3', 128, 'Arijit Singh', '', 'J - K - L, J, Jab Harry Met Sejal (2017) Mp3 Songs, Safar (Jab Harry Met Sejal)', 6023702, 79, 79, 'MP3', 0, 'A', '', '2017-07-26 18:11:15'),
(67, 'Radha - Remix (Jab Harry Met Sejal)(RaxJatt.com).mp3', 128, 'DJ Shilpi Sharma', '', 'J - K - L, J, Jab Harry Met Sejal (2017) Mp3 Songs, Radha - Remix (Jab Harry Met Sejal)', 4004569, 18, 18, 'MP3', 0, 'A', '', '2017-07-26 18:12:05'),
(68, 'Beech Beech Mein (Jab Harry Met Sejal)(RaxJatt.com).mp3', 128, 'Arijit Singh Shalmali Kholgade Shefali Alvares', '', 'J - K - L, J, Jab Harry Met Sejal (2017) Mp3 Songs, Beech Beech Mein (Jab Harry Met Sejal)', 4594628, 81, 81, 'MP3', 0, 'A', '', '2017-07-26 18:12:56'),
(69, 'Radha (Jab Harry Met Sejal)(RaxJatt.com).mp3', 128, 'Sunidhi Chauhan Shahid Mallya', '', 'J - K - L, J, Jab Harry Met Sejal (2017) Mp3 Songs, Radha (Jab Harry Met Sejal)', 5716516, 20, 20, 'MP3', 0, 'A', '', '2017-07-26 18:13:44'),
(70, 'Habibi Radha Jab Harry Met Sejal Arabic(RaxJatt.com).mp3', 128, 'Shaimaa Elshayeb', '', 'J - K - L, J, Jab Harry Met Sejal (2017) Mp3 Songs, Habibi Radha Jab Harry Met Sejal Arabic', 2142514, 42, 42, 'MP3', 0, 'A', '', '2017-07-26 18:14:18'),
(71, 'Hawayein (Jab Harry Met Sejal)(RaxJatt.com).mp3', 128, 'Arijit Singh', '', 'J - K - L, J, Jab Harry Met Sejal (2017) Mp3 Songs, Hawayein (Jab Harry Met Sejal)', 3005413, 113, 113, 'MP3', 0, 'A', '', '2017-07-26 18:14:56'),
(72, 'Hawayein (Jab Harry Met Sejal) 1080p Full HD Video(RaxJatt.com).mp4', 133, '', '', 'J - K - L, Jab Harry Met Sejal (2017) HD Video Song, Hawayein (Jab Harry Met Sejal) HD Video Song, Hawayein (Jab Harry Met Sejal) 1080p Full HD Video', 54778690, 118, 118, 'MP4', 0, 'A', '', '2017-07-26 18:24:59'),
(73, 'Hawayein (Jab Harry Met Sejal) 360p Video(RaxJatt.com).mp4', 133, '', '', 'J - K - L, Jab Harry Met Sejal (2017) HD Video Song, Hawayein (Jab Harry Met Sejal) HD Video Song, Hawayein (Jab Harry Met Sejal) 360p Video', 19366603, 97, 97, 'MP4', 0, 'A', '', '2017-07-26 18:25:27'),
(74, 'Hawayein (Jab Harry Met Sejal) 720p HD Video(RaxJatt.com).mp4', 133, '', '', 'J - K - L, Jab Harry Met Sejal (2017) HD Video Song, Hawayein (Jab Harry Met Sejal) HD Video Song, Hawayein (Jab Harry Met Sejal) 720p HD Video', 32526213, 109, 109, 'MP4', 0, 'A', '', '2017-07-26 18:26:09'),
(75, 'Agar Tum Saath Ho Maahi Ve (T-Series Mixtape)(RaxJatt.com).mp3', 137, 'Jubin Nautiyal Prakriti Kakar', '', 'Indipop MP3 Songs, Indipop Albums, Tseries Mixtape 2017 - MP3 Songs, Agar Tum Saath Ho Maahi Ve (T-Series Mixtape)', 299, 17, 17, 'MP3', 0, 'A', '', '2017-07-26 18:33:31'),
(76, 'Hawayein (Jab Harry Met Sejal) Female Cover Version(RaxJatt.com).mp3', 138, 'Suprabha KV', '', 'Indipop Albums, Bollywood Special Female Cover Mp3 Songs, Hawayein (Jab Harry Met Sejal) Female Cover Version Mp3 Song, Hawayein (Jab Harry Met Sejal) Female Cover Version', 3005413, 238, 238, 'MP3', 0, 'A', '', '2017-07-26 18:37:34'),
(77, 'Hawayein (Jab Harry Met Sejal) Female Cover Version(RaxJatt.com).mp3', 138, 'Sonu Kakkar', '', 'Indipop Albums, Bollywood Special Female Cover Mp3 Songs, Hawayein (Jab Harry Met Sejal) Female Cover Version Mp3 Song, Hawayein (Jab Harry Met Sejal) Female Cover Version', 3005413, 342, 342, 'MP3', 0, 'A', '', '2017-07-26 18:37:52'),
(78, 'Hawayein (Jab Harry Met Sejal) Female Cover Version(RaxJatt.com).mp3', 138, ' Neha Kakkar', '', 'Indipop Albums, Bollywood Special Female Cover Mp3 Songs, Hawayein (Jab Harry Met Sejal) Female Cover Version Mp3 Song, Hawayein (Jab Harry Met Sejal) Female Cover Version', 3005413, 1408, 1408, 'MP3', 0, 'A', '', '2017-07-26 18:38:02'),
(79, 'Hawayein (Jab Harry Met Sejal) Female Cover Version(RaxJatt.com).mp3', 138, 'Ritu Agarwal', '', 'Indipop Albums, Bollywood Special Female Cover Mp3 Songs, Hawayein (Jab Harry Met Sejal) Female Cover Version Mp3 Song, Hawayein (Jab Harry Met Sejal) Female Cover Version', 3005413, 626, 626, 'MP3', 0, 'A', '', '2017-07-26 18:38:24'),
(80, 'Hawayein (Jab Harry Met Sejal) Female Cover Version(RaxJatt.com).mp3', 138, 'Diya Ghosh', '', 'Indipop Albums, Bollywood Special Female Cover Mp3 Songs, Hawayein (Jab Harry Met Sejal) Female Cover Version Mp3 Song, Hawayein (Jab Harry Met Sejal) Female Cover Version', 3005413, 1390, 1390, 'MP3', 0, 'A', '', '2017-07-26 18:38:37'),
(81, 'Barfani - Female (Babumoshai Bandookbaaz)(RaxJatt.com).mp3', 140, 'Arunima Bhattacharya', '', 'A - B - C, B, Babumoshai Bandookbaaz (2017) Mp3 Songs, Barfani - Female (Babumoshai Bandookbaaz)', 4501411, 6, 6, 'MP3', 0, 'A', '', '2017-07-26 18:42:04'),
(82, 'Barfani (Babumoshai Bandookbaaz)(RaxJatt.com).mp3', 140, 'Armaan Malik', '', 'A - B - C, B, Babumoshai Bandookbaaz (2017) Mp3 Songs, Barfani (Babumoshai Bandookbaaz)', 3583249, 12, 12, 'MP3', 0, 'A', '', '2017-07-26 18:42:47'),
(83, 'Piya More (Baadshaho) Female Cover Version(RaxJatt.com).mp3', 141, 'Diya Ghosh', '', 'Indipop Albums, Bollywood Special Female Cover Mp3 Songs, Piya More (Baadshaho) Female Cover Version Mp3 Song, Piya More (Baadshaho) Female Cover Version', 2289198, 26, 26, 'MP3', 0, 'A', '', '2017-07-26 18:48:11'),
(84, 'Piya More (Baadshaho) Female Cover Version(RaxJatt.com).mp3', 141, 'Ritu Agarwal', '', 'Indipop Albums, Bollywood Special Female Cover Mp3 Songs, Piya More (Baadshaho) Female Cover Version Mp3 Song, Piya More (Baadshaho) Female Cover Version', 2289198, 18, 18, 'MP3', 0, 'A', '', '2017-07-26 18:48:23'),
(85, 'Piya More (Baadshaho) Female Cover Version(RaxJatt.com).mp3', 141, 'Sonu Kakkar', '', 'Indipop Albums, Bollywood Special Female Cover Mp3 Songs, Piya More (Baadshaho) Female Cover Version Mp3 Song, Piya More (Baadshaho) Female Cover Version', 2289198, 30, 30, 'MP3', 0, 'A', '', '2017-07-26 18:48:38'),
(86, 'Piya More (Baadshaho) Female Cover Version(RaxJatt.com).mp3', 141, 'Neha Kakkar', '', 'Indipop Albums, Bollywood Special Female Cover Mp3 Songs, Piya More (Baadshaho) Female Cover Version Mp3 Song, Piya More (Baadshaho) Female Cover Version', 2289198, 69, 69, 'MP3', 0, 'A', '', '2017-07-26 18:48:52'),
(87, 'Piya More (Baadshaho) Female Cover Version(RaxJatt.com).mp3', 141, 'Suprabha KV', '', 'Indipop Albums, Bollywood Special Female Cover Mp3 Songs, Piya More (Baadshaho) Female Cover Version Mp3 Song, Piya More (Baadshaho) Female Cover Version', 2289198, 53, 53, 'MP3', 0, 'A', '', '2017-07-26 18:49:05'),
(88, 'Dada Giri 128Kbps(RaxJatt.com).mp3', 142, '', '', 'Punjabi Single, Punjabi New Hits, Dada Giri By Bohemia Sab Bhanot, Dada Giri 128Kbps', 4837882, 8, 8, 'MP3', 0, 'F', '', '2017-07-27 06:23:51'),
(89, 'Dada Giri 320Kbps(RaxJatt.com).mp3', 142, '', '', 'Punjabi Single, Punjabi New Hits, Dada Giri By Bohemia Sab Bhanot, Dada Giri 320Kbps', 11031597, 3, 3, 'MP3', 0, 'F', '', '2017-07-27 06:24:23'),
(90, 'Dada Giri (Bohemia Sab Bhanot) 1080p Full HD Video(RaxJatt.com).mp4', 143, '', '', '', 251, 7, 7, 'MP4', 0, 'F', '', '2017-07-27 06:26:44'),
(93, 'Duniya Ab Jo Kahe (Atif Aslam) Meesha Shafi 1080p Full HD(RaxJatt.com).mp4', 146, '', '', 'Indian Pop Video Song, Indian Pop New Video Songs, Duniya Ab Jo Kahe (Atif Aslam) Meesha Shafi Video Song, Duniya Ab Jo Kahe (Atif Aslam) Meesha Shafi 1080p Full HD', 6203, 6, 6, 'MP4', 0, 'A', '', '2017-07-27 06:33:45'),
(91, 'Dada Giri (Bohemia Sab Bhanot) 720p HD Video(RaxJatt.com).mp4', 143, '', '', 'Punjabi Video Song, All Punjabi Hits Videos, Dada Giri By Bohemia Sab Bhanot HD Video Song, Dada Giri (Bohemia Sab Bhanot) 720p HD Video', 251, 11, 11, 'MP4', 0, 'A', '', '2017-07-27 06:27:18'),
(92, 'Dada Giri (Bohemia Sab Bhanot) 480p HD Video(RaxJatt.com).mp4', 143, '', '', 'Punjabi Video Song, All Punjabi Hits Videos, Dada Giri By Bohemia Sab Bhanot HD Video Song, Dada Giri (Bohemia Sab Bhanot) 480p HD Video', 251, 11, 11, 'MP4', 0, 'A', '', '2017-07-27 06:27:36'),
(94, 'Duniya Ab Jo Kahe (Atif Aslam) Meesha Shafi 720p HD(RaxJatt.com).mp4', 146, '', '', 'Indian Pop Video Song, Indian Pop New Video Songs, Duniya Ab Jo Kahe (Atif Aslam) Meesha Shafi Video Song, Duniya Ab Jo Kahe (Atif Aslam) Meesha Shafi 720p HD', 6203, 5, 5, 'MP4', 0, 'A', '', '2017-07-27 06:34:18'),
(95, 'Duniya Ab Jo Kahe (Atif Aslam) Meesha Shafi 480p(RaxJatt.com).mp4', 146, '', '', 'Indian Pop Video Song, Indian Pop New Video Songs, Duniya Ab Jo Kahe (Atif Aslam) Meesha Shafi Video Song, Duniya Ab Jo Kahe (Atif Aslam) Meesha Shafi 480p', 6203, 5, 5, 'MP4', 0, 'A', '', '2017-07-27 06:34:38'),
(96, 'Duniya Ab Jo Kahe (Atif Aslam) Meesha Shafi(RaxJatt.com).mp4', 146, '', '', 'Indian Pop Video Song, Indian Pop New Video Songs, Duniya Ab Jo Kahe (Atif Aslam) Meesha Shafi Video Song, Duniya Ab Jo Kahe (Atif Aslam) Meesha Shafi', 6203, 6, 6, 'MP4', 0, 'A', '', '2017-07-27 06:34:55'),
(97, 'Duniya Ab Jo Kahe (Atif Aslam) - 64 Kbps(RaxJatt.com).mp3', 147, '', '', 'Indipop MP3 Songs, Single Indian POP, Duniya Ab Jo Kahe (Atif Aslam) - Meesha Shafi , Duniya Ab Jo Kahe (Atif Aslam) - 64 Kbps', 2126, 9, 9, 'MP3', 0, 'A', '', '2017-07-27 06:40:25'),
(98, 'Duniya Ab Jo Kahe (Atif Aslam) - 320 Kbps(RaxJatt.com).mp3', 147, '', '', 'Indipop MP3 Songs, Single Indian POP, Duniya Ab Jo Kahe (Atif Aslam) - Meesha Shafi , Duniya Ab Jo Kahe (Atif Aslam) - 320 Kbps', 2126, 19, 19, 'MP3', 0, 'A', '', '2017-07-27 06:40:35'),
(99, 'Duniya Ab Jo Kahe (Atif Aslam) - 128 Kbps(RaxJatt.com).mp3', 147, '', '', 'Indipop MP3 Songs, Single Indian POP, Duniya Ab Jo Kahe (Atif Aslam) - Meesha Shafi , Duniya Ab Jo Kahe (Atif Aslam) - 128 Kbps', 2126, 5, 5, 'MP3', 0, 'A', '', '2017-07-27 06:40:44'),
(100, 'The Kapil Sharma Show Episode 122 - 16th July 2017 Fun With Team Munna Michael(RaxJatt.com).mp3', 148, '', '', 'S, Sony Tv Serial Full Episode Video Songs , The Kapil Sharma Show - All Episodes, The Kapil Sharma Show Episode 122 - 16th July 2017 Fun With Team Munna Michael', 0, 65, 65, 'MP3', 0, 'A', '', '2017-07-27 09:51:10'),
(101, 'The Drama Company 22nd July 2017 Episode 2 Full HD Video(RaxJatt.com).mp4', 150, '', '', 'Sony Tv Serial Full Episode Video Songs , The Drama Company (Sony Tv) All Episodes, The Drama Company 22nd July 2017 Episode 2, The Drama Company 22nd July 2017 Episode 2 Full HD Video', 411, 0, 0, 'MP4', 0, 'A', '', '2017-07-27 09:58:50'),
(102, 'The Drama Company 22nd July 2017 Episode 2 Video(RaxJatt.com).mp4', 150, '', '', 'Sony Tv Serial Full Episode Video Songs , The Drama Company (Sony Tv) All Episodes, The Drama Company 22nd July 2017 Episode 2, The Drama Company 22nd July 2017 Episode 2 Video', 411, 0, 0, 'MP4', 0, 'A', '', '2017-07-27 09:59:11'),
(103, 'Ambarsariya Suit Suit (T-Series Mixtape)(RaxJatt.com).mp3', 137, 'Kanika Kapoor, Guru Randhawa', '', 'Indipop MP3 Songs, Indipop Albums, Tseries Mixtape 2017 - MP3 Songs, Ambarsariya Suit Suit (T-Series Mixtape)', 3919259, 19, 19, 'MP3', 0, 'F', '', '2017-07-27 19:08:20'),
(104, 'Ambarsariya Suit Suit (T-Series Mixtape) 1080p Full HD(RaxJatt.com).mp4', 153, '', '', 'Indian Pop Video Song, Indian Pop New Video Songs, Ambarsariya Suit Suit (T-Series Mixtape) Kanika Kapoor, Guru Randhawa Video Song, Ambarsariya Suit Suit (T-Series Mixtape) 1080p Full HD', 9857, 49, 49, 'MP4', 0, 'A', '', '2017-07-27 19:10:33'),
(105, 'Ambarsariya Suit Suit (T-Series Mixtape) 720p HD(RaxJatt.com).mp4', 153, '', '', 'Indian Pop Video Song, Indian Pop New Video Songs, Ambarsariya Suit Suit (T-Series Mixtape) Kanika Kapoor, Guru Randhawa Video Song, Ambarsariya Suit Suit (T-Series Mixtape) 720p HD', 9857, 20, 20, 'MP4', 0, 'A', '', '2017-07-27 19:11:18'),
(106, 'Ambarsariya Suit Suit (T-Series Mixtape) 480p(RaxJatt.com).mp4', 153, '', '', 'Indian Pop Video Song, Indian Pop New Video Songs, Ambarsariya Suit Suit (T-Series Mixtape) Kanika Kapoor, Guru Randhawa Video Song, Ambarsariya Suit Suit (T-Series Mixtape) 480p', 9857, 5, 5, 'MP4', 0, 'A', '', '2017-07-27 19:11:32'),
(107, 'Ambarsariya Suit Suit (T-Series Mixtape) HD Video(RaxJatt.com).mp4', 153, '', '', 'Indian Pop Video Song, Indian Pop New Video Songs, Ambarsariya Suit Suit (T-Series Mixtape) Kanika Kapoor, Guru Randhawa Video Song, Ambarsariya Suit Suit (T-Series Mixtape) HD Video', 9857, 37, 37, 'MP4', 0, 'A', '', '2017-07-27 19:11:49'),
(108, 'Ambarsariya Suit Suit (T-Series Mixtape) HD Video(RaxJatt.com).mp4', 153, '', '', 'Indian Pop Video Song, Indian Pop New Video Songs, Ambarsariya Suit Suit (T-Series Mixtape) Kanika Kapoor, Guru Randhawa Video Song, Ambarsariya Suit Suit (T-Series Mixtape) HD Video', 9857, 6, 6, 'MP4', 0, 'A', '', '2017-07-27 19:11:50'),
(109, 'Disco Disco (A Gentleman) Benny 320Kbps(RaxJatt.com).mp3', 157, 'Benny Dayal Shirley Setia', '', 'A, A Gentleman (2017) Mp3 Songs, Disco Disco (A Gentleman) Benny Dayal Shirley Setia, Disco Disco (A Gentleman) Benny 320Kbps', 6769143, 5, 5, 'MP3', 0, 'A', '', '2017-07-28 17:48:47'),
(110, 'Disco Disco (A Gentleman) Benny 128Kbps(RaxJatt.com).mp3', 157, 'Benny Dayal Shirley Setia', '', 'A, A Gentleman (2017) Mp3 Songs, Disco Disco (A Gentleman) Benny Dayal Shirley Setia, Disco Disco (A Gentleman) Benny 128Kbps', 2770229, 5, 5, 'MP3', 0, 'A', '', '2017-07-28 17:49:21'),
(111, 'Disco Disco (A Gentleman)(RaxJatt.com).mp3', 157, '', '', 'A, A Gentleman (2017) Mp3 Songs, Disco Disco (A Gentleman) Benny Dayal Shirley Setia, Disco Disco (A Gentleman)', 2770229, 7, 7, 'MP3', 0, 'A', '', '2017-07-28 17:49:32'),
(112, 'Baat Ban Jaye (A Gentleman) 320Kbps(RaxJatt.com).mp3', 156, '', '', 'A, A Gentleman (2017) Mp3 Songs, Baat Ban Jaye (A Gentleman) Priya Saraiya Siddharth Basrur, Baat Ban Jaye (A Gentleman) 320Kbps', 7799258, 2, 2, 'MP3', 0, 'A', '', '2017-07-28 17:50:08'),
(113, 'Baat Ban Jaye (A Gentleman) 128Kbps(RaxJatt.com).mp3', 156, '', '', 'A, A Gentleman (2017) Mp3 Songs, Baat Ban Jaye (A Gentleman) Priya Saraiya Siddharth Basrur, Baat Ban Jaye (A Gentleman) 128Kbps', 3179392, 8, 8, 'MP3', 0, 'A', '', '2017-07-28 17:50:39'),
(114, 'Pone 2(RaxJatt.com).mp3', 158, 'Gajender Phogat', '', 'Full MP3 Songs, Indipop MP3 Songs, Indi-Pop NEW Hits, Pone 2', 4417981, 5, 5, 'MP3', 0, 'A', '', '2017-07-28 17:53:42'),
(115, 'Humma Humma Redux(RaxJatt.com).mp3', 158, 'Neeraj Shridhar', '', 'Full MP3 Songs, Indipop MP3 Songs, Indi-Pop NEW Hits, Humma Humma Redux', 3755878, 10, 10, 'MP3', 0, 'A', '', '2017-07-28 17:54:09'),
(116, 'Pyar Kiya Nahin Jaata(RaxJatt.com).mp3', 158, 'Pragya Dasgupta', '', 'Full MP3 Songs, Indipop MP3 Songs, Indi-Pop NEW Hits, Pyar Kiya Nahin Jaata', 3909297, 10, 10, 'MP3', 0, 'A', '', '2017-07-28 17:54:33'),
(117, 'Mera Jahan(RaxJatt.com).mp3', 158, 'Gajendra Verma', '', 'Full MP3 Songs, Indipop MP3 Songs, Indi-Pop NEW Hits, Mera Jahan', 4639994, 19, 19, 'MP3', 0, 'A', '', '2017-07-28 17:55:09'),
(118, 'Yeh Zindagi(RaxJatt.com).mp3', 158, 'Amit Sumal', '', 'Full MP3 Songs, Indipop MP3 Songs, Indi-Pop NEW Hits, Yeh Zindagi', 3318071, 13, 13, 'MP3', 0, 'A', '', '2017-07-28 17:55:33'),
(119, 'Teri Wahi Main Hun(RaxJatt.com).mp3', 158, 'Priyanka Negi', '', 'Full MP3 Songs, Indipop MP3 Songs, Indi-Pop NEW Hits, Teri Wahi Main Hun', 4472782, 18, 18, 'MP3', 0, 'A', '', '2017-07-28 17:56:15'),
(120, 'Fariyad(RaxJatt.com).mp3', 158, 'Bilal Khan Roshni Saha', '', 'Full MP3 Songs, Indipop MP3 Songs, Indi-Pop NEW Hits, Fariyad', 3763916, 7, 7, 'MP3', 0, 'A', '', '2017-07-28 17:56:42'),
(121, 'Tinka Tinka(RaxJatt.com).mp3', 158, 'Susmit Sen\r\nVineet Sharma', '', 'Full MP3 Songs, Indipop MP3 Songs, Indi-Pop NEW Hits, Tinka Tinka', 6779262, 7, 7, 'MP3', 0, 'A', '', '2017-07-28 17:57:08'),
(122, 'Tinka Tinka (Ringtone) Susmit Sen Vineet Sharma(RaxJatt.com).mp3', 160, '', '', 'Ringtones, Mp3 Tones, Indian POP Ringtone, Tinka Tinka (Ringtone) Susmit Sen Vineet Sharma', 0, 5, 5, 'MP3', 0, 'A', '', '2017-07-28 18:00:19'),
(123, 'Fariyad (Ringtone) Susmit Bilal Khan Roshni Saha(RaxJatt.com).mp3', 160, '', '', 'Ringtones, Mp3 Tones, Indian POP Ringtone, Fariyad (Ringtone) Susmit Bilal Khan Roshni Saha', 0, 68, 68, 'MP3', 0, 'A', '', '2017-07-28 18:00:53'),
(124, 'Teri Wahi Main Hun (Ringtone) Priyanka Negi(RaxJatt.com).mp3', 160, '', '', 'Ringtones, Mp3 Tones, Indian POP Ringtone, Teri Wahi Main Hun (Ringtone) Priyanka Negi', 0, 5, 5, 'MP3', 0, 'A', '', '2017-07-28 18:01:26'),
(125, 'Yeh Zindagi (Ringtone) Amit Sumal(RaxJatt.com).mp3', 160, '', '', 'Ringtones, Mp3 Tones, Indian POP Ringtone, Yeh Zindagi (Ringtone) Amit Sumal', 0, 5, 5, 'MP3', 0, 'A', '', '2017-07-28 18:01:47'),
(126, 'Ambarsariya Suit Suit (T-Series Mixtape) Ringtone(RaxJatt.com).mp3', 160, 'Guru Randhawa Kanika Kapoor', '', 'Ringtones, Mp3 Tones, Indian POP Ringtone, Ambarsariya Suit Suit (T-Series Mixtape) Ringtone', 0, 31, 31, 'MP3', 0, 'A', '', '2017-07-28 18:03:08'),
(127, 'Dada Giri Ringtone(RaxJatt.com).mp3', 161, 'Bohemia Sab Bhanot', '', 'Ringtones, Mp3 Tones, Punjabi Pop Ringtone, Dada Giri Ringtone', 0, 4, 4, 'MP3', 0, 'A', '', '2017-07-28 18:06:40'),
(128, 'Koka Ringtone(RaxJatt.com).mp3', 161, 'Tee Thapar Ft.Juggy D & DJ Dips', '', 'Ringtones, Mp3 Tones, Punjabi Pop Ringtone, Koka Ringtone', 0, 12, 12, 'MP3', 0, 'A', '', '2017-07-28 18:07:15'),
(129, '66 Da Flat Ringtone(RaxJatt.com).mp3', 161, 'Sukhy Maan', '', 'Ringtones, Mp3 Tones, Punjabi Pop Ringtone, 66 Da Flat Ringtone', 0, 28, 28, 'MP3', 0, 'A', '', '2017-07-28 18:07:43'),
(130, 'Baat Ban Jaye(Ringtone)(RaxJatt.com).mp3', 163, '', '', 'Mp3 Tones, New Bollywood Ringtone, A Gentleman (2017) Ringtone, Baat Ban Jaye(Ringtone)', 796141, 4, 4, 'MP3', 0, 'A', '', '2017-07-28 18:09:18'),
(131, 'Baat Ban Jaye - Dhal Gaya Hai Din(Ringtone)(RaxJatt.com).mp3', 163, '', '', 'Mp3 Tones, New Bollywood Ringtone, A Gentleman (2017) Ringtone, Baat Ban Jaye - Dhal Gaya Hai Din(Ringtone)', 807625, 5, 5, 'MP3', 0, 'A', '', '2017-07-28 18:09:44'),
(132, 'Baat Ban Jaye - Hum Dono Aur Ye Saari Raat(Ringtone)(RaxJatt.com).mp3', 163, '', '', 'Mp3 Tones, New Bollywood Ringtone, A Gentleman (2017) Ringtone, Baat Ban Jaye - Hum Dono Aur Ye Saari Raat(Ringtone)', 807625, 9, 9, 'MP3', 0, 'A', '', '2017-07-28 18:11:29'),
(133, 'Rap Battle By Whistle Millind Gaba 320Kbps(RaxJatt.com).mp3', 164, '', '', 'Punjabi Single, Punjabi New Hits, Rap Battle By Whistle Millind Gaba, Rap Battle By Whistle Millind Gaba 320Kbps', 9435640, 56, 56, 'MP3', 0, 'A', '', '2017-07-28 18:15:14'),
(134, 'Rap Battle By Whistle Millind Gaba 128Kbps(RaxJatt.com).mp3', 164, '', '', 'Punjabi Single, Punjabi New Hits, Rap Battle By Whistle Millind Gaba, Rap Battle By Whistle Millind Gaba 128Kbps', 3694815, 75, 75, 'MP3', 0, 'A', '', '2017-07-28 18:15:30'),
(135, 'Rap Battle By Whistle Millind Gaba Ringtone(RaxJatt.com).mp3', 164, '', '', 'Punjabi Single, Punjabi New Hits, Rap Battle By Whistle Millind Gaba, Rap Battle By Whistle Millind Gaba Ringtone', 256, 28, 28, 'MP3', 0, 'A', '', '2017-07-28 18:15:44'),
(136, 'Think Once  320Kbps(RaxJatt.com).mp3', 165, '', '', 'Punjabi Single, Punjabi New Hits, Think Once By Prabh Gill Roach killa, Think Once  320Kbps', 522054, 16, 16, 'MP3', 0, 'A', '', '2017-07-28 18:16:38'),
(137, 'Think Once  128Kbps(RaxJatt.com).mp3', 165, '', '', 'Punjabi Single, Punjabi New Hits, Think Once By Prabh Gill Roach killa, Think Once  128Kbps', 522054, 10, 10, 'MP3', 0, 'A', '', '2017-07-28 18:16:44'),
(138, 'Think Once  Ringtone(RaxJatt.com).mp3', 165, '', '', 'Punjabi Single, Punjabi New Hits, Think Once By Prabh Gill Roach killa, Think Once  Ringtone', 522054, 32, 32, 'MP3', 0, 'A', '', '2017-07-28 18:16:52'),
(139, 'Koka By Tee Thapar Ft.Juggy D DJ Dips(RaxJatt.com).mp3', 166, '', '', 'Punjabi Single, Punjabi New Hits, Koka By Tee Thapar Ft.Juggy D, DJ Dips, Koka By Tee Thapar Ft.Juggy D DJ Dips', 1868175, 9, 9, 'MP3', 0, 'A', '', '2017-07-28 18:17:47'),
(140, 'Koka By Tee Thapar Ft.Juggy D DJ Dips Ringtone(RaxJatt.com).mp3', 166, '', '', 'Punjabi Single, Punjabi New Hits, Koka By Tee Thapar Ft.Juggy D, DJ Dips, Koka By Tee Thapar Ft.Juggy D DJ Dips Ringtone', 1868175, 3, 3, 'MP3', 0, 'A', '', '2017-07-28 18:17:59'),
(141, '66 Da Flat By Sukhy Maan 320Kbps(RaxJatt.com).mp3', 167, '', '', 'Punjabi Single, Punjabi New Hits, 66 Da Flat By Sukhy Maan, 66 Da Flat By Sukhy Maan 320Kbps', 0, 16, 16, 'MP3', 0, 'A', '', '2017-07-28 18:18:36'),
(142, '66 Da Flat By Sukhy Maan 128Kbps(RaxJatt.com).mp3', 167, '', '', 'Punjabi Single, Punjabi New Hits, 66 Da Flat By Sukhy Maan, 66 Da Flat By Sukhy Maan 128Kbps', 0, 5, 5, 'MP3', 0, 'A', '', '2017-07-28 18:18:43'),
(143, '66 Da Flat(RaxJatt.com).mp3', 167, '', '', 'Punjabi Single, Punjabi New Hits, 66 Da Flat By Sukhy Maan, 66 Da Flat', 0, 34, 34, 'MP3', 0, 'A', '', '2017-07-28 18:18:51'),
(144, 'Zero Figure Tera (Prince Narula) - 320 Kbps(RaxJatt.com).mp3', 168, '', '', 'Punjabi Single, Punjabi New Hits, Zero Figure Tera - Prince Narula, Zero Figure Tera (Prince Narula) - 320 Kbps', 84367, 5, 5, 'MP3', 0, 'A', '', '2017-07-28 18:20:48'),
(145, 'Zero Figure Tera (Prince Narula) - 128 Kbps(RaxJatt.com).mp3', 168, '', '', 'Punjabi Single, Punjabi New Hits, Zero Figure Tera - Prince Narula, Zero Figure Tera (Prince Narula) - 128 Kbps', 84367, 7, 7, 'MP3', 0, 'A', '', '2017-07-28 18:20:59'),
(146, 'Zero Figure Tera (Prince Narula) - 64 Kbps(RaxJatt.com).mp3', 168, '', '', 'Punjabi Single, Punjabi New Hits, Zero Figure Tera - Prince Narula, Zero Figure Tera (Prince Narula) - 64 Kbps', 84367, 30, 30, 'MP3', 0, 'A', '', '2017-07-28 18:21:09'),
(147, 'Jhooth - Gitaz Bindrakhia(RaxJatt.com).mp3', 169, '', '', 'Punjabi Single, Punjabi New Hits, Jhooth - Gitaz Bindrakhia, Jhooth - Gitaz Bindrakhia', 0, 6, 6, 'MP3', 0, 'A', '', '2017-07-28 18:23:10'),
(148, 'Soniye - Bhinda Aujla 320Kbps(RaxJatt.com).mp3', 170, '', '', 'Punjabi Single, Punjabi New Hits, Soniye - Bhinda Aujla, Soniye - Bhinda Aujla 320Kbps', 0, 3, 3, 'MP3', 0, 'A', '', '2017-07-28 18:25:28'),
(149, 'Soniye - Bhinda Aujla 128Kbps(RaxJatt.com).mp3', 170, '', '', 'Punjabi Single, Punjabi New Hits, Soniye - Bhinda Aujla, Soniye - Bhinda Aujla 128Kbps', 0, 13, 13, 'MP3', 0, 'A', '', '2017-07-28 18:25:33'),
(150, 'Soniye - Bhinda Aujla Ringtone(RaxJatt.com).mp3', 170, '', '', 'Punjabi Single, Punjabi New Hits, Soniye - Bhinda Aujla, Soniye - Bhinda Aujla Ringtone', 0, 42, 42, 'MP3', 0, 'A', '', '2017-07-28 18:25:48'),
(151, 'Ladki Badi Anjaani Hai (A Mix)(RaxJatt.com).mp3', 172, 'DJ Akhil Talreja', '', 'DJ Remix MP3 Songs, Single DJ Remix Mp3, Bollywood Singel DJ Remix Mp3 Songs, Ladki Badi Anjaani Hai (A Mix)', 2374520, 49, 49, 'MP3', 0, 'A', '', '2017-07-29 15:32:35'),
(152, 'Vanjhali - Nooran Sisters 1080p Full HD(RaxJatt.com).mp4', 173, '', '', 'Punjabi Video Song, All Punjabi Hits Videos, Vanjhali - Nooran Sisters HD Videos, Vanjhali - Nooran Sisters 1080p Full HD', 104256153, 5, 5, 'MP4', 0, 'A', '', '2017-07-30 08:39:42'),
(153, 'Vanjhali - Nooran Sisters 720p HD(RaxJatt.com).mp4', 173, '', '', 'Punjabi Video Song, All Punjabi Hits Videos, Vanjhali - Nooran Sisters HD Videos, Vanjhali - Nooran Sisters 720p HD', 61403997, 13, 13, 'MP4', 0, 'A', '', '2017-07-30 08:40:07'),
(154, 'Vanjhali - Nooran Sisters Video Song(RaxJatt.com).mp4', 173, '', '', 'Punjabi Video Song, All Punjabi Hits Videos, Vanjhali - Nooran Sisters HD Videos, Vanjhali - Nooran Sisters Video Song', 36249028, 7, 7, 'MP4', 0, 'A', '', '2017-07-30 08:40:30'),
(155, 'Vanjhali(RaxJatt.com).mp3', 109, 'Nooran Sisters', '', '', 4823024, 15, 15, 'MP3', 0, 'A', '', '2017-07-30 08:41:33'),
(156, 'Vanjhali - Nooran Sisters Ringtone(RaxJatt.com).mp3', 175, '', '', 'Mp3 Tones, Single Ringtone, Vanjhali - Nooran Sisters Ringtone, Vanjhali - Nooran Sisters Ringtone', 366, 15, 15, 'MP3', 0, 'A', '', '2017-07-30 08:51:52'),
(157, 'Vanjhali - Main Vich Tain Di Nooran Sisters(RaxJatt.com).mp3', 175, '', '', 'Mp3 Tones, Single Ringtone, Vanjhali - Nooran Sisters Ringtone, Vanjhali - Main Vich Tain Di Nooran Sisters', 366, 28, 28, 'MP3', 0, 'A', '', '2017-07-30 08:52:27'),
(158, 'Vanjhali - Gall Vich Middiya Te Sanjha Payian Piddiya Nooran Sisters(RaxJatt.com).mp3', 175, '', '', 'Mp3 Tones, Single Ringtone, Vanjhali - Nooran Sisters Ringtone, Vanjhali - Gall Vich Middiya Te Sanjha Payian Piddiya Nooran Sisters', 366, 8, 8, 'MP3', 0, 'A', '', '2017-07-30 08:52:43'),
(159, 'Vanjhali - Jadhon Di Main Wakh Hoyi Nooran Sisters(RaxJatt.com).mp3', 175, '', '', 'Mp3 Tones, Single Ringtone, Vanjhali - Nooran Sisters Ringtone, Vanjhali - Jadhon Di Main Wakh Hoyi Nooran Sisters', 366, 24, 24, 'MP3', 0, 'A', '', '2017-07-30 08:52:56'),
(160, 'Vanjhali - Haye Maut Ni Ve Auni Aundi Nooran Sisters(RaxJatt.com).mp3', 175, '', '', 'Mp3 Tones, Single Ringtone, Vanjhali - Nooran Sisters Ringtone, Vanjhali - Haye Maut Ni Ve Auni Aundi Nooran Sisters', 366, 26, 26, 'MP3', 0, 'A', '', '2017-07-30 08:53:07'),
(161, 'Tere Message Ringtone Karan Sra Ft Sara Gurpal(RaxJatt.com).mp3', 176, '', '', 'Mp3 Tones, Single Ringtone, Tere Message Ringtone Karan Sra Ft Sara Gurpal, Tere Message Ringtone Karan Sra Ft Sara Gurpal', 366, 26, 26, 'MP3', 0, 'A', '', '2017-07-30 08:58:01'),
(162, 'Tere Message Ringtone(RaxJatt.com).mp3', 176, '', '', 'Mp3 Tones, Single Ringtone, Tere Message Ringtone Karan Sra Ft Sara Gurpal, Tere Message Ringtone', 366, 9, 9, 'MP3', 0, 'A', '', '2017-07-30 08:58:22'),
(163, 'Tere Message(RaxJatt.com).mp3', 177, 'Karan Sra, Sara Gurpal', '', 'Punjabi Single, Punjabi New Hits, Tere Message Karan Sra Ft Sara Gurpal, Tere Message', 366, 82, 82, 'MP3', 0, 'A', '', '2017-07-30 08:59:27'),
(164, 'Tere Message Karan Sra Ft Sara Gurpal Full HD Video(RaxJatt.com).mp4', 178, '', '', 'Punjabi Video Song, All Punjabi Hits Videos, Tere Message Karan Sra Ft Sara Gurpal HD Video, Tere Message Karan Sra Ft Sara Gurpal Full HD Video', 366, 35, 35, 'MP4', 0, 'A', '', '2017-07-30 09:00:33'),
(165, 'Chandralekha (A Gentleman) 320Kbps(RaxJatt.com).mp3', 179, '', '', 'A, A Gentleman (2017) Mp3 Songs, Chandralekha (A Gentleman), Chandralekha (A Gentleman) 320Kbps', 2126, 18, 18, 'MP3', 0, 'A', '', '2017-07-31 09:33:19'),
(166, 'Chandralekha (A Gentleman) 128Kbps(RaxJatt.com).mp3', 179, '', '', 'A, A Gentleman (2017) Mp3 Songs, Chandralekha (A Gentleman), Chandralekha (A Gentleman) 128Kbps', 2126, 6, 6, 'MP3', 0, 'A', '', '2017-07-31 09:33:31'),
(167, 'Chandralekha - A Gentleman(RaxJatt.com).mp3', 179, '', '', 'A, A Gentleman (2017) Mp3 Songs, Chandralekha (A Gentleman), Chandralekha - A Gentleman', 2126, 18, 18, 'MP3', 0, 'A', '', '2017-07-31 09:33:59'),
(168, 'Raftaar (The Rally)(RaxJatt.com).mp3', 180, 'Nakash Aziz', '', 'Bollywood MP3 Songs, Bollywood Single Mp3 Song, Raftaar (The Rally) Nakash Aziz, Raftaar (The Rally)', 5500398, 13, 13, 'MP3', 0, 'A', '', '2017-08-01 11:25:12'),
(169, 'Raftaar (The Rally) 320Kbps(RaxJatt.com).mp3', 180, '', '', 'Bollywood MP3 Songs, Bollywood Single Mp3 Song, Raftaar (The Rally) Nakash Aziz, Raftaar (The Rally) 320Kbps', 13754015, 7, 7, 'MP3', 0, 'A', '', '2017-08-01 11:25:38'),
(170, 'PHURRR (Jab Harry Met Sejal)(RaxJatt.com).mp3', 128, 'Mohit Chauhan, Tushar Joshi', '', '', 546328, 30, 30, 'MP3', 0, 'A', '', '2017-08-01 18:16:15'),
(171, 'Pappa Tamne Nahi Samjaay (Title Song) Rahul Munjaria 320Kbps(RaxJatt.com).mp3', 182, '', '', 'P - Q - R, P, Pappa Tamne Nahi Samjaay (2017) MP3 Song, Pappa Tamne Nahi Samjaay (Title Song) Rahul Munjaria 320Kbps', 287, 9, 9, 'MP3', 0, 'A', '', '2017-08-02 09:51:43'),
(172, 'Pappa Tamne Nahi Samjaay (Title Song)(RaxJatt.com).mp3', 182, 'Rahul Munjaria', '', 'P - Q - R, P, Pappa Tamne Nahi Samjaay (2017) MP3 Song, Pappa Tamne Nahi Samjaay (Title Song)', 287, 4, 4, 'MP3', 0, 'A', '', '2017-08-02 09:52:04'),
(173, 'Butterfly Dhol Mix(RaxJatt.com).mp3', 128, 'Panjabi Hit Squad', '', 'J - K - L, J, Jab Harry Met Sejal (2017) Mp3 Songs, Butterfly Dhol Mix', 3115486, 24, 24, 'MP3', 0, 'A', '', '2017-08-02 12:41:03'),
(174, 'Kabaad(RaxJatt.com).mp3', 109, 'Anmol Preet', '', 'Punjabi MP3 Songs, Punjabi Single, Punjabi Single Track, Kabaad', 308, 8, 8, 'MP3', 0, 'A', '', '2017-08-02 12:46:37'),
(175, 'Gall Goriye(Desi Mix)(RaxJatt.com).mp3', 172, 'DJ Upendra RaX', '', 'DJ Remix MP3 Songs, Single DJ Remix Mp3, Bollywood Singel DJ Remix Mp3 Songs, Gall Goriye(Desi Mix)', 0, 6, 6, 'MP3', 0, 'A', '', '2017-08-03 03:25:19'),
(176, 'Sun Zara Tujhe Bhula Diya (T-Series Mixtape)(RaxJatt.com).mp3', 137, 'Shaan, Shruti Pathak', '', 'Indipop MP3 Songs, Indipop Albums, Tseries Mixtape 2017 - MP3 Songs, Sun Zara Tujhe Bhula Diya (T-Series Mixtape)', 154, 13, 13, 'MP3', 0, 'A', '', '2017-08-03 12:34:50'),
(177, 'Sun Zara Tujhe Bhula Diya Shaan, Shruti Pathak 320Kbps(RaxJatt.com).mp3', 137, '', '', 'Indipop MP3 Songs, Indipop Albums, Tseries Mixtape 2017 - MP3 Songs, Sun Zara Tujhe Bhula Diya Shaan, Shruti Pathak 320Kbps', 154, 2, 2, 'MP3', 0, 'A', '', '2017-08-03 12:36:24'),
(178, 'Bye Bye Builder (Clash of Clans) HD Video(RaxJatt.com).mp4', 183, '', '', 'Indian Pop Video Song, Indian Pop New Video Songs, Bye Bye Builder (Clash of Clans) New Videos, Bye Bye Builder (Clash of Clans) HD Video', 102, 24, 24, 'MP4', 0, 'A', '', '2017-08-04 08:01:50'),
(179, 'Bye Bye Builder (Clash of Clans) 720p HD Video(RaxJatt.com).mp4', 183, '', '', 'Indian Pop Video Song, Indian Pop New Video Songs, Bye Bye Builder (Clash of Clans) New Videos, Bye Bye Builder (Clash of Clans) 720p HD Video', 102, 27, 27, 'MP4', 0, 'A', '', '2017-08-04 08:02:06'),
(180, 'Bye Bye Builder (Clash of Clans)(RaxJatt.com).mp4', 183, '', '', 'Indian Pop Video Song, Indian Pop New Video Songs, Bye Bye Builder (Clash of Clans) New Videos, Bye Bye Builder (Clash of Clans)', 102, 28, 28, 'MP4', 0, 'A', '', '2017-08-04 08:02:38'),
(181, 'Mera Mann Yahin Hoon Main (T-Series Mixtape)(RaxJatt.com).mp3', 137, 'Ayushmann Khurrana', '', 'Indipop MP3 Songs, Indipop Albums, Tseries Mixtape 2017 - MP3 Songs, Mera Mann Yahin Hoon Main (T-Series Mixtape)', 378, 13, 13, 'MP3', 0, 'A', '', '2017-08-08 14:01:13'),
(182, 'Mera Mann Yahin Hoon Main (T-Series Mixtape) Ayushmann Khurrana 320Kbps(RaxJatt.com).mp3', 137, '', '', 'Indipop MP3 Songs, Indipop Albums, Tseries Mixtape 2017 - MP3 Songs, Mera Mann Yahin Hoon Main (T-Series Mixtape) Ayushmann Khurrana 320Kbps', 378, 5, 5, 'MP3', 0, 'A', '', '2017-08-08 14:01:43'),
(183, 'Sunakhi by Kaur B 320Kbps(RaxJatt.com).mp3', 184, '', '', 'Punjabi Single, Punjabi New Hits, Sunakhi by Kaur B, Sunakhi by Kaur B 320Kbps', 372, 418, 418, 'MP3', 0, 'A', '', '2017-08-08 16:54:20'),
(184, 'Sunakhi by Kaur B 128Kbps(RaxJatt.com).mp3', 184, '', '', 'Punjabi Single, Punjabi New Hits, Sunakhi by Kaur B, Sunakhi by Kaur B 128Kbps', 372, 334, 334, 'MP3', 0, 'A', '', '2017-08-08 16:54:33'),
(185, 'Sunakhi(RaxJatt.com).mp3', 184, 'Kaur B', '', 'Punjabi Single, Punjabi New Hits, Sunakhi by Kaur B, Sunakhi', 372, 447, 447, 'MP3', 0, 'A', '', '2017-08-08 16:54:54'),
(186, 'Ghungta (Babumoshai Bandookbaaz) Ringtone Neha Kakkar(RaxJatt.com).mp3', 185, '', '', 'Mp3 Tones, Single Ringtone, Ghungta (Babumoshai Bandookbaaz) Ringtone Neha Kakkar, Ghungta (Babumoshai Bandookbaaz) Ringtone Neha Kakkar', 154, 16, 16, 'MP3', 0, 'A', '', '2017-08-08 18:05:17'),
(187, 'Hye Re Hye Mera Ghungta (Babumoshai Bandookbaaz) Ringtone Neha Kakkar(RaxJatt.com).mp3', 185, '', '', 'Mp3 Tones, Single Ringtone, Ghungta (Babumoshai Bandookbaaz) Ringtone Neha Kakkar, Hye Re Hye Mera Ghungta (Babumoshai Bandookbaaz) Ringtone Neha Kakkar', 154, 12, 12, 'MP3', 0, 'A', '', '2017-08-08 18:07:40'),
(188, 'Back In Game(RaxJatt.com).mp3', 186, 'Aarsh Benipal', '', 'Punjabi Single, Punjabi New Hits, Back In Game by Aarsh Benipal Deep Jandu, Back In Game', 4085189, 8, 8, 'MP3', 0, 'A', '', '2017-08-09 04:56:56'),
(189, 'Back In Game Aarsh Benipal 320Kbps(RaxJatt.com).mp3', 186, '', '', 'Punjabi Single, Punjabi New Hits, Back In Game by Aarsh Benipal Deep Jandu, Back In Game Aarsh Benipal 320Kbps', 4085189, 4, 4, 'MP3', 0, 'A', '', '2017-08-09 04:57:23'),
(190, 'G Wagon(RaxJatt.com).mp3', 187, 'Goldy Goraya Bohemia', '', 'Punjabi Single, Punjabi New Hits, G Wagon by Goldy Goraya Ft Bohemia, G Wagon', 3277691, 10, 10, 'MP3', 0, 'A', '', '2017-08-09 05:02:43'),
(191, 'G Wagon Goldy Goraya  Bohemia 320Kbps(RaxJatt.com).mp3', 187, '', '', 'Punjabi Single, Punjabi New Hits, G Wagon by Goldy Goraya Ft Bohemia, G Wagon Goldy Goraya  Bohemia 320Kbps', 8367232, 32, 32, 'MP3', 0, 'A', '', '2017-08-09 05:03:29'),
(192, 'Mithe Alo (Cockpit) Atif Aslam 320Kbps(RaxJatt.com).mp3', 188, '', '', 'Bengali MP3 Songs, Bengali Movie (2017) MP3 Songs, Cockpit (2017), Mithe Alo (Cockpit) Atif Aslam 320Kbps', 162, 28, 28, 'MP3', 0, 'A', '', '2017-08-09 09:42:28'),
(193, 'Mithe Alo (Cockpit)(RaxJatt.com).mp3', 188, 'Atif Aslam', '', 'Bengali MP3 Songs, Bengali Movie (2017) MP3 Songs, Cockpit (2017), Mithe Alo (Cockpit)', 162, 61, 61, 'MP3', 0, 'A', '', '2017-08-09 09:42:41'),
(194, 'Shama Hai Jali (Sanam Puri) 320Kbps(RaxJatt.com).mp3', 189, '', '', 'Indipop MP3 Songs, Single Indian POP, Shama Hai Jali by Sanam Puri, Shama Hai Jali (Sanam Puri) 320Kbps', 4442, 36, 36, 'MP3', 0, 'A', '', '2017-08-10 17:50:56'),
(195, 'Shama Hai Jali (Sanam Puri) 128Kbps(RaxJatt.com).mp3', 189, '', '', 'Indipop MP3 Songs, Single Indian POP, Shama Hai Jali by Sanam Puri, Shama Hai Jali (Sanam Puri) 128Kbps', 4442, 14, 14, 'MP3', 0, 'A', '', '2017-08-10 17:51:13'),
(196, 'Shama Hai Jali (Sanam Puri) Ringtone(RaxJatt.com).mp3', 189, '', '', 'Indipop MP3 Songs, Single Indian POP, Shama Hai Jali by Sanam Puri, Shama Hai Jali (Sanam Puri) Ringtone', 4442, 32, 32, 'MP3', 0, 'A', '', '2017-08-10 17:51:34'),
(197, 'Shama Hai Jali(RaxJatt.com).mp3', 189, 'Sanam Puri', '', 'Indipop MP3 Songs, Single Indian POP, Shama Hai Jali by Sanam Puri, Shama Hai Jali', 4442, 39, 39, 'MP3', 0, 'A', '', '2017-08-10 17:51:52'),
(198, '(RaxJatt.com).mp3', 190, '', '', 'Bollywood MP3 Songs, Bollywood Single Mp3 Song, Kudiya Shehar Di (Poster Boys) Daler Mehndi Neha Kakkar, ', 8085820, 0, 0, 'MP3', 0, 'A', '', '2017-08-11 07:49:20'),
(199, 'Kudiya Shehar Di (Poster Boys) 320Kbps(RaxJatt.com).mp3', 190, '', '', 'Bollywood MP3 Songs, Bollywood Single Mp3 Song, Kudiya Shehar Di (Poster Boys) Daler Mehndi Neha Kakkar, Kudiya Shehar Di (Poster Boys) 320Kbps', 8085820, 4, 4, 'MP3', 0, 'A', '', '2017-08-11 07:49:38');
INSERT INTO `files` (`id`, `file_name`, `category_id`, `description`, `singer`, `tags`, `size`, `today`, `download`, `extension`, `ord`, `status`, `url`, `created_at`) VALUES
(200, 'Kudiya Shehar Di (Poster Boys(RaxJatt.com).mp3', 190, 'Daler Mehndi Neha Kakkar', '', 'Bollywood MP3 Songs, Bollywood Single Mp3 Song, Kudiya Shehar Di (Poster Boys) Daler Mehndi Neha Kakkar, Kudiya Shehar Di (Poster Boys', 8085820, 4, 4, 'MP3', 0, 'A', '', '2017-08-11 07:49:58'),
(201, 'Kudiya Shehar Di(RaxJatt.com).mp3', 190, 'Daler Mehndi Neha Kakkar', '', 'Bollywood MP3 Songs, Bollywood Single Mp3 Song, Kudiya Shehar Di (Poster Boys) Daler Mehndi Neha Kakkar, Kudiya Shehar Di', 3117613, 2, 2, 'MP3', 0, 'A', '', '2017-08-11 07:51:05'),
(202, 'Kudiya Shehar Di (Poster Boys) Ringtone(RaxJatt.com).mp3', 190, '', '', 'Bollywood MP3 Songs, Bollywood Single Mp3 Song, Kudiya Shehar Di (Poster Boys) Daler Mehndi Neha Kakkar, Kudiya Shehar Di (Poster Boys) Ringtone', 282, 3, 3, 'MP3', 0, 'A', '', '2017-08-11 07:51:52'),
(203, 'Allahu Akbar (Coke Studio Season 10) 320Kbps(RaxJatt.com).mp3', 192, '', '', 'Indipop Albums, Coke Studio Season 10, Allahu Akbar (Coke Studio Season 10) Ahmed Jehanzeb Shafqat Amanat Ali, Allahu Akbar (Coke Studio Season 10) 320Kbps', 102, 419, 419, 'MP3', 0, 'A', '', '2017-08-11 13:52:40'),
(204, 'Allahu Akbar (Coke Studio Season 10) 128Kbps(RaxJatt.com).mp3', 192, '', '', 'Indipop Albums, Coke Studio Season 10, Allahu Akbar (Coke Studio Season 10) Ahmed Jehanzeb Shafqat Amanat Ali, Allahu Akbar (Coke Studio Season 10) 128Kbps', 102, 134, 134, 'MP3', 0, 'A', '', '2017-08-11 13:52:53'),
(205, 'Allahu Akbar (Coke Studio Season 10)(RaxJatt.com).mp3', 192, 'Ahmed Jehanzeb Shafqat Amanat Ali', '', 'Indipop Albums, Coke Studio Season 10, Allahu Akbar (Coke Studio Season 10) Ahmed Jehanzeb Shafqat Amanat Ali, Allahu Akbar (Coke Studio Season 10)', 102, 209, 209, 'MP3', 0, 'A', '', '2017-08-11 13:53:17'),
(206, 'Allahu Akbar (Coke Studio Season 10) Ringtone(RaxJatt.com).mp3', 192, '', '', 'Indipop Albums, Coke Studio Season 10, Allahu Akbar (Coke Studio Season 10) Ahmed Jehanzeb Shafqat Amanat Ali, Allahu Akbar (Coke Studio Season 10) Ringtone', 102, 633, 633, 'MP3', 0, 'A', '', '2017-08-11 13:53:59'),
(207, 'Muntazir (Coke Studio Season 10)(RaxJatt.com).mp3', 193, 'Danyal Zafar, Momina Mustehsan', '', 'Indipop Albums, Coke Studio Season 10, Muntazir (Coke Studio Season 10) Danyal Zafar, Momina Mustehsan, Muntazir (Coke Studio Season 10)', 5757861, 568, 568, 'MP3', 0, 'A', '', '2017-08-11 16:51:07'),
(208, 'Muntazir (Coke Studio Season 10) 320Kbps(RaxJatt.com).mp3', 193, '', '', 'Indipop Albums, Coke Studio Season 10, Muntazir (Coke Studio Season 10) Danyal Zafar, Momina Mustehsan, Muntazir (Coke Studio Season 10) 320Kbps', 8765630, 5036, 5036, 'MP3', 0, 'A', '', '2017-08-11 16:51:37'),
(209, 'Ranjish Hi Sahi (Coke Studio Season 10) Ali Sethi 320Kbps(RaxJatt.com).mp3', 194, '', '', 'Indipop Albums, Coke Studio Season 10, Ranjish Hi Sahi (Coke Studio Season 10) Ali Sethi, Ranjish Hi Sahi (Coke Studio Season 10) Ali Sethi 320Kbps', 14836550, 102, 102, 'MP3', 0, 'A', '', '2017-08-11 17:36:33'),
(210, 'Ranjish Hi Sahi (Coke Studio Season 10)(RaxJatt.com).mp3', 194, 'Ali Sethi', '', 'Indipop Albums, Coke Studio Season 10, Ranjish Hi Sahi (Coke Studio Season 10) Ali Sethi, Ranjish Hi Sahi (Coke Studio Season 10)', 5933822, 420, 420, 'MP3', 0, 'A', '', '2017-08-11 17:37:15'),
(211, 'Tere Bin Nahi Lagda 320Kbps(RaxJatt.com).mp3', 195, '', '', 'Bollywood MP3 Songs, Bollywood Single Mp3 Song, Tere Bin Nahi Lagda By Armaan Malik, Tere Bin Nahi Lagda 320Kbps', 154, 2, 2, 'MP3', 0, 'A', '', '2017-08-14 15:00:30'),
(212, 'Tere Bin Nahi Lagda 128Kbps(RaxJatt.com).mp3', 195, '', '', 'Bollywood MP3 Songs, Bollywood Single Mp3 Song, Tere Bin Nahi Lagda By Armaan Malik, Tere Bin Nahi Lagda 128Kbps', 154, 6, 6, 'MP3', 0, 'A', '', '2017-08-14 15:00:39'),
(213, 'Tere Bin Nahi Lagda Ringtone(RaxJatt.com).mp3', 195, '', '', 'Bollywood MP3 Songs, Bollywood Single Mp3 Song, Tere Bin Nahi Lagda By Armaan Malik, Tere Bin Nahi Lagda Ringtone', 154, 7, 7, 'MP3', 0, 'A', '', '2017-08-14 15:00:53'),
(214, 'Tere Bin Nahi Lagda(RaxJatt.com).mp3', 195, 'Armaan Malik', '', 'Bollywood MP3 Songs, Bollywood Single Mp3 Song, Tere Bin Nahi Lagda By Armaan Malik, Tere Bin Nahi Lagda', 154, 12, 12, 'MP3', 0, 'A', '', '2017-08-14 15:01:05'),
(215, 'Saaki+Saaki+-+DJ+Upendra+RaX+Remix(RaxJatt.com).mp3', 172, '', '', '', 10839690, 13, 13, 'MP3', 0, 'A', '', '2017-08-15 04:56:54'),
(216, 'Justin Bieber Friends 320Kbps(RaxJatt.com).mp3', 196, '', '', 'Bollywood MP3 Songs, Bollywood Single Mp3 Song, Friends by Justin Bieber, Justin Bieber Friends 320Kbps', 353, 38, 38, 'MP3', 0, 'A', '', '2017-08-17 16:25:43'),
(217, 'Friends Justin Bieber 320Kbps(RaxJatt.com).mp3', 196, '', '', 'Bollywood MP3 Songs, Bollywood Single Mp3 Song, Friends by Justin Bieber, Friends Justin Bieber 320Kbps', 353, 24, 24, 'MP3', 0, 'A', '', '2017-08-17 16:26:54'),
(218, 'Friends(RaxJatt.com).mp3', 196, 'Justin Bieber', '', 'Bollywood MP3 Songs, Bollywood Single Mp3 Song, Friends by Justin Bieber, Friends', 353, 10, 10, 'MP3', 0, 'A', '', '2017-08-17 16:27:14'),
(219, 'Thoda Aur (T-Series Acoustics) 320Kbps(RaxJatt.com).mp3', 197, '', '', 'Indipop MP3 Songs, Single Indian POP, Thoda Aur (T-Series Acoustics) Neha Kakkar, Thoda Aur (T-Series Acoustics) 320Kbps', 7587090, 2, 2, 'MP3', 0, 'A', '', '2017-10-07 10:28:22'),
(220, 'Thoda Aur (T-Series Acoustics) 128Kbps(RaxJatt.com).mp3', 197, '', '', 'Indipop MP3 Songs, Single Indian POP, Thoda Aur (T-Series Acoustics) Neha Kakkar, Thoda Aur (T-Series Acoustics) 128Kbps', 2993897, 1, 1, 'MP3', 0, 'A', '', '2017-10-07 10:29:00'),
(221, 'Thoda Aur (T-Series Acoustics) Ringtone(RaxJatt.com).mp3', 197, '', '', 'Indipop MP3 Songs, Single Indian POP, Thoda Aur (T-Series Acoustics) Neha Kakkar, Thoda Aur (T-Series Acoustics) Ringtone', 284, 8, 8, 'MP3', 0, 'A', '', '2017-10-07 10:30:05'),
(222, 'Unchi Hai Building (Revibed) Mashup Dj Lijo George DJ Chetas Full HD Video(RaxJatt.com).mp4', 198, '', '', 'Indian Pop Video Song, Indian Pop New Video Songs, Unchi Hai Building (Revibed) Mashup Dj Lijo George DJ Chetas, Unchi Hai Building (Revibed) Mashup Dj Lijo George DJ Chetas Full HD Video', 298, 18, 18, 'MP4', 0, 'A', '', '2017-10-08 09:28:09'),
(223, 'Unchi Hai Building (Revibed) Mashup Dj Lijo George DJ Chetas HD Video(RaxJatt.com).mp4', 198, '', '', 'Indian Pop Video Song, Indian Pop New Video Songs, Unchi Hai Building (Revibed) Mashup Dj Lijo George DJ Chetas, Unchi Hai Building (Revibed) Mashup Dj Lijo George DJ Chetas HD Video', 298, 9, 9, 'MP4', 0, 'A', '', '2017-10-08 09:28:19'),
(224, 'Unchi Hai Building (Revibed) Mashup Dj Lijo George DJ Chetas 320Kbps(RaxJatt.com).mp4', 198, '', '', 'Indian Pop Video Song, Indian Pop New Video Songs, Unchi Hai Building (Revibed) Mashup Dj Lijo George DJ Chetas, Unchi Hai Building (Revibed) Mashup Dj Lijo George DJ Chetas 320Kbps', 298, 54, 54, 'MP4', 0, 'A', '', '2017-10-08 09:28:34'),
(225, 'Mangu Harpal Ye Vardaan(Rekha Rao)(RaxJatt.com).mp3', 201, '', '', 'Bhojpuri Movies Mp3 Song, Bhojpuri New Movies Mp3 Song, Arjun (2017), Mangu Harpal Ye Vardaan(Rekha Rao)', 5013177, 16, 16, 'MP3', 0, 'A', '', '2017-10-10 07:12:58'),
(226, 'Gora Gora Official Remix | Panjabi MC | DJ Shadow Dubai | Feat. Ashok Gill  Warren G)(RaxJatt.com).mp3', 172, '', '', '', 3114269, 28, 28, 'MP3', 0, 'F', '', '2017-10-10 07:38:18'),
(227, 'Aasman Sitaro Se chamakne Laga (Shaadi Mein Zaroor Aana) 320Kbps(RaxJatt.com).mp3', 205, '', '', 'S, Shaadi Mein Zaroor Aana (2017), Aasman Sitaro Se chamakne Laga (Shaadi Mein Zaroor Aana) Arijit Singh, Aasman Sitaro Se chamakne Laga (Shaadi Mein Zaroor Aana) 320Kbps', 0, 462, 462, 'MP3', 0, 'A', '', '2017-10-10 09:12:23'),
(228, 'Aasman Sitaro Se chamakne Laga - 128Kbps(RaxJatt.com).mp3', 205, '', '', 'S, Shaadi Mein Zaroor Aana (2017), Aasman Sitaro Se chamakne Laga (Shaadi Mein Zaroor Aana) Arijit Singh, Aasman Sitaro Se chamakne Laga - 128Kbps', 0, 413, 413, 'MP3', 0, 'A', '', '2017-10-10 09:13:26'),
(229, 'Aasman Sitaro Se chamakne Laga (Ringtone)(RaxJatt.com).mp3', 205, '', '', 'S, Shaadi Mein Zaroor Aana (2017), Aasman Sitaro Se chamakne Laga (Shaadi Mein Zaroor Aana) Arijit Singh, Aasman Sitaro Se chamakne Laga (Ringtone)', 0, 568, 568, 'MP3', 0, 'A', '', '2017-10-10 09:14:46'),
(230, 'Main Hoon Saath Tere (Shaadi Mein Zaroor Aana) 320Kbps(RaxJatt.com).mp3', 204, '', '', 'S, Shaadi Mein Zaroor Aana (2017), Main Hoon Saath Tere (Shaadi Mein Zaroor Aana) Arijit Singh, Main Hoon Saath Tere (Shaadi Mein Zaroor Aana) 320Kbps', 0, 68, 68, 'MP3', 0, 'A', '', '2017-10-10 09:16:04'),
(231, 'Main Hoon Saath Tere (Shaadi Mein Zaroor Aana) 128Kbps(RaxJatt.com).mp3', 204, '', '', 'S, Shaadi Mein Zaroor Aana (2017), Main Hoon Saath Tere (Shaadi Mein Zaroor Aana) Arijit Singh, Main Hoon Saath Tere (Shaadi Mein Zaroor Aana) 128Kbps', 0, 74, 74, 'MP3', 0, 'A', '', '2017-10-10 09:16:24'),
(232, 'Main Hoon Saath Tere (Shaadi Mein Zaroor Aana) 64Kbps(RaxJatt.com).mp3', 204, '', '', 'S, Shaadi Mein Zaroor Aana (2017), Main Hoon Saath Tere (Shaadi Mein Zaroor Aana) Arijit Singh, Main Hoon Saath Tere (Shaadi Mein Zaroor Aana) 64Kbps', 0, 40, 40, 'MP3', 0, 'A', '', '2017-10-10 09:16:52'),
(233, 'Main Hoon Saath Tere(RaxJatt.com).mp3', 204, 'Arijit Singh', '', 'S, Shaadi Mein Zaroor Aana (2017), Main Hoon Saath Tere (Shaadi Mein Zaroor Aana) Arijit Singh, Main Hoon Saath Tere', 90, 117, 117, 'MP3', 0, 'A', '', '2017-10-10 12:04:46'),
(234, 'Main Hoon Saath Tere (Ringtone)(RaxJatt.com).mp3', 204, '', '', 'S, Shaadi Mein Zaroor Aana (2017), Main Hoon Saath Tere (Shaadi Mein Zaroor Aana) Arijit Singh, Main Hoon Saath Tere (Ringtone)', 90, 157, 157, 'MP3', 0, 'A', '', '2017-10-10 12:05:47'),
(235, 'Kkill 320Kbps(RaxJatt.com).mp3', 206, '', '', 'Punjabi Single, Punjabi New Hits, Kkill By Bunny S Ft. Enzo, Kkill 320Kbps', 391, 75, 75, 'MP3', 0, 'A', '', '2017-10-10 15:17:06'),
(236, 'Kkill 128Kbps(RaxJatt.com).mp3', 206, '', '', 'Punjabi Single, Punjabi New Hits, Kkill By Bunny S Ft. Enzo, Kkill 128Kbps', 391, 47, 47, 'MP3', 0, 'A', '', '2017-10-10 15:17:17'),
(237, 'Kkill Ringtone(RaxJatt.com).mp3', 206, '', '', 'Punjabi Single, Punjabi New Hits, Kkill By Bunny S Ft. Enzo, Kkill Ringtone', 391, 31, 31, 'MP3', 0, 'A', '', '2017-10-10 15:17:31'),
(238, 'Kkill(RaxJatt.com).mp3', 206, 'Bunny S Ft. Enzo', '', 'Punjabi Single, Punjabi New Hits, Kkill By Bunny S Ft. Enzo, Kkill', 391, 48, 48, 'MP3', 0, 'F', '', '2017-10-10 15:17:46'),
(239, 'Itni Door(RaxJatt.com).mp3', 158, 'Sanam Puri', '', 'Full MP3 Songs, Indipop MP3 Songs, Indi-Pop NEW Hits, Itni Door', 3206337, 11, 11, 'MP3', 0, 'F', '', '2017-10-10 18:56:06'),
(240, 'Hum Nahi Sudhrenge (Golmaal Again) Female Cover Version(RaxJatt.com).mp3', 207, 'Neha Kakkar', '', 'Indipop Albums, Bollywood Special Female Cover Mp3 Songs, Hum Nahi Sudhrenge (Golmaal Again) Female Cover Version Mp3 Song, Hum Nahi Sudhrenge (Golmaal Again) Female Cover Version', 4944689, 75, 75, 'MP3', 0, 'A', '', '2017-10-10 19:02:53'),
(241, 'Hum Nahi Sudhrenge (Golmaal Again) Female Cover Version(RaxJatt.com).mp3', 207, 'Sonu Kakkar', '', 'Indipop Albums, Bollywood Special Female Cover Mp3 Songs, Hum Nahi Sudhrenge (Golmaal Again) Female Cover Version Mp3 Song, Hum Nahi Sudhrenge (Golmaal Again) Female Cover Version', 4944689, 34, 34, 'MP3', 0, 'A', '', '2017-10-10 19:03:20'),
(242, 'Hum Nahi Sudhrenge (Golmaal Again) Female Cover Version(RaxJatt.com).mp3', 207, 'Suprabha KV', '', 'Indipop Albums, Bollywood Special Female Cover Mp3 Songs, Hum Nahi Sudhrenge (Golmaal Again) Female Cover Version Mp3 Song, Hum Nahi Sudhrenge (Golmaal Again) Female Cover Version', 4944689, 19, 19, 'MP3', 0, 'A', '', '2017-10-10 19:03:47'),
(243, 'Hum Nahi Sudhrenge (Golmaal Again) Female Cover Version(RaxJatt.com).mp3', 207, 'Ritu Agarwal', '', 'Indipop Albums, Bollywood Special Female Cover Mp3 Songs, Hum Nahi Sudhrenge (Golmaal Again) Female Cover Version Mp3 Song, Hum Nahi Sudhrenge (Golmaal Again) Female Cover Version', 4944689, 102, 102, 'MP3', 0, 'A', '', '2017-10-10 19:04:09'),
(244, 'Kya Tumhe Yaad He (RAAZ) Female Cover(RaxJatt.com).mp3', 208, 'Suprabha KV', '', '', 3107582, 51, 51, 'MP3', 0, 'F', '', '2017-10-11 07:04:28'),
(245, 'Intezaar(RaxJatt.com).mp3', 158, 'Abhijeet Sawant', '', 'Full MP3 Songs, Indipop MP3 Songs, Indi-Pop NEW Hits, Intezaar', 3206778, 44, 44, 'MP3', 0, 'A', '', '2017-10-11 15:40:45'),
(246, 'Paalinchara Pilloda (Adirindhi) 1080p HD Video(RaxJatt.com).mp4', 209, '', '', 'Upcoming Movie Info, Upcoming Songs, Paalinchara Pilloda (Adirindhi) HD Video, Paalinchara Pilloda (Adirindhi) 1080p HD Video', 102, 31, 31, 'MP4', 0, 'A', '', '2017-10-12 05:39:16'),
(247, 'Paalinchara Pilloda (Adirindhi) 720p HD Video(RaxJatt.com).mp4', 209, '', '', 'Upcoming Movie Info, Upcoming Songs, Paalinchara Pilloda (Adirindhi) HD Video, Paalinchara Pilloda (Adirindhi) 720p HD Video', 102, 11, 11, 'MP4', 0, 'A', '', '2017-10-12 05:39:31'),
(248, 'Paalinchara Pilloda (Adirindhi) Video(RaxJatt.com).mp4', 209, '', '', 'Upcoming Movie Info, Upcoming Songs, Paalinchara Pilloda (Adirindhi) HD Video, Paalinchara Pilloda (Adirindhi) Video', 102, 22, 22, 'MP4', 0, 'A', '', '2017-10-12 05:39:47'),
(249, 'Paalinchara Pilloda (Adirindhi) 320Kbps(RaxJatt.com).mp3', 209, 'Kailash Kher, Sathya Prakash, Deepak, Pooja AV', '', 'Upcoming Movie Info, Upcoming Songs, Paalinchara Pilloda (Adirindhi) HD Video, Paalinchara Pilloda (Adirindhi) 320Kbps', 102, 217, 217, 'MP3', 0, 'A', '', '2017-10-12 05:40:36'),
(250, 'Itna Naa Milo Sonu Kakkar 1080p Full HD Video(RaxJatt.com).mp4', 210, '', '', 'Upcoming Movie Info, Upcoming Songs, Itna Naa Milo Sonu Kakkar HD Video, Itna Naa Milo Sonu Kakkar 1080p Full HD Video', 154, 41, 41, 'MP4', 0, 'A', '', '2017-10-12 08:29:26'),
(251, 'Itna Naa Milo Sonu Kakkar 720p HD Video(RaxJatt.com).mp4', 210, '', '', 'Upcoming Movie Info, Upcoming Songs, Itna Naa Milo Sonu Kakkar HD Video, Itna Naa Milo Sonu Kakkar 720p HD Video', 154, 23, 23, 'MP4', 0, 'A', '', '2017-10-12 08:29:43'),
(252, 'Itna Naa Milo Sonu Kakkar HD Video(RaxJatt.com).mp4', 210, '', '', 'Upcoming Movie Info, Upcoming Songs, Itna Naa Milo Sonu Kakkar HD Video, Itna Naa Milo Sonu Kakkar HD Video', 154, 38, 38, 'MP4', 0, 'A', '', '2017-10-12 08:30:43'),
(253, 'Itna Naa Milo 320Kbps(RaxJatt.com).mp3', 210, 'Sonu Kakkar', '', 'Upcoming Movie Info, Upcoming Songs, Itna Naa Milo Sonu Kakkar HD Video, Itna Naa Milo 320Kbps', 154, 110, 110, 'MP3', 0, 'A', '', '2017-10-12 08:31:55'),
(254, 'Neend Churayi Meri Remix(RaxJatt.com).mp3', 172, 'DJ Shadow Dubai', '', 'DJ Remix MP3 Songs, Single DJ Remix Mp3, Bollywood Singel DJ Remix Mp3 Songs, Neend Churayi Meri Remix', 102, 2, 2, 'MP3', 0, 'F', '', '2017-10-12 10:47:27'),
(255, 'Jogi (Shaadi Mein Zaroor Aana) 320Kbps(RaxJatt.com).mp3', 211, 'Yasser Desai, Aakanksha Sharma', '', 'S, Shaadi Mein Zaroor Aana (2017), Jogi (Shaadi Mein Zaroor Aana) Yasser Desai, Aakanksha Sharma, Jogi (Shaadi Mein Zaroor Aana) 320Kbps', 6533979, 10, 10, 'MP3', 0, 'A', '', '2017-10-13 04:59:41'),
(256, 'Jogi (Shaadi Mein Zaroor Aana)(RaxJatt.com).mp3', 211, 'Yasser Desai, Aakanksha Sharma', '', 'S, Shaadi Mein Zaroor Aana (2017), Jogi (Shaadi Mein Zaroor Aana) Yasser Desai, Aakanksha Sharma, Jogi (Shaadi Mein Zaroor Aana)', 2682398, 13, 13, 'MP3', 0, 'A', '', '2017-10-13 05:00:36'),
(257, 'Jogi (Shaadi Mein Zaroor Aana) 1080p Full HD Video(RaxJatt.com).mp4', 215, '', '', 'S, Shaadi Mein Zaroor Aana (2017) HD Videos, Jogi (Shaadi Mein Zaroor Aana) HD Video, Jogi (Shaadi Mein Zaroor Aana) 1080p Full HD Video', 4952, 2, 2, 'MP4', 0, 'A', '', '2017-10-13 05:12:50'),
(258, 'Jogi (Shaadi Mein Zaroor Aana) 720p HD Video(RaxJatt.com).mp4', 215, '', '', 'S, Shaadi Mein Zaroor Aana (2017) HD Videos, Jogi (Shaadi Mein Zaroor Aana) HD Video, Jogi (Shaadi Mein Zaroor Aana) 720p HD Video', 4952, 1, 1, 'MP4', 0, 'A', '', '2017-10-13 05:13:09'),
(259, 'Jogi (Shaadi Mein Zaroor Aana) HD Video(RaxJatt.com).mp4', 215, '', '', 'S, Shaadi Mein Zaroor Aana (2017) HD Videos, Jogi (Shaadi Mein Zaroor Aana) HD Video, Jogi (Shaadi Mein Zaroor Aana) HD Video', 4952, 1, 1, 'MP4', 0, 'A', '', '2017-10-13 05:13:26'),
(260, 'Tere Ishq Mein by Arijit Singh 320Kbps(RaxJatt.com).mp3', 216, '', '', 'Bollywood MP3 Songs, Bollywood Single Mp3 Song, Tere Ishq Mein by Arijit Singh, Tere Ishq Mein by Arijit Singh 320Kbps', 918, 3, 3, 'MP3', 0, 'A', '', '2017-11-27 15:53:46'),
(261, 'Tere Ishq Mein by Arijit Singh 128Kbps(RaxJatt.com).mp3', 216, '', '', 'Bollywood MP3 Songs, Bollywood Single Mp3 Song, Tere Ishq Mein by Arijit Singh, Tere Ishq Mein by Arijit Singh 128Kbps', 918, 1, 1, 'MP3', 0, 'A', '', '2017-11-27 15:54:01'),
(262, 'Tere Ishq Mein (Full Song)(RaxJatt.com).mp3', 216, 'Arijit Singh', '', 'Bollywood MP3 Songs, Bollywood Single Mp3 Song, Tere Ishq Mein by Arijit Singh, Tere Ishq Mein (Full Song)', 918, 4, 4, 'MP3', 0, 'A', '', '2017-11-27 15:54:27'),
(263, 'Chol Naa Jai (Amazon Obhijaan) 320Kbps(RaxJatt.com).mp3', 217, '', '', 'Bengali MP3 Songs, Bengali Single Songs, Chol Naa Jai (Amazon Obhijaan) Arijit Singh, Chol Naa Jai (Amazon Obhijaan) 320Kbps', 8063951, 2, 2, 'MP3', 0, 'A', '', '2017-12-16 19:29:42'),
(264, 'Chol Naa Jai (Amazon Obhijaan) 128Kbps(RaxJatt.com).mp3', 217, '', '', 'Bengali MP3 Songs, Bengali Single Songs, Chol Naa Jai (Amazon Obhijaan) Arijit Singh, Chol Naa Jai (Amazon Obhijaan) 128Kbps', 8063951, 2, 2, 'MP3', 0, 'A', '', '2017-12-16 19:30:07'),
(265, 'Chol Naa Jai (Amazon Obhijaan)(RaxJatt.com).mp3', 217, 'Arijit Singh', '', 'Bengali MP3 Songs, Bengali Single Songs, Chol Naa Jai (Amazon Obhijaan) Arijit Singh, Chol Naa Jai (Amazon Obhijaan)', 8063951, 6, 6, 'MP3', 0, 'A', '', '2017-12-16 19:31:10');

-- --------------------------------------------------------

--
-- Table structure for table `log_history`
--

CREATE TABLE `log_history` (
  `id` int(11) NOT NULL,
  `date` int(8) DEFAULT '0',
  `host` int(6) DEFAULT '0',
  `hits` int(6) DEFAULT '0',
  `download` int(8) DEFAULT '0',
  `files` varchar(255) COLLATE utf8_unicode_ci DEFAULT '|'
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `setting`
--

CREATE TABLE `setting` (
  `id` int(11) NOT NULL,
  `meta` varchar(40) COLLATE utf8_unicode_ci DEFAULT NULL,
  `description` varchar(100) COLLATE utf8_unicode_ci DEFAULT NULL,
  `value` text COLLATE utf8_unicode_ci,
  `device` varchar(1) COLLATE utf8_unicode_ci DEFAULT 'P',
  `updated_at` datetime DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `setting`
--

INSERT INTO `setting` (`id`, `meta`, `description`, `value`, `device`, `updated_at`) VALUES
(1, 'TITLE', '', ' ', 'P', '2016-12-21 03:27:16'),
(2, 'THUMB_DOMAIN', '', 'http://raxjatt.com/siteuploads/thumb', 'P', '2017-07-25 10:08:45'),
(3, 'ONLINE_COUNTER', 'VALUE=ON, OFF', 'OFF', 'P', '2016-12-06 11:18:28'),
(4, 'CATEGORY_PER_PAGE', '', '12', 'P', '2016-11-19 20:46:21'),
(5, 'FILES_PER_PAGE', '', '12', 'P', '2016-11-19 19:05:50'),
(6, 'ADVT_AFTER_EACH_FILES', '', '3', 'P', '2016-09-30 15:46:09'),
(7, 'MOB_DATA_DOMAIN', '', 'http://raxjatt.com/siteuploads', 'P', '2017-07-25 10:10:10'),
(8, 'UPDATES_PER_PAGE', '', '10', 'P', '2016-12-12 15:47:42'),
(9, 'PC_DATA_DOMAIN', '', 'http://raxjatt.com/siteuploads', 'P', '2017-07-25 10:09:15'),
(10, 'FEATURED_FILES', '', '3', 'P', '2016-10-12 08:14:38'),
(11, 'WALLPAPER_SIZE', '', '128x160,176x220,240x320,,240x400,320x240,320x480,,360x640,480x320,480x800,,640x480,720x1280,960x800,,1080x960,1440x1280', 'P', '2016-09-30 15:47:41'),
(12, 'SEARCH_TYPE', 'VALUE= CAT,EXT', 'CAT', 'P', '2016-12-05 12:47:37'),
(13, 'SEARCH_EXTENSIONS', '', 'JPG,3GP,MP3,MP4', 'P', '2016-09-30 15:48:56'),
(14, 'ONLINE_SHOW_COUNT', 'VALUE= ON,OFF', 'OFF', 'P', '2016-10-10 08:55:34'),
(15, 'MP3_PLAY_LIMIT', '', '100000', 'P', '2016-12-06 07:22:35'),
(16, 'THUMB_CAT_TOP', '', '6', 'P', '2016-10-12 08:14:52'),
(17, 'THUMB_CAT_LIST', '', '2', 'P', '2016-11-19 17:17:19'),
(18, 'THUMB_FILE_LIST', '', '2', 'P', '2016-11-19 17:13:55'),
(19, 'THUMB_FILE_TOP', '', '2', 'P', '2016-09-30 16:24:20'),
(20, 'WALLPAPER_WATERMARK', 'VALUE= ON,OFF', 'ON', 'P', '2016-12-16 03:58:04'),
(21, 'UPDATES', 'VALUE= ON,OFF', 'ON', 'P', '2016-12-12 15:50:25'),
(22, 'LATEST_FILES', '', '0', 'P', '2017-07-25 10:26:47'),
(23, 'LATEST_FILES_LIST', 'VALUE= ON,OFF', 'OFF', 'P', '2017-07-25 10:25:41'),
(24, 'TITLE_HOME', '', ' :: Latest Mp3 songs, DJ Remix Mp3 Songs Free Download', 'P', '2017-03-17 04:09:01'),
(25, 'ARTIST_PER_PAGE', '', '10', 'P', '2016-09-30 16:28:00'),
(26, 'MP3TAG_OVERWRITE', 'VALUE= ON,OFF', 'ON', 'A', '2016-12-04 17:34:25'),
(27, 'TITLE', '', '', 'M', '2016-12-21 03:29:35'),
(28, 'THUMB_DOMAIN', '', 'http://raxjatt.com/siteuploads/thumb', 'M', '2017-07-25 10:09:41'),
(29, 'ONLINE_COUNTER', 'VALUE=ON, OFF', 'OFF', 'M', '2016-12-22 18:30:36'),
(30, 'CATEGORY_PER_PAGE', '', '12', 'M', '2016-11-19 20:46:04'),
(31, 'FILES_PER_PAGE', '', '10', 'M', '2016-11-19 19:04:51'),
(32, 'ADVT_AFTER_EACH_FILES', '', '3', 'M', '2016-09-30 15:46:09'),
(33, 'MOB_DATA_DOMAIN', '', 'http://raxjatt.com/siteuploads', 'M', '2017-07-25 10:07:58'),
(34, 'UPDATES_PER_PAGE', '', '20', 'M', '2016-09-30 15:46:27'),
(35, 'PC_DATA_DOMAIN', '', 'http://raxjatt.com/siteuploads', 'M', '2017-07-25 10:08:21'),
(36, 'FEATURED_FILES', '', '3', 'M', '2016-10-12 11:48:57'),
(37, 'WALLPAPER_SIZE', '', '128x160,176x220,240x320,,240x400,320x240,320x480,,360x640,480x320,480x800,,640x480,720x1280,960x800,,1080x960,1440x1280', 'M', '2016-09-30 15:47:41'),
(38, 'SEARCH_TYPE', 'VALUE= CAT,EXT', 'EXT', 'M', '2016-12-21 17:20:35'),
(39, 'SEARCH_EXTENSIONS', '', 'JPG,3GP,MP3,MP4', 'M', '2016-09-30 15:48:56'),
(40, 'ONLINE_SHOW_COUNT', 'VALUE= ON,OFF', 'OFF', 'M', '2016-12-22 18:29:57'),
(41, 'MP3_PLAY_LIMIT', '', '0', 'M', '2016-11-19 19:10:25'),
(42, 'THUMB_CAT_TOP', '', '3', 'M', '2016-11-19 10:45:25'),
(43, 'THUMB_CAT_LIST', '', '1', 'M', '2016-11-19 09:45:47'),
(44, 'THUMB_FILE_LIST', '', '1', 'M', '2016-11-19 17:12:31'),
(45, 'THUMB_FILE_TOP', '', '4', 'M', '2016-10-10 05:00:11'),
(46, 'WALLPAPER_WATERMARK', 'VALUE= ON,OFF', 'ON', 'M', '2016-12-16 03:58:16'),
(47, 'UPDATES', 'VALUE= ON,OFF', 'ON', 'M', '2016-09-30 16:43:19'),
(48, 'LATEST_FILES', '', '0', 'M', '2017-07-25 19:11:46'),
(49, 'LATEST_FILES_LIST', 'VALUE= ON,OFF', 'OFF', 'M', '2016-11-19 20:24:53'),
(50, 'TITLE_HOME', '', ' :: Latest Mp3 songs, DJ Remix Mp3 Songs Free Download', 'M', '2017-03-17 04:08:46'),
(51, 'ARTIST_PER_PAGE', '', '10', 'M', '2016-09-30 16:28:00'),
(56, 'DESCRIPTION_HOME', '', ' :: Free Download Latest DJ Remix Songs, Hindi DJ, Bengali DJ, Purulia DJ, Hindi Old DJ Songs, Old DJ Remix, Old is Gold, 2017 Movies Songs', 'P', '2016-11-20 03:11:24'),
(57, 'KEYWORDS_HOME', '', ' :: Free Download Latest DJ Remix Songs, Hindi DJ, Bengali DJ, Purulia DJ, Hindi Old DJ Songs, Old DJ Remix, Old is Gold, 2017 Movies Songs', 'P', '2016-11-20 03:11:33'),
(58, 'DESCRIPTION_HOME', '', ' :: Latest DJ Remix Songs, Hindi DJ, Bengali DJ, Purulia DJ, Hindi Old DJ Songs, Old DJ Remix, Old is Gold', 'M', '2016-11-20 03:10:50'),
(59, 'KEYWORDS_HOME', '', ' :: Latest DJ Remix Songs, Hindi DJ, Bengali DJ, Purulia DJ, Hindi Old DJ Songs, Old DJ Remix, Old is Gold, Bollywood Latest Movies Songs, 2017 Movies Songs', 'M', '2017-03-17 10:59:30');

-- --------------------------------------------------------

--
-- Table structure for table `updates`
--

CREATE TABLE `updates` (
  `id` int(11) NOT NULL,
  `description` text,
  `status` varchar(1) DEFAULT 'A',
  `created_at` datetime DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `updates`
--

INSERT INTO `updates` (`id`, `description`, `status`, `created_at`) VALUES
(1, '<b>MP3 Song : <a href=\"/categorylist/92/dekh-kemon-lage-2017-mp3-song/default/1\"><font color=\"green\">Dekh Kemon Lage (2017) Full Album</font></a> (Jubin Nautiyal Palak Muchhal Jeet Gannguli)</b><span style=\"background: #FF9900;padding: 1px 7px;font-size: 11px;font-weight: bold;color: #FF0000;margin: 0px 0px;border-radius: 40px;\"><font color=\"white\">iTunes Rip</font></span>', 'A', '2017-07-25 17:37:46'),
(2, '<strong>Bengali Mp3 : <a href=\"/filelist/93/shona-bondhu-noor-jahan-raj-barman-prashmita/new2old/1\">Shona Bondhu (Noor Jahan)</a>&nbsp;Raj Barman Prashmita</strong>', 'A', '2017-07-25 17:41:55'),
(3, '<b>MP3 Songs : \r\n<a href=\"/filelist/101/nabab-2017-mp3-songs/new2old/1\"><font color=\"DarkOrchid\">Nabab (2017) </font></a> | \r\n<a href=\"/filelist/98/raktokarobi-2017-mp3-song/new2old/1\"><font color=\"DarkOrchid\">Raktokarobi (2017)</font></a> | \r\n<a href=\"/categorylist/91/noor-jahan-2017-mp3-song/default/1\"><font color=\"DarkOrchid\">Noor Jahan (2017)</font></a> | \r\n<a href=\"/filelist/99/jawker-dhan-2017-mp3-song/new2old/1\"><font color=\"DarkOrchid\">Jawker Dhan (2017)</font></a> | \r\n<a href=\"/filelist/100/messi-2017-mp3-song/new2old/1\"><font color=\"DarkOrchid\">Messi (2017)</font></a> | \r\n<a href=\"/categorylist/102/bolo-dugga-maiki-2017-mp3-song/default/1\"><font color=\"DarkOrchid\">Bolo Dugga Maiki (2017)</font></a>\r\n</b>', 'A', '2017-07-25 18:05:30'),
(4, '<strong>Video Song : <a href=\"/filelist/107/bolo-dugga-maiki-official-trailer-video-song/new2old/1\">Bolo Dugga Maiki (Official Trailer)</a> Ankush Hazra, Nusrat Jahan</strong>', 'A', '2017-07-25 18:13:59'),
(5, '<b>MP3 Songs : \r\n<a href=\"http://raxjatt.com/download/50/gall-goriye-raftaar-feat-maninder-buttar\"><font color=\"\">Gall Goriye - Raftaar Feat. Manindar Buttar</font></a> ~\r\n<a href=\"http://raxjatt.com/filelist/113/gall-goriye-raftaar-feat-manindar-buttar-hd-video-song/new2old/1\"><font color=\"green\">Video Song</font></a> ', 'A', '2017-07-25 19:26:01'),
(6, '<b>MP3 Song : <a href=\"http://raxjatt.com/filelist/126/qaidi-band-2017-mp3-songs/new2old/1\"><font color=\"green\">Qaidi Band (2017) Full Album</font></a> (Arijit Singh Yashita Sharma)</b> <b><span style=\"background: #FF9900;padding: 1px 7px;font-size: 11px;font-weight: bold;color: #FF0000;margin: 0px 0px;border-radius: 40px;\"><font color=\"white\">iTunes Rip</font></span></b>', 'A', '2017-07-26 05:05:07'),
(7, '<b>MP3 Song : <a href=\"/filelist/141/piya-more-baadshaho-female-cover-version-mp3-song/new2old/1\"><font color=\"blue\">Piya More (Baadshaho) Female Cover Version</font></a> (Suprabha KV Ritu Agarwal)</b>', 'A', '2017-07-26 18:18:05'),
(11, '<b>MP3 Songs : \r\n<a href=\"http://raxjatt.com/filelist/142/dada-giri-by-bohemia-sab-bhanot/new2old/1\"><font color=\"\">Dada Giri By Bohemia Sab Bhanot</font></a> ~\r\n<a href=\"http://raxjatt.com/filelist/143/dada-giri-by-bohemia-sab-bhanot-hd-video-song/new2old/1\"><font color=\"green\">Video Song</font></a> ', 'A', '2017-07-27 06:29:35'),
(8, '<b>Video Song : <a href=\"/filelist/133/hawayein-jab-harry-met-sejal-hd-video-song/new2old/1\"><font color=\"green\">Hawayein (Jab Harry Met Sejal)</font></a> Anushka &amp; Shah Rukh ~ <a href=\"/download/71/hawayein-jab-harry-met-sejal\"><font color=\"green\">Promo MP3</font></a> (Arijit Singh)</b> ', 'A', '2017-07-26 18:27:58'),
(9, '<strong>Mp3 Song : <a href=\"/download/82/barfani-babumoshai-bandookbaaz\">Barfani (Babumoshai Bandookbaaz)</a> Armaan Malik</strong>', 'A', '2017-07-26 18:44:06'),
(10, '<b>MP3 Song : <a href=\"/filelist/128/jab-harry-met-sejal-2017-mp3-songs/new2old/1\"><font color=\"green\">Jab Harry Met Sejal (2017)</font></a> (Arijit Singh Sunidhi Chauhan)</b> <b><span style=\"background: #FF9900;padding: 1px 7px;font-size: 11px;font-weight: bold;color: #FF0000;margin: 0px 0px;border-radius: 40px;\"><font color=\"white\">iTunes Rip</font></span></b>', 'A', '2017-07-26 18:49:49'),
(12, '<b>MP3 Songs : \r\n<a href=\"http://raxjatt.com/filelist/147/duniya-ab-jo-kahe-atif-aslam-meesha-shafi-/new2old/1\"><font color=\"deeppink\">Duniya Ab Jo Kahe (Atif Aslam) - Meesha Shafi</font></a> ~\r\n<a href=\"http://raxjatt.com/filelist/146/duniya-ab-jo-kahe-atif-aslam-meesha-shafi-video-song/new2old/1\"><font color=\"green\">Video Song</font></a> ', 'A', '2017-07-27 06:42:44'),
(13, '<b>MP3 Songs : \r\n<a href=\"/filelist/101/nabab-2017-mp3-songs/new2old/1\"><font color=\"DarkOrchid\">Nabab (2017) </font></a> | \r\n<a href=\"/filelist/98/raktokarobi-2017-mp3-song/new2old/1\"><font color=\"DarkOrchid\">Raktokarobi (2017)</font></a> | \r\n<a href=\"/filelist/160/indian-pop-ringtone/new2old/1\"><font color=\"DarkOrchid\">Indian POP Ringtone</font></a> | \r\n<a href=\"/filelist/161/punjabi-pop-ringtone/new2old/\"><font color=\"DarkOrchid\">Punjabi Pop Ringtone</font></a> | \r\n<a href=\"/categorylist/110/punjabi-new-hits/default/1\"><font color=\"DarkOrchid\">Punjabi New Hits</font></a> | \r\n<a href=\"/filelist/158/indi-pop-new-hits/new2old/1\"><font color=\"DarkOrchid\">Indi-Pop NEW Hits\r\n</font></a>\r\n</b>', 'D', '2017-07-28 18:32:43'),
(14, '<strong>Single Remix : <a href=\"http://raxjatt.com/download/151/ladki-badi-anjaani-hai-a-mix\">Ladki Badi Anjaani Hai (A Mix)</a> DJ Akhil Talreja</strong>', 'A', '2017-07-29 15:36:30'),
(15, '<b>Punjabi MP3 : <a href=\"http://raxjatt.com/download/155/vanjhali\"><font color=\"deeppink\">Vanjhali - Nooran Sisters </font></a> ~ <a href=\"http://raxjatt.com/filelist/173/vanjhali-nooran-sisters-hd-videos/new2old/1\"><font color=\"green\">Video Song</font></a> ~ <a href=\"http://raxjatt.com/filelist/175/vanjhali-nooran-sisters-ringtone/new2old/1\"><span style=\"color:#b22222;\">Ringtone</span></a><span style=\"color:#b22222;\"> </span></b>', 'A', '2017-07-30 08:56:05'),
(16, '<b>Punjabi MP3 : <a href=\"http://raxjatt.com/filelist/177/tere-message-karan-sra-ft-sara-gurpal/new2old/1\"><font color=\"green\">Tere Message Karan Sra Ft Sara Gurpal</font></a> ~ <a href=\"http://raxjatt.com/filelist/178/tere-message-karan-sra-ft-sara-gurpal-hd-video/new2old/1\"><font color=\"blue\">Video Song</font></a> ~ <a href=\"http://raxjatt.com/filelist/176/tere-message-ringtone-karan-sra-ft-sara-gurpal/new2old/1\"><font color=\"\">Ringtone</font></a> </b>', 'A', '2017-07-30 09:03:00'),
(17, '<strong>Mp3 Song : <a href=\"http://raxjatt.com/download/170/phurrr-jab-harry-met-sejal\">PHURRR (Jab Harry Met Sejal)</a> Mohit Chauhan, Tushar Joshi</strong>', 'A', '2017-08-01 18:19:59'),
(18, '<strong>Mp3 Song : <a href=\"http://raxjatt.com/download/225/mangu-harpal-ye-vardaan-rekha-rao\">Mangu Harpal Ye Vardaan(Arjun)</a> Rekha Rao</strong>', 'A', '2017-10-10 07:14:50'),
(19, '<b>MP3 Song : <a href=\"http://raxjatt.com/categorylist/203/shaadi-mein-zaroor-aana-2017/default/1\"><font color=\"green\">Shaadi Mein Zaroor Aana (2017)</font></a> (Arijit Singh)</b> <b><span style=\"background: #FF9900;padding: 1px 7px;font-size: 11px;font-weight: bold;color: #FF0000;margin: 0px 0px;border-radius: 40px;\"><font color=\"white\">iTunes Rip</font></span></b>', 'A', '2017-10-10 11:21:07'),
(20, '<b>Punjabi MP3 : <a href=\"http://raxjatt.com/filelist/206/kkill-by-bunny-s-ft-enzo/new2old/1\"><font color=\"green\">Kkill By Bunny S Ft. Enzo</font></a> </b>', 'A', '2017-10-10 15:20:50'),
(21, '<strong>Mp3 Song : <a href=\"http://raxjatt.com/filelist/207/hum-nahi-sudhrenge-golmaal-again-female-cover-version-mp3-song/new2old/1\">Hum Nahi Sudhrenge (Golmaal Again) Female Cover Version</a></strong>', 'A', '2017-10-10 19:06:29'),
(22, '<strong>Mp3 Song : <a href=\"http://raxjatt.com/filelist/211/jogi-shaadi-mein-zaroor-aana-yasser-desai-aakanksha-sharma/new2old/1\">Jogi (Shaadi Mein Zaroor Aana) Yasser Desai, Aakanksha Sharma</a></strong>', 'A', '2017-10-13 05:04:15');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `artist`
--
ALTER TABLE `artist`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `an` (`name`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_parents_index` (`parents`);

--
-- Indexes for table `download_history`
--
ALTER TABLE `download_history`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `df` (`date`,`file_id`),
  ADD KEY `download_history_date_index` (`date`),
  ADD KEY `download_history_FI_1` (`file_id`);

--
-- Indexes for table `files`
--
ALTER TABLE `files`
  ADD PRIMARY KEY (`id`),
  ADD KEY `files_file_name_index` (`file_name`),
  ADD KEY `files_category_id_index` (`category_id`);

--
-- Indexes for table `log_history`
--
ALTER TABLE `log_history`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `setting`
--
ALTER TABLE `setting`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `updates`
--
ALTER TABLE `updates`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
--
-- AUTO_INCREMENT for table `artist`
--
ALTER TABLE `artist`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=218;
--
-- AUTO_INCREMENT for table `download_history`
--
ALTER TABLE `download_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT for table `files`
--
ALTER TABLE `files`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=266;
--
-- AUTO_INCREMENT for table `log_history`
--
ALTER TABLE `log_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT for table `setting`
--
ALTER TABLE `setting`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;
--
-- AUTO_INCREMENT for table `updates`
--
ALTER TABLE `updates`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
