-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 08, 2025 at 11:47 AM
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
-- Database: `trivia_quiz_app`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `category_name` varchar(255) NOT NULL,
  `category_slug` varchar(255) NOT NULL,
  `multiple_choice_only` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `category_name`, `category_slug`, `multiple_choice_only`, `created_at`) VALUES
(1, 'American History', 'american-history', 0, '2025-06-28 03:56:57'),
(2, 'Geography', 'geography', 0, '2025-06-28 03:56:57'),
(3, 'Sports', 'sports', 0, '2025-06-28 03:56:57'),
(4, 'Science & Tech', 'science-tech', 0, '2025-06-28 03:56:57'),
(5, 'Who Am I?', 'who-am-i', 0, '2025-06-28 03:56:57'),
(6, 'Name That Song', 'name-that-song', 0, '2025-06-28 03:56:57'),
(7, 'Arts & Literature', 'arts-literature', 0, '2025-06-28 03:56:57'),
(8, 'Random', 'random', 0, '2025-06-28 03:56:57'),
(9, 'Entertainment', 'entertainment', 0, '2025-06-28 03:56:57'),
(10, 'Feud Round', 'feud-round', 0, '2025-06-28 03:56:57'),
(11, 'Nature', 'nature', 0, '2025-06-28 03:56:57'),
(12, 'Name That Artist or Band', 'name-that-artist', 0, '2025-06-28 03:56:57'),
(13, 'World History', 'world-history', 0, '2025-06-28 03:56:57'),
(14, 'Wager Round', 'wager-round', 0, '2025-06-28 03:56:57'),
(15, 'Final Round', 'final-round', 0, '2025-06-28 03:56:57');

-- --------------------------------------------------------

--
-- Table structure for table `choices`
--

CREATE TABLE `choices` (
  `id` int(11) NOT NULL,
  `question_id` int(11) NOT NULL,
  `text` text NOT NULL,
  `is_correct` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `choices`
--

INSERT INTO `choices` (`id`, `question_id`, `text`, `is_correct`) VALUES
(1, 1, 'Lyndon B. Johnson', 1),
(2, 1, 'Richard Nixon', 0),
(3, 1, 'John F. Kennedy', 0),
(4, 2, 'Mount St. Helens Eruption', 1),
(5, 2, 'Seattle World Fair', 0),
(6, 2, 'Hanford Nuclear Disaster', 0);

-- --------------------------------------------------------

--
-- Table structure for table `feud`
--

CREATE TABLE `feud` (
  `id` int(11) NOT NULL,
  `question_text` text NOT NULL,
  `question_type` varchar(50) DEFAULT 'feud',
  `answer1` varchar(255) DEFAULT NULL,
  `answer2` varchar(255) DEFAULT NULL,
  `answer3` varchar(255) DEFAULT NULL,
  `answer4` varchar(255) DEFAULT NULL,
  `alternate_answer` varchar(255) DEFAULT NULL,
  `tags` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `round_number` int(11) DEFAULT NULL,
  `round_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `feud`
--

INSERT INTO `feud` (`id`, `question_text`, `question_type`, `answer1`, `answer2`, `answer3`, `answer4`, `alternate_answer`, `tags`, `created_at`, `round_number`, `round_id`) VALUES
(1, 'Name something you might find in a billionaire\'s mansion.', 'feud', '4 - Swimming Pool', '3 - Theater', '2 - Bowling Alley', '1 - Wine Cellar', 'sample', 'sample', '2025-07-21 05:53:54', 10, 31),
(2, 'sample question', 'feud', 'sample 4', 'sample 3', 'sample 2', 'sample 1', 'sample 1234', 'sample 1234', '2025-07-26 02:03:35', NULL, 31),
(28, 'wfewfew', 'feud', 'fwefew', 'fewfew', 'fewfew', 'fewfew', 'fwefew', 'fewfewfew', '2025-08-09 07:38:28', NULL, 31);

-- --------------------------------------------------------

--
-- Table structure for table `games`
--

CREATE TABLE `games` (
  `id` char(36) NOT NULL,
  `status` varchar(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `day` varchar(20) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `team_a_score` int(11) DEFAULT 0,
  `team_b_score` int(11) DEFAULT 0,
  `team_c_score` int(11) DEFAULT 0,
  `auto_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `games`
--

INSERT INTO `games` (`id`, `status`, `created_at`, `day`, `location`, `team_a_score`, `team_b_score`, `team_c_score`, `auto_id`) VALUES
('', 'inactive', '2025-09-07 11:18:26', '', 'INTRAMUROS, MANILA', 0, 0, 0, 48),
('2c7edceb-f080-4289-99f0-f4d4a3ec3337', 'active', '2025-09-08 04:28:21', NULL, NULL, 0, 0, 0, 63),
('48276f87-1162-4a44-b5ca-917f9f891282', 'inactive', '2025-09-07 11:22:52', 'Wednesday', 'DASMA', 0, 0, 0, 53),
('50f99693-05d1-4809-a9a5-c384ffb6ecac', 'inactive', '2025-09-08 02:00:19', 'Sunday', 'sta isabela', 0, 0, 0, 55),
('5335e716-bd37-49d2-8946-c99026ed9eb8', 'inactive', '2025-09-08 03:01:50', 'Monday', 'SAMPALOC', 0, 0, 0, 59),
('550b15f7-08d2-442d-947a-d92e9cfc79f6', 'inactive', '2025-09-07 11:30:25', NULL, NULL, 0, 0, 0, 54),
('5789a8e6-4cb6-46cf-9c94-db317bd160b3', 'inactive', '2025-09-08 02:30:49', NULL, NULL, 0, 0, 0, 58),
('5b8c1edd-5f18-4a5c-b57d-92cfebebfd4f', 'inactive', '2025-09-07 11:08:48', 'Sunday', 'Manila', 0, 0, 0, 46),
('6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 'active', '2025-09-08 09:10:36', 'Monday', 'LAS VEGAS', 0, 0, 0, 66),
('766de059-3976-4318-9f97-9b026e873a3a', 'inactive', '2025-09-07 11:21:24', 'Monday', 'INTRAMUROS, MANILA', 0, 0, 0, 50),
('95508912-56d5-4857-8412-10b18bec8a24', 'inactive', '2025-09-08 02:27:46', 'Monday', 'Kazhakztan', 0, 0, 0, 57),
('971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 'active', '2025-09-08 04:29:11', 'Friday', 'PARALAYA', 12, 45, 67, 64),
('973aa3ce-c156-455a-b02f-2d5300d21fa0', 'active', '2025-09-08 03:19:42', 'Monday', 'ESPAÑA, MANILA', 0, 0, 0, 61),
('9997f065-e9a5-4d88-9133-461f2ed899ef', 'active', '2025-09-08 05:18:26', NULL, NULL, 0, 0, 0, 65),
('a2d6353d-924e-4de5-a06b-1cc570bf23f2', 'completed', '2025-09-07 11:18:34', NULL, NULL, 0, 0, 0, 49),
('b7cadff0-04c4-4caa-9bc9-312b6886d8df', 'inactive', '2025-09-08 02:06:54', 'Monday', 'AUSTRIA', 0, 0, 0, 56),
('ba24a7ac-ee1a-474d-99fd-eed3904a0584', 'inactive', '2025-09-07 11:21:30', 'Monday', 'INTRAMUROS, MANILA', 0, 0, 0, 51),
('babd1edc-8bc9-4037-8ab5-3d1e214370a0', 'active', '2025-09-08 03:22:16', 'Monday', 'BUENDIA', 0, 0, 0, 62),
('ca48aa95-3e97-4cc3-8780-34ed71311a3b', 'active', '2025-09-08 03:08:41', 'Monday', 'DIMASALANG', 0, 0, 0, 60),
('cca41624-5142-45d8-8cac-a4c3a2d81fef', 'inactive', '2025-09-07 11:22:47', 'Wednesday', 'DASMA', 0, 0, 0, 52),
('d90c7b31-5e78-49c2-862a-292afb6c9bf4', 'active', '2025-09-07 11:07:38', 'Friday', 'Manila', 0, 0, 0, 45),
('f1528019-4527-42b1-93a3-e6b8fbb3243c', 'inactive', '2025-09-07 11:18:26', NULL, 'INTRAMUROS, MANILA', 0, 0, 0, 47);

-- --------------------------------------------------------

--
-- Table structure for table `game_sessions`
--

CREATE TABLE `game_sessions` (
  `id` char(36) NOT NULL,
  `game_id` char(36) NOT NULL,
  `day_of_week` enum('Sunday','Monday','Tuesday','Wednesday','Thursday','Friday','Saturday') DEFAULT NULL,
  `played_at` datetime DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `score_first` int(11) DEFAULT NULL,
  `score_second` int(11) DEFAULT NULL,
  `score_third` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `images`
--

CREATE TABLE `images` (
  `id` int(11) NOT NULL,
  `image_file` varchar(255) NOT NULL,
  `image_category` varchar(100) NOT NULL,
  `question_id` int(11) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `middle_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `wrong_answer_right` text DEFAULT NULL,
  `tags_1` varchar(255) DEFAULT NULL,
  `sports` tinyint(1) DEFAULT 0,
  `entertainment` tinyint(1) DEFAULT 0,
  `other` tinyint(1) DEFAULT 0,
  `movie` tinyint(1) DEFAULT 0,
  `tv` tinyint(1) DEFAULT 0,
  `cartoon` tinyint(1) DEFAULT 0,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `images`
--

INSERT INTO `images` (`id`, `image_file`, `image_category`, `question_id`, `name`, `first_name`, `middle_name`, `last_name`, `wrong_answer_right`, `tags_1`, `sports`, `entertainment`, `other`, `movie`, `tv`, `cartoon`, `uploaded_at`) VALUES
(1, 'uploads/george.jpg', '', 1, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, '2025-07-14 10:32:28'),
(2, 'uploads/robert.jpg', '', 2, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, '2025-07-14 10:34:04'),
(3, 'uploads/General-Motors-Logo-2001-2010.png', '', 3, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, '2025-08-25 07:47:36'),
(7, 'uploads/usa.jpeg\r\n', '', 7, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, '2025-07-14 11:01:10'),
(8, 'uploads/1752491015424.jpeg', '', 8, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, '2025-07-14 11:03:35'),
(9, 'uploads/1752491187198.jpg', '', 9, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, '2025-07-14 11:06:27'),
(10, 'uploads/1752491270236.jpg', '', 10, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, '2025-07-14 11:07:50'),
(12, 'uploads/1752491593219.png', '', 12, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, '2025-07-14 11:13:13'),
(13, 'uploads/1752491808094.jpg', '', 13, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, '2025-07-14 11:16:48'),
(14, 'uploads/1752491841155.jpg', '', 14, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, '2025-08-25 07:57:22'),
(15, 'uploads/1752491864711.jpg', '', 15, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, '2025-08-22 11:34:42'),
(28, 'uploads/Picture1.png', '', 22, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, '2025-07-25 09:32:34'),
(29, 'uploads/Picture2.png', '', 23, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, '2025-07-25 09:32:34'),
(30, 'uploads/Picture3.png', '', 24, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, '2025-07-25 09:32:34'),
(38, 'uploads/1753844802996.jpg', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, '2025-07-30 03:06:43'),
(66, 'uploads/1754364381705.jpg', 'character', 64, '', '', '', '', 'Indian Ocean; Pacific Ocean', 'Geography', 0, 0, 0, 0, 0, 0, '2025-08-05 03:26:21'),
(67, 'uploads/1754364517382.jpg', 'character', 65, '', '', '', '', 'London, Paris', 'Geography', 0, 0, 0, 0, 0, 0, '2025-08-05 03:28:37'),
(68, 'uploads/1754364632279.jpg', 'character', 66, '', '', '', '', 'Mayon', 'Geography', 0, 0, 0, 0, 0, 0, '2025-08-05 03:30:32'),
(69, 'uploads/baloo.jpg', '', 19, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, '2025-08-07 09:25:27'),
(70, 'uploads/sistine-chapel.jpg', '', 20, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, '2025-08-07 09:27:10'),
(71, 'uploads/Vikings-Pirates.jpg', '', 21, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, '2025-08-07 09:29:15'),
(83, 'uploads/julia.jpg\r\n', '', 25, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, '2025-08-12 02:58:54'),
(84, 'uploads/Cello.gif', '', 26, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, '2025-08-12 03:05:19'),
(85, 'uploads/Boyhood.png', '', 27, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, '2025-08-12 03:06:18'),
(86, 'uploads/South America.jpg', '', 29, '', '', '', '', '', '', 0, 0, 0, 0, 0, 0, '2025-08-12 03:36:02'),
(87, 'uploads/Challenger Deep.jpg', '', 30, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, '2025-08-12 03:45:26'),
(88, 'uploads/Painite.jpg', '', 31, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, '2025-08-12 03:57:26'),
(89, 'uploads/Thera Eruption.jpg', '', 35, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, '2025-08-12 04:32:32'),
(90, 'uploads/Egyptian.jpg', '', 36, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, '2025-08-12 04:34:12'),
(91, 'uploads/1934.jpg', '', 43, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, '2025-08-12 04:35:34'),
(105, 'uploads/abraham.jpg', '', 96, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, '2025-08-25 07:34:38');

-- --------------------------------------------------------

--
-- Table structure for table `images_music`
--

CREATE TABLE `images_music` (
  `id` int(100) NOT NULL,
  `band_name` varchar(100) NOT NULL,
  `song_title_right` varchar(100) NOT NULL,
  `music_tags_right` varchar(100) NOT NULL,
  `image_file` varchar(100) NOT NULL,
  `music_question_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `images_music`
--

INSERT INTO `images_music` (`id`, `band_name`, `song_title_right`, `music_tags_right`, `image_file`, `music_question_id`) VALUES
(10, 'ACDC', 'Back In Black', 'Rock, Hard Rock', '1754990931276.png', 10),
(11, 'Pearl Jam', 'Jeremy', 'Alternative, Rock, Metal', '1754991129538.jpg', 11),
(12, 'Kenny Chesney', 'Somewhere With You', 'N/A', '1754991412501.jpg', 12),
(13, 'Pink Floyd', 'Wish You Were Here', 'N/A', '1754991887651.png', 13),
(14, 'Rush', 'Limelight', 'N/A', '1754992183456.jpg', 14),
(15, 'Grand Funk Railroad', 'We\'re An American Band', 'Rock, Hard Rock, Blues Rock', '1754992363853.jpg', 15);

-- --------------------------------------------------------

--
-- Table structure for table `images_music_backup`
--

CREATE TABLE `images_music_backup` (
  `id` int(100) NOT NULL DEFAULT 0,
  `band_name` varchar(100) NOT NULL,
  `song_title_right` varchar(100) NOT NULL,
  `music_tags_right` varchar(100) NOT NULL,
  `image_file` varchar(100) NOT NULL,
  `music_question_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `images_music_backup`
--

INSERT INTO `images_music_backup` (`id`, `band_name`, `song_title_right`, `music_tags_right`, `image_file`, `music_question_id`) VALUES
(46, 'Dokken', 'Tooth and Nail', 'N/A', '1751775314071.jpg', 122),
(47, 'White Lion', 'Wait', 'sample', '1751776954747.jpg', NULL),
(48, 'Dokken', 'Burning Like A Flame', 'sample', '1751777193432.jpg', NULL),
(49, 'dwqdqw', 'fewfewfw', 'dwqdwqdwq', '1752064582327.jpg', NULL),
(50, 'acdc', 'back in black', 'dwqdwqdwq', '1752548452412.jpg', NULL),
(52, 'sample song', 'sample song', 'sample song', '1752810223499.png', NULL),
(53, 'fewfwe', 'fewfwe', 'fwefwefwe', '1752812331668.jpg', NULL),
(54, 'dwqdqw', 'dwqdqw', 'dwqdwqdqw', '1752814614478.jpg', NULL),
(55, 'sample', 'sample', 'sample', '1752897166270.jpg', NULL),
(56, 'kuykyu', 'liuliuilu', 'gerergerge', '1752900766143.jpg', 132),
(57, 'dwdqd', 'dwqdwqd', 'dwqdwqdwwqd', '1752998278287.jpg', NULL),
(58, 'dwqdq', 'fewfewf', 'dwqqwqwqdw', '1752999065756.jpg', NULL),
(59, 'dwqdqw', 'fewfewfw', 'dwqdwqqwd', '1752999586393.jpg', NULL),
(60, 'White Lion', 'grgreer', 'efewfew', '1752999825885.jpg', 136),
(61, 'White Lion', 'dwqdwq', 'dwqdwqdwq', '1753000348028.jpg', 137),
(62, 'White Lion', 'dwqdwqqwd', 'dwqdwqqwd', '1753000621558.jpg', 138),
(63, 'White Lion', 'Farewell To You', 'dwqdqwdwqd', '1753003381384.jpg', 139),
(64, 'Dokken', 'Just Got Lucky', 'Rock', '1753495607208.jpg', NULL),
(65, 'White Lion', 'Lady of the Valley', 'Rock, Hard Rock', '1753495732925.jpg', NULL),
(66, 'Dokken', 'Into the Fire', 'Rock, Hard Rock', '1753495873342.jpg', NULL),
(67, 'Dokken', 'Unchain The Night', 'Rock, Hard Rock', '1753496118611.jpg', NULL),
(46, 'Dokken', 'Tooth and Nail', 'N/A', '1751775314071.jpg', 122),
(47, 'White Lion', 'Wait', 'sample', '1751776954747.jpg', NULL),
(48, 'Dokken', 'Burning Like A Flame', 'sample', '1751777193432.jpg', NULL),
(49, 'dwqdqw', 'fewfewfw', 'dwqdwqdwq', '1752064582327.jpg', NULL),
(50, 'acdc', 'back in black', 'dwqdwqdwq', '1752548452412.jpg', NULL),
(52, 'sample song', 'sample song', 'sample song', '1752810223499.png', NULL),
(53, 'fewfwe', 'fewfwe', 'fwefwefwe', '1752812331668.jpg', NULL),
(54, 'dwqdqw', 'dwqdqw', 'dwqdwqdqw', '1752814614478.jpg', NULL),
(55, 'sample', 'sample', 'sample', '1752897166270.jpg', NULL),
(56, 'kuykyu', 'liuliuilu', 'gerergerge', '1752900766143.jpg', 132),
(57, 'dwdqd', 'dwqdwqd', 'dwqdwqdwwqd', '1752998278287.jpg', NULL),
(58, 'dwqdq', 'fewfewf', 'dwqqwqwqdw', '1752999065756.jpg', NULL),
(59, 'dwqdqw', 'fewfewfw', 'dwqdwqqwd', '1752999586393.jpg', NULL),
(60, 'White Lion', 'grgreer', 'efewfew', '1752999825885.jpg', 136),
(61, 'White Lion', 'dwqdwq', 'dwqdwqdwq', '1753000348028.jpg', 137),
(62, 'White Lion', 'dwqdwqqwd', 'dwqdwqqwd', '1753000621558.jpg', 138),
(63, 'White Lion', 'Farewell To You', 'dwqdqwdwqd', '1753003381384.jpg', 139),
(64, 'Dokken', 'Just Got Lucky', 'Rock', '1753495607208.jpg', NULL),
(65, 'White Lion', 'Lady of the Valley', 'Rock, Hard Rock', '1753495732925.jpg', NULL),
(66, 'Dokken', 'Into the Fire', 'Rock, Hard Rock', '1753495873342.jpg', NULL),
(67, 'Dokken', 'Unchain The Night', 'Rock, Hard Rock', '1753496118611.jpg', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `movies`
--

CREATE TABLE `movies` (
  `id` int(11) NOT NULL,
  `movie_file` varchar(255) DEFAULT NULL,
  `movie_title` varchar(255) DEFAULT NULL,
  `wrong_answers` varchar(255) NOT NULL,
  `tags` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `round_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `movies`
--

INSERT INTO `movies` (`id`, `movie_file`, `movie_title`, `wrong_answers`, `tags`, `created_at`, `updated_at`, `round_id`) VALUES
(150, 'Media1.mp4', 'Zootopia', 'sample 3', 'sample 3', '2025-07-05 05:08:56', '2025-08-16 10:26:16', 31),
(151, 'Media2.mp4', 'Boy Erased', 'sample 4', 'sample 4', '2025-07-06 03:11:20', '2025-08-16 10:26:16', 31),
(152, 'Media3.mp4', '13 Going On 30', 'sample 4', 'sample 4', '2025-07-06 03:11:56', '2025-08-16 10:26:16', 31);

-- --------------------------------------------------------

--
-- Table structure for table `movie_images`
--

CREATE TABLE `movie_images` (
  `id` int(11) NOT NULL,
  `movie_id` int(11) DEFAULT NULL,
  `movie_title_right` varchar(255) NOT NULL,
  `tags_right` varchar(255) NOT NULL,
  `image_file_movie` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `movie_images`
--

INSERT INTO `movie_images` (`id`, `movie_id`, `movie_title_right`, `tags_right`, `image_file_movie`) VALUES
(132, 150, 'Zootopia', 'sample 3', 'zootopia.png'),
(133, 151, 'Boy Erased', 'sample 3', 'boy erased.jpg'),
(134, 152, '13 Going On 30', 'sample 4', '13.png');

-- --------------------------------------------------------

--
-- Table structure for table `music_questions`
--

CREATE TABLE `music_questions` (
  `id` int(11) NOT NULL,
  `artist_name` varchar(255) NOT NULL,
  `song_title` varchar(255) NOT NULL,
  `wrong_name` varchar(255) DEFAULT NULL,
  `wrong_title` varchar(255) DEFAULT NULL,
  `wrong_answer_music` varchar(100) NOT NULL,
  `featuring` varchar(255) DEFAULT NULL,
  `music_tags` text DEFAULT NULL,
  `uploaded_song` varchar(255) NOT NULL,
  `band_name` varchar(100) NOT NULL,
  `song_title_right` varchar(100) NOT NULL,
  `music_tags_right` varchar(100) NOT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `round_type` varchar(50) DEFAULT NULL,
  `round_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `music_questions`
--

INSERT INTO `music_questions` (`id`, `artist_name`, `song_title`, `wrong_name`, `wrong_title`, `wrong_answer_music`, `featuring`, `music_tags`, `uploaded_song`, `band_name`, `song_title_right`, `music_tags_right`, `uploaded_at`, `round_type`, `round_id`) VALUES
(10, 'ACDC', 'Back In Black', 'GNR', 'Sweet Child O\' Mine', 'GNR, DOKKEN, METALLICA', 'N/A', 'Rock, Hard Rock', '1754990931271.mp3', 'ACDC', '', '', '2025-08-12 09:28:51', '6', 31),
(11, 'Pearl Jam', 'Jeremy', 'Dream Theater', 'Pull Me Under', 'Dream Theater; GNR; Kreator', 'N/A', 'Alternative, Rock, Metal', '1754991129532.mp3', 'Pearl Jam', '', '', '2025-08-12 09:32:09', '6', 31),
(12, 'Kenny Chesney', 'Somewhere With You', 'Phil Collins', 'The Search Is Over', 'Phil Collins; Eric Clapton; Vinnie Moore', 'N/A', 'N/A', '1754991412498.mp3', 'Kenny Chesney', '', '', '2025-08-12 09:36:52', '6', 31),
(13, 'Pink Floyd', 'Wish You Were Here', 'Pearl Jam', 'Open Arms', 'Pearl Jam; Rush; Journey', 'N/A', 'N/A', '1754991887640.m4a', 'Pink Floyd', '', '', '2025-08-12 09:44:47', '12', 31),
(14, 'Rush', 'Limelight', 'Iron Maiden', 'Somewhere In Time', 'Iron Maiden; Journey; Pearl Jam', 'N/A', 'N/A', '1754992183449.m4a', 'Rush', '', '', '2025-08-12 09:49:43', '12', 31),
(15, 'Grand Funk Railroad', 'We\'re An American Band', 'Van Halen', 'Jump', 'Van Halen; Judas Priest; The Crow', 'N/A', 'Rock, Hard Rock, Blues Rock', '1754992363847.m4a', 'Grand Funk Railroad', '', '', '2025-08-12 09:52:43', '12', 31);

-- --------------------------------------------------------

--
-- Table structure for table `music_questions_backup`
--

CREATE TABLE `music_questions_backup` (
  `id` int(11) NOT NULL DEFAULT 0,
  `artist_name` varchar(255) NOT NULL,
  `song_title` varchar(255) NOT NULL,
  `wrong_name` varchar(255) DEFAULT NULL,
  `wrong_title` varchar(255) DEFAULT NULL,
  `wrong_answer_music` varchar(100) NOT NULL,
  `featuring` varchar(255) DEFAULT NULL,
  `music_tags` text DEFAULT NULL,
  `uploaded_song` varchar(255) NOT NULL,
  `band_name` varchar(255) DEFAULT NULL,
  `song_title_right` varchar(255) DEFAULT NULL,
  `music_tags_right` text DEFAULT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `round_type` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `music_questions_backup`
--

INSERT INTO `music_questions_backup` (`id`, `artist_name`, `song_title`, `wrong_name`, `wrong_title`, `wrong_answer_music`, `featuring`, `music_tags`, `uploaded_song`, `band_name`, `song_title_right`, `music_tags_right`, `uploaded_at`, `round_type`) VALUES
(122, 'Dokken', 'Tooth and Nail', 'GNR', 'Pull Me Under', 'Pull Me Under', 'N/A', 'N/A', '1751775313988.mp3', 'Dokken', NULL, NULL, '2025-07-06 04:15:14', NULL),
(123, 'White Lion', 'Wait', 'sample', 'sample', 'fuck you all', 'sample', 'sample', '1751776954664.mp3', 'White Lion', NULL, NULL, '2025-07-06 04:42:34', NULL),
(124, 'Dokken', 'Burning Like A Flame', 'sample', 'sample', 'sample', 'sample', 'sample', '1751777193429.mp3', 'Dokken', NULL, NULL, '2025-07-06 04:46:33', NULL),
(131, 'sample', 'sample', 'sample', 'sample', 'sample', 'sample', 'sample', '1752897166169.mp3', NULL, NULL, NULL, '2025-07-19 03:52:46', NULL),
(132, 'fwefew', 'egerge', 'jtyjtjt', 'uyiluiliu', 'htrrttrh', 'yjttjty', 'uyuyyk', '1752900766027.mp3', NULL, NULL, NULL, '2025-07-19 04:52:46', 'character'),
(133, 'dqwdwd', 'dwqdwq', 'fewfewfew', 'dwqdwq', 'dwqdwq', 'dwqdwd', 'fewfwefew', '1752998278163.mp3', NULL, NULL, NULL, '2025-07-20 07:57:58', NULL),
(134, 'dwqdqw', 'fewfew', 'fewfew', 'dwqdwq', 'dwqwq', 'dwqdwqdqw', 'fewfewfew', '1752999065661.mp3', NULL, NULL, NULL, '2025-07-20 08:11:05', NULL),
(135, 'dwqdqw', 'fewfew', 'dwqdqw', 'fewfew', 'dwqdqw', 'fewfwef', 'dwqdwqd', '1752999586241.mp3', NULL, NULL, NULL, '2025-07-20 08:19:46', NULL),
(136, 'White Lion', 'All You Need is Rock N Roll', 'dwqdwq', 'fewfew', 'fewfew', 'dwqdqw', 'fewfewfe', '1752999825730.mp3', 'White Lion', NULL, NULL, '2025-07-20 08:23:45', '6'),
(137, 'White Lion', 'When The Children Cry', 'dwqdwq', 'dwqdwq', 'dwqdwqwqd', 'dwqdwq', 'fewfewfew', '1753000347919.mp3', 'White Lion', NULL, NULL, '2025-07-20 08:32:28', '6'),
(138, 'White Lion', 'Cry For Freedom', 'fewfew', 'dwqdwq', 'fewfwe', 'dwqdwq', 'fewfewewf', '1753000621430.mp3', 'White Lion', NULL, NULL, '2025-07-20 08:37:01', '6'),
(139, 'White Lion', 'Farewell To You', 'cwfefew', 'ewfewfew', 'dwqdwqwd', 'fewfewf', 'gregregr', '1753003381285.mp3', 'White Lion', NULL, NULL, '2025-07-20 09:23:01', '12'),
(140, 'Dokken', 'Just Got Lucky', 'WL', 'Wait', 'Wait', 'N/A', 'Rock', '1753495607086.mp3', NULL, NULL, NULL, '2025-07-26 02:06:47', '12'),
(141, 'White Lion', 'Lady of the Valley', 'Dokken', 'Lady', 'Lady, Wait', 'N/A', 'Rock, Hard Rock', '1753495732761.mp3', NULL, NULL, NULL, '2025-07-26 02:08:52', '6'),
(142, 'Dokken', 'Into The Fire', 'GNR', 'November Rain', 'Wait, Sweet Child O\' Mine, In My Dreams', 'None', 'Rock, Hard Rock', '1753495873228.mp3', NULL, NULL, NULL, '2025-07-26 02:11:13', '6'),
(143, 'Dokken', 'Unchain The Night', 'Metallica', 'Don\'t Cry', 'Metallica, GNR, Wait', 'None', 'Rock, Hard Rock', '1753496118485.mp3', NULL, NULL, NULL, '2025-07-26 02:15:18', '12'),
(122, 'Dokken', 'Tooth and Nail', 'GNR', 'Pull Me Under', 'Pull Me Under', 'N/A', 'N/A', '1751775313988.mp3', 'Dokken', NULL, NULL, '2025-07-06 04:15:14', NULL),
(123, 'White Lion', 'Wait', 'sample', 'sample', 'fuck you all', 'sample', 'sample', '1751776954664.mp3', 'White Lion', NULL, NULL, '2025-07-06 04:42:34', NULL),
(124, 'Dokken', 'Burning Like A Flame', 'sample', 'sample', 'sample', 'sample', 'sample', '1751777193429.mp3', 'Dokken', NULL, NULL, '2025-07-06 04:46:33', NULL),
(131, 'sample', 'sample', 'sample', 'sample', 'sample', 'sample', 'sample', '1752897166169.mp3', NULL, NULL, NULL, '2025-07-19 03:52:46', NULL),
(132, 'fwefew', 'egerge', 'jtyjtjt', 'uyiluiliu', 'htrrttrh', 'yjttjty', 'uyuyyk', '1752900766027.mp3', NULL, NULL, NULL, '2025-07-19 04:52:46', 'character'),
(133, 'dqwdwd', 'dwqdwq', 'fewfewfew', 'dwqdwq', 'dwqdwq', 'dwqdwd', 'fewfwefew', '1752998278163.mp3', NULL, NULL, NULL, '2025-07-20 07:57:58', NULL),
(134, 'dwqdqw', 'fewfew', 'fewfew', 'dwqdwq', 'dwqwq', 'dwqdwqdqw', 'fewfewfew', '1752999065661.mp3', NULL, NULL, NULL, '2025-07-20 08:11:05', NULL),
(135, 'dwqdqw', 'fewfew', 'dwqdqw', 'fewfew', 'dwqdqw', 'fewfwef', 'dwqdwqd', '1752999586241.mp3', NULL, NULL, NULL, '2025-07-20 08:19:46', NULL),
(136, 'White Lion', 'All You Need is Rock N Roll', 'dwqdwq', 'fewfew', 'fewfew', 'dwqdqw', 'fewfewfe', '1752999825730.mp3', 'White Lion', NULL, NULL, '2025-07-20 08:23:45', '6'),
(137, 'White Lion', 'When The Children Cry', 'dwqdwq', 'dwqdwq', 'dwqdwqwqd', 'dwqdwq', 'fewfewfew', '1753000347919.mp3', 'White Lion', NULL, NULL, '2025-07-20 08:32:28', '6'),
(138, 'White Lion', 'Cry For Freedom', 'fewfew', 'dwqdwq', 'fewfwe', 'dwqdwq', 'fewfewewf', '1753000621430.mp3', 'White Lion', NULL, NULL, '2025-07-20 08:37:01', '6'),
(139, 'White Lion', 'Farewell To You', 'cwfefew', 'ewfewfew', 'dwqdwqwd', 'fewfewf', 'gregregr', '1753003381285.mp3', 'White Lion', NULL, NULL, '2025-07-20 09:23:01', '12'),
(140, 'Dokken', 'Just Got Lucky', 'WL', 'Wait', 'Wait', 'N/A', 'Rock', '1753495607086.mp3', NULL, NULL, NULL, '2025-07-26 02:06:47', '12'),
(141, 'White Lion', 'Lady of the Valley', 'Dokken', 'Lady', 'Lady, Wait', 'N/A', 'Rock, Hard Rock', '1753495732761.mp3', NULL, NULL, NULL, '2025-07-26 02:08:52', '6'),
(142, 'Dokken', 'Into The Fire', 'GNR', 'November Rain', 'Wait, Sweet Child O\' Mine, In My Dreams', 'None', 'Rock, Hard Rock', '1753495873228.mp3', NULL, NULL, NULL, '2025-07-26 02:11:13', '6'),
(143, 'Dokken', 'Unchain The Night', 'Metallica', 'Don\'t Cry', 'Metallica, GNR, Wait', 'None', 'Rock, Hard Rock', '1753496118485.mp3', NULL, NULL, NULL, '2025-07-26 02:15:18', '12');

-- --------------------------------------------------------

--
-- Table structure for table `questions`
--

CREATE TABLE `questions` (
  `id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `multiple_choice` text DEFAULT '0',
  `question_text` text NOT NULL,
  `correct_answer` varchar(255) NOT NULL,
  `wrong_answer` text NOT NULL,
  `tags` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `round_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `questions`
--

INSERT INTO `questions` (`id`, `category_id`, `multiple_choice`, `question_text`, `correct_answer`, `wrong_answer`, `tags`, `created_at`, `round_id`) VALUES
(1, 1, '0', 'Who was president when the Gulf War started?!!!!', 'George W. Bush', '', NULL, '2025-06-28 03:59:33', 1),
(2, 1, '0', 'General Robert E. Lee surrendered in which US state?', 'Virginia', 'California, Washington', NULL, '2025-06-28 03:59:33', 1),
(3, 4, '0', 'What was the first car company to sell a passenger airbag to the public?', 'General Motors', '', NULL, '2025-08-25 07:43:27', 4),
(7, 3, NULL, 'Which country has won the most overall medals in the summer Olympics?', 'United States', '', NULL, '2025-06-28 03:59:33', 3),
(8, 3, NULL, 'Which NFL team won Super Bowl LIII (53) played in 2019?', 'New England Patriots', '', NULL, '2025-06-28 03:59:33', 3),
(9, 3, '[\"Brittney Griner\", \"Lisa Leslie\", \"Tamika Catchings\"]', 'Which WNBA player was the first to dunk twice during a game?', 'Brittney Griner', '', NULL, '2025-06-28 03:59:33', 3),
(10, 4, '0', 'Which element has the atomic number 1?', 'Hydrogen', '', NULL, '2025-06-28 03:59:33', 4),
(12, 4, '[\"FTP\", \"HTTP\", \"SMTP\"]', 'What is the primary protocol used to transfer web pages on the internet?', 'HTTP', '', NULL, '2025-06-28 03:59:33', 4),
(13, 5, '0', 'Who Am I?', 'Julian Edelman', 'sample', 'sample', '2025-06-28 03:59:33', 5),
(14, 5, '0', 'Who Am I?', 'Nick Jonas', '', NULL, '2025-08-25 07:56:23', 5),
(15, 5, '0', 'Who Am I?', 'Harry R. Truman', '', NULL, '2025-08-22 11:32:11', 5),
(19, 7, '0', 'What is the name of the bear in the Jungle Book?', 'Baloo', 'Teddy', 'Book', '2025-06-28 04:03:45', 7),
(20, 7, NULL, 'Sistine Chapel is located on which continent?', 'Europe', '', NULL, '2025-06-28 04:03:45', 7),
(21, 7, '[\"Farmer\", \"Pirate\", \"Warrior\"]', 'What does the Old Norse word \"Viking\" mean?', 'Pirate', '', NULL, '2025-06-28 04:03:45', 7),
(22, 8, '0', 'Random Question 1', 'Tree of Life', 'sample', NULL, '2025-06-28 04:03:57', 8),
(23, 8, '0', 'Random Question 2', 'A Quiet Place', 'sample', 'sample', '2025-06-28 04:03:57', 8),
(24, 8, '0', 'News of the World', 'News of the World', 'sample', NULL, '2025-06-28 04:03:57', 8),
(25, 9, '0', 'Which actress played the role of Erin Brockovich in the movie titled \"Erin Brockovich\"?', 'Julia Roberts', '', NULL, '2025-06-28 04:20:40', 9),
(26, 9, NULL, 'What instrument is used in the Game of Thrones theme song?\r\n', 'Cello', '', NULL, '2025-06-28 04:20:40', 9),
(27, 9, '[\"Boyhood\", \"Birdman\", \"The Three of Life\"]', 'Which 2014 film was notable for being filmed with the same cast over 12 years?', 'Boyhood', '', NULL, '2025-06-28 04:20:40', 9),
(28, 10, '[\"Pac-Man\", \"Space Invaders\", \"Street Fighter\", \"Donkey Kong\"]', 'Name a famous classic arcade game.', '', '', NULL, '2025-06-28 04:20:52', 10),
(29, 11, NULL, 'The most species of Hummingbirds can be found on which continent? \r\n', 'South America', '', NULL, '2025-06-28 04:21:04', 11),
(30, 11, NULL, 'What is the deepest part of the Mariana Trench called? \r\n', 'Challenger Deep', '', NULL, '2025-06-28 04:21:04', 11),
(31, 11, '[\"Benitoite\", \"Musgravite\", \"Painite\"]', 'What is the rarest type of gemstone on Earth?', 'Painite', '', NULL, '2025-06-28 04:21:04', 11),
(35, 13, NULL, 'What volcanic event is believed to have led to the demise of the Minoan civilization?\r\n', 'Thera Eruption', '', NULL, '2025-06-28 04:21:54', 13),
(36, 13, '0', 'Which ancient civilization built the Temple of Karnak?!!!!!!', 'Egyptian', '', NULL, '2025-06-28 04:21:54', 13),
(37, 14, '0', 'Question 12345', 'Sample 1', '', NULL, '2025-06-28 04:22:06', 14),
(38, 14, '0', 'Question 2', 'Sample 2', '', NULL, '2025-06-28 04:22:06', 14),
(39, 14, '0', 'Question 3', 'Sample 3', '', NULL, '2025-06-28 04:22:06', 14),
(43, 13, '[\"1914\", \"1924\", \"1934\"]', 'In German History, what year did  \"The Night of the Long Knives\" happen?', '1934', '1900, 1901, 1905', 'History', '2025-06-30 03:31:30', 13),
(64, 2, NULL, 'What ocean borders Brazil?', 'Atlantic Ocean', 'Indian Ocean; Pacific Ocean', 'Geography', '2025-08-05 03:26:21', 2),
(65, 2, '0', 'What is the capital of Northern Ireland?', 'Belfast!!!!', '', NULL, '2025-08-05 03:28:37', 2),
(66, 2, '[\"Mauna Kea\", \"Mauna Loa\", \"Kilauea\"]', 'What is the name of the volcano in Hawaii that is constantly spewing lava?', 'Kilauea', 'Mayon', 'Geography', '2025-08-05 03:30:32', 2),
(96, 1, '[\"1865\", \"1875\", \"1885\"]', 'What year was Abraham Lincoln assassinated?', '1865', '', NULL, '2025-08-21 07:42:30', 1);

-- --------------------------------------------------------

--
-- Table structure for table `questions_temp`
--

CREATE TABLE `questions_temp` (
  `id` binary(0) DEFAULT NULL,
  `category_id` int(11) NOT NULL,
  `multiple_choice` text DEFAULT '0',
  `question_text` text NOT NULL,
  `correct_answer` varchar(255) NOT NULL,
  `wrong_answer` text NOT NULL,
  `tags` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `questions_temp`
--

INSERT INTO `questions_temp` (`id`, `category_id`, `multiple_choice`, `question_text`, `correct_answer`, `wrong_answer`, `tags`, `created_at`) VALUES
(NULL, 1, '0', 'Who was president during the Korean War?', 'Harry R. Truman', '', NULL, '2025-06-28 03:59:33'),
(NULL, 1, NULL, 'During which event in Washington State was Harry R. Truman likely the first person to die?', 'Eruption of Mount St. Helens', '', NULL, '2025-06-28 03:59:33'),
(NULL, 1, '[\"Enron\", \"Exxon\", \"PG&E\"]', 'Which energy company had the biggest accounting fraud in 2001?', '', '', NULL, '2025-06-28 03:59:33'),
(NULL, 2, NULL, 'What ocean borders Brazil?', '', '', NULL, '2025-06-28 03:59:33'),
(NULL, 2, NULL, 'What is the capital of Northern Ireland?', '', '', NULL, '2025-06-28 03:59:33'),
(NULL, 2, '[\"Mauna Kea\", \"Mauna Loa\", \"Kilauea\"]', 'What is the name of the volcano in Hawaii that is constantly spewing lava?', '', '', NULL, '2025-06-28 03:59:33'),
(NULL, 3, NULL, 'Which country has won the most overall medals in the summer Olympics?', '', '', NULL, '2025-06-28 03:59:33'),
(NULL, 3, NULL, 'Which NFL team won Super Bowl LIII (53) played in 2019?', '', '', NULL, '2025-06-28 03:59:33'),
(NULL, 3, '[\"Brittney Griner\", \"Lisa Leslie\", \"Tamika Catchings\"]', 'Which WNBA player was the first to dunk twice during a game?', '', '', NULL, '2025-06-28 03:59:33'),
(NULL, 4, NULL, 'Which element has the atomic number 1?', '', '', NULL, '2025-06-28 03:59:33'),
(NULL, 4, NULL, 'What was the first car company to sell a passenger airbag to the public?', '', '', NULL, '2025-06-28 03:59:33'),
(NULL, 4, '[\"FTP\", \"HTTP\", \"SMTP\"]', 'What is the primary protocol used to transfer web pages on the internet?', '', '', NULL, '2025-06-28 03:59:33'),
(NULL, 5, '0', 'Who Am I?', 'Julian Edelman', 'sample', 'sample', '2025-06-28 03:59:33'),
(NULL, 5, '0', 'Who Am I?', 'Nick Jonas', '', NULL, '2025-06-28 03:59:33'),
(NULL, 5, '0', 'Who Am I?', 'Harry R. Truman', '', NULL, '2025-06-28 03:59:33'),
(NULL, 6, NULL, '/audio/audio1.mp3', '', '', NULL, '2025-06-28 03:59:52'),
(NULL, 6, NULL, '/audio/audio2.mp3', '', '', NULL, '2025-06-28 03:59:52'),
(NULL, 6, NULL, '/audio/audio3.mp3', '', '', NULL, '2025-06-28 03:59:52'),
(NULL, 7, NULL, 'What is the name of the bear in the Jungle Book?', '', '', NULL, '2025-06-28 04:03:45'),
(NULL, 7, NULL, 'Sistine Chapel is located on which continent?', '', '', NULL, '2025-06-28 04:03:45'),
(NULL, 7, '[\"Farmer\", \"Pirate\", \"Warrior\"]', 'What does the Old Norse word \"Viking\" mean?', '', '', NULL, '2025-06-28 04:03:45'),
(NULL, 8, NULL, 'Joker', '', '', NULL, '2025-06-28 04:03:57'),
(NULL, 8, NULL, 'Magneto', '', '', NULL, '2025-06-28 04:03:57'),
(NULL, 8, NULL, 'Violator', '', '', NULL, '2025-06-28 04:03:57'),
(NULL, 9, NULL, 'Which actress played the role of Erin Brockovich in the movie titled \"Erin Brockovich\"?', '', '', NULL, '2025-06-28 04:20:40'),
(NULL, 9, NULL, 'Who won the first season of \"The Voice\" in 2011?', '', '', NULL, '2025-06-28 04:20:40'),
(NULL, 9, '[\"Ozark\", \"Yellowstone\", \"Succession\"]', 'Which TV show features the character Ruth Langmore?', '', '', NULL, '2025-06-28 04:20:40'),
(NULL, 10, '[\"Pac-Man\", \"Space Invaders\", \"Street Fighter\", \"Donkey Kong\"]', 'Name a famous classic arcade game.', '', '', NULL, '2025-06-28 04:20:52'),
(NULL, 11, NULL, 'Which animal has the best sense of smell in the world?', '', '', NULL, '2025-06-28 04:21:04'),
(NULL, 11, NULL, 'What do penguins use to show their intended partner they want to mate for life?', '', '', NULL, '2025-06-28 04:21:04'),
(NULL, 11, '[\"Iceland\", \"Ireland\", \"Scotland\"]', 'Which country does the Highland cattle come from?', '', '', NULL, '2025-06-28 04:21:04'),
(NULL, 12, '0', 'Usher – “Hey Daddy (Daddys Home)”', 'N/A', '', NULL, '2025-06-28 04:21:42'),
(NULL, 12, NULL, 'Nick Jonas – “Jealous”', '', '', NULL, '2025-06-28 04:21:42'),
(NULL, 12, NULL, 'Creedence Clearwater Revival – “Fortunate Son”', '', '', NULL, '2025-06-28 04:21:42'),
(NULL, 13, NULL, 'Which country saw the 1958 Great Leap Forward?', '', '', NULL, '2025-06-28 04:21:54'),
(NULL, 13, NULL, 'Who led the 1096 \"People\'s crusade\"?', '', '', NULL, '2025-06-28 04:21:54'),
(NULL, 14, '0', 'Question 1', 'Sample 1', '', NULL, '2025-06-28 04:22:06'),
(NULL, 14, '0', 'Question 2', 'Sample 2', '', NULL, '2025-06-28 04:22:06'),
(NULL, 14, '0', 'Question 3', 'Sample 3', '', NULL, '2025-06-28 04:22:06'),
(NULL, 15, '0', '/video/Media1.mp4', 'Sample 1', '', NULL, '2025-06-28 04:22:54'),
(NULL, 15, '0', '/video/Media2.mp4', 'Sample 2', '', NULL, '2025-06-28 04:22:54'),
(NULL, 15, '0', '/video/Media3.mp4', 'Sample 3', '', NULL, '2025-06-28 04:22:54'),
(NULL, 13, '[\"Greece\", \"Hungary\", \"Iceland\"]', 'Which European island nation has the oldest parliament?', '', '', NULL, '2025-06-30 03:31:30'),
(NULL, 1, '0', 'Who was president during the Korean War?', 'Harry R. Truman', '', NULL, '2025-06-28 03:59:33'),
(NULL, 1, NULL, 'During which event in Washington State was Harry R. Truman likely the first person to die?', 'Eruption of Mount St. Helens', '', NULL, '2025-06-28 03:59:33'),
(NULL, 1, '[\"Enron\", \"Exxon\", \"PG&E\"]', 'Which energy company had the biggest accounting fraud in 2001?', '', '', NULL, '2025-06-28 03:59:33'),
(NULL, 2, NULL, 'What ocean borders Brazil?', '', '', NULL, '2025-06-28 03:59:33'),
(NULL, 2, NULL, 'What is the capital of Northern Ireland?', '', '', NULL, '2025-06-28 03:59:33'),
(NULL, 2, '[\"Mauna Kea\", \"Mauna Loa\", \"Kilauea\"]', 'What is the name of the volcano in Hawaii that is constantly spewing lava?', '', '', NULL, '2025-06-28 03:59:33'),
(NULL, 3, NULL, 'Which country has won the most overall medals in the summer Olympics?', '', '', NULL, '2025-06-28 03:59:33'),
(NULL, 3, NULL, 'Which NFL team won Super Bowl LIII (53) played in 2019?', '', '', NULL, '2025-06-28 03:59:33'),
(NULL, 3, '[\"Brittney Griner\", \"Lisa Leslie\", \"Tamika Catchings\"]', 'Which WNBA player was the first to dunk twice during a game?', '', '', NULL, '2025-06-28 03:59:33'),
(NULL, 4, NULL, 'Which element has the atomic number 1?', '', '', NULL, '2025-06-28 03:59:33'),
(NULL, 4, NULL, 'What was the first car company to sell a passenger airbag to the public?', '', '', NULL, '2025-06-28 03:59:33'),
(NULL, 4, '[\"FTP\", \"HTTP\", \"SMTP\"]', 'What is the primary protocol used to transfer web pages on the internet?', '', '', NULL, '2025-06-28 03:59:33'),
(NULL, 5, '0', 'Who Am I?', 'Julian Edelman', 'sample', 'sample', '2025-06-28 03:59:33'),
(NULL, 5, '0', 'Who Am I?', 'Nick Jonas', '', NULL, '2025-06-28 03:59:33'),
(NULL, 5, '0', 'Who Am I?', 'Harry R. Truman', '', NULL, '2025-06-28 03:59:33'),
(NULL, 6, NULL, '/audio/audio1.mp3', '', '', NULL, '2025-06-28 03:59:52'),
(NULL, 6, NULL, '/audio/audio2.mp3', '', '', NULL, '2025-06-28 03:59:52'),
(NULL, 6, NULL, '/audio/audio3.mp3', '', '', NULL, '2025-06-28 03:59:52'),
(NULL, 7, NULL, 'What is the name of the bear in the Jungle Book?', '', '', NULL, '2025-06-28 04:03:45'),
(NULL, 7, NULL, 'Sistine Chapel is located on which continent?', '', '', NULL, '2025-06-28 04:03:45'),
(NULL, 7, '[\"Farmer\", \"Pirate\", \"Warrior\"]', 'What does the Old Norse word \"Viking\" mean?', '', '', NULL, '2025-06-28 04:03:45'),
(NULL, 8, NULL, 'Joker', '', '', NULL, '2025-06-28 04:03:57'),
(NULL, 8, NULL, 'Magneto', '', '', NULL, '2025-06-28 04:03:57'),
(NULL, 8, NULL, 'Violator', '', '', NULL, '2025-06-28 04:03:57'),
(NULL, 9, NULL, 'Which actress played the role of Erin Brockovich in the movie titled \"Erin Brockovich\"?', '', '', NULL, '2025-06-28 04:20:40'),
(NULL, 9, NULL, 'Who won the first season of \"The Voice\" in 2011?', '', '', NULL, '2025-06-28 04:20:40'),
(NULL, 9, '[\"Ozark\", \"Yellowstone\", \"Succession\"]', 'Which TV show features the character Ruth Langmore?', '', '', NULL, '2025-06-28 04:20:40'),
(NULL, 10, '[\"Pac-Man\", \"Space Invaders\", \"Street Fighter\", \"Donkey Kong\"]', 'Name a famous classic arcade game.', '', '', NULL, '2025-06-28 04:20:52'),
(NULL, 11, NULL, 'Which animal has the best sense of smell in the world?', '', '', NULL, '2025-06-28 04:21:04'),
(NULL, 11, NULL, 'What do penguins use to show their intended partner they want to mate for life?', '', '', NULL, '2025-06-28 04:21:04'),
(NULL, 11, '[\"Iceland\", \"Ireland\", \"Scotland\"]', 'Which country does the Highland cattle come from?', '', '', NULL, '2025-06-28 04:21:04'),
(NULL, 12, '0', 'Usher – “Hey Daddy (Daddys Home)”', 'N/A', '', NULL, '2025-06-28 04:21:42'),
(NULL, 12, NULL, 'Nick Jonas – “Jealous”', '', '', NULL, '2025-06-28 04:21:42'),
(NULL, 12, NULL, 'Creedence Clearwater Revival – “Fortunate Son”', '', '', NULL, '2025-06-28 04:21:42'),
(NULL, 13, NULL, 'Which country saw the 1958 Great Leap Forward?', '', '', NULL, '2025-06-28 04:21:54'),
(NULL, 13, NULL, 'Who led the 1096 \"People\'s crusade\"?', '', '', NULL, '2025-06-28 04:21:54'),
(NULL, 14, '0', 'Question 1', 'Sample 1', '', NULL, '2025-06-28 04:22:06'),
(NULL, 14, '0', 'Question 2', 'Sample 2', '', NULL, '2025-06-28 04:22:06'),
(NULL, 14, '0', 'Question 3', 'Sample 3', '', NULL, '2025-06-28 04:22:06'),
(NULL, 15, '0', '/video/Media1.mp4', 'Sample 1', '', NULL, '2025-06-28 04:22:54'),
(NULL, 15, '0', '/video/Media2.mp4', 'Sample 2', '', NULL, '2025-06-28 04:22:54'),
(NULL, 15, '0', '/video/Media3.mp4', 'Sample 3', '', NULL, '2025-06-28 04:22:54'),
(NULL, 13, '[\"Greece\", \"Hungary\", \"Iceland\"]', 'Which European island nation has the oldest parliament?', '', '', NULL, '2025-06-30 03:31:30');

-- --------------------------------------------------------

--
-- Table structure for table `quiz_questions`
--

CREATE TABLE `quiz_questions` (
  `id` int(11) NOT NULL,
  `round_id` char(36) NOT NULL,
  `question_text` text NOT NULL,
  `correct_answer` varchar(255) DEFAULT NULL,
  `wrong_answer` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `quiz_questions`
--

INSERT INTO `quiz_questions` (`id`, `round_id`, `question_text`, `correct_answer`, `wrong_answer`, `created_at`) VALUES
(1, '31', 'Who was president when the Gulf War started?', 'George W. Bush', '', '2025-09-07 19:07:39'),
(2, '31', 'General Robert E. Lee surrendered in which US state?', 'Virginia', 'California, Washington', '2025-09-07 19:07:39'),
(3, '31', 'What year was Abraham Lincoln assassinated?', '1865', '', '2025-09-07 19:07:39'),
(4, '32', 'What ocean borders Brazil?', 'Atlantic Ocean', 'Indian Ocean; Pacific Ocean', '2025-09-07 19:07:39'),
(5, '32', 'What is the capital of Northern Ireland?', 'Belfast!!!!', '', '2025-09-07 19:07:39'),
(6, '32', 'What is the name of the volcano in Hawaii that is constantly spewing lava?', 'Kilauea', 'Mayon', '2025-09-07 19:07:39'),
(7, '33', 'Which country has won the most overall medals in the summer Olympics?', 'United States', '', '2025-09-07 19:07:39'),
(8, '33', 'Which NFL team won Super Bowl LIII (53) played in 2019?', 'New England Patriots', '', '2025-09-07 19:07:39'),
(9, '33', 'Which WNBA player was the first to dunk twice during a game?', 'Brittney Griner', '', '2025-09-07 19:07:39'),
(10, '34', 'What was the first car company to sell a passenger airbag to the public?', 'General Motors', '', '2025-09-07 19:07:39'),
(11, '34', 'Which element has the atomic number 1?', 'Hydrogen', '', '2025-09-07 19:07:39'),
(12, '34', 'What is the primary protocol used to transfer web pages on the internet?', 'HTTP', '', '2025-09-07 19:07:39'),
(13, '35', 'Who Am I?', 'Julian Edelman', 'sample', '2025-09-07 19:07:39'),
(14, '35', 'Who Am I?', 'Nick Jonas', '', '2025-09-07 19:07:39'),
(15, '35', 'Who Am I?', 'Harry R. Truman', '', '2025-09-07 19:07:39'),
(16, '37', 'What is the name of the bear in the Jungle Book?', 'Baloo', 'Teddy', '2025-09-07 19:07:39'),
(17, '37', 'Sistine Chapel is located on which continent?', 'Europe', '', '2025-09-07 19:07:39'),
(18, '37', 'What does the Old Norse word \"Viking\" mean?', 'Pirate', '', '2025-09-07 19:07:39'),
(19, '38', 'Random Question 1', 'Tree of Life', 'sample', '2025-09-07 19:07:39'),
(20, '38', 'Random Question 2', 'A Quiet Place', 'sample', '2025-09-07 19:07:39'),
(21, '38', 'News of the World', 'News of the World', 'sample', '2025-09-07 19:07:39'),
(22, '39', 'Which actress played the role of Erin Brockovich in the movie titled \"Erin Brockovich\"?', 'Julia Roberts', '', '2025-09-07 19:07:39'),
(23, '39', 'What instrument is used in the Game of Thrones theme song?\r\n', 'Cello', '', '2025-09-07 19:07:39'),
(24, '39', 'Which 2014 film was notable for being filmed with the same cast over 12 years?', 'Boyhood', '', '2025-09-07 19:07:39'),
(25, '40', 'Name a famous classic arcade game.', '', '', '2025-09-07 19:07:39'),
(26, '41', 'The most species of Hummingbirds can be found on which continent? \r\n', 'South America', '', '2025-09-07 19:07:39'),
(27, '41', 'What is the deepest part of the Mariana Trench called? \r\n', 'Challenger Deep', '', '2025-09-07 19:07:39'),
(28, '41', 'What is the rarest type of gemstone on Earth?', 'Painite', '', '2025-09-07 19:07:39'),
(29, '43', 'What volcanic event is believed to have led to the demise of the Minoan civilization?\r\n', 'Thera Eruption', '', '2025-09-07 19:07:39'),
(30, '43', 'Which ancient civilization built the Temple of Karnak?!!!!!!', 'Egyptian', '', '2025-09-07 19:07:39'),
(31, '43', 'In German History, what year did  \"The Night of the Long Knives\" happen?', '1934', '1900, 1901, 1905', '2025-09-07 19:07:39'),
(32, '44', 'Question 12345', 'Sample 1', '', '2025-09-07 19:07:39'),
(33, '44', 'Question 2', 'Sample 2', '', '2025-09-07 19:07:39'),
(34, '44', 'Question 3', 'Sample 3', '', '2025-09-07 19:07:39'),
(35, '36', '/uploads/1754990931271.mp3', 'Back In Black', '', '2025-09-07 19:07:39'),
(36, '36', '/uploads/1754991129532.mp3', 'Jeremy', '', '2025-09-07 19:07:39'),
(37, '36', '/uploads/1754991412498.mp3', 'Somewhere With You', '', '2025-09-07 19:07:39'),
(38, '42', '/uploads/1754991887640.m4a', 'Wish You Were Here', '', '2025-09-07 19:07:39'),
(39, '42', '/uploads/1754992183449.m4a', 'Limelight', '', '2025-09-07 19:07:39'),
(40, '42', '/uploads/1754992363847.m4a', 'We\'re An American Band', '', '2025-09-07 19:07:39'),
(41, '45', '/uploads/Media1.mp4', 'Zootopia', '', '2025-09-07 19:07:39'),
(42, '45', '/uploads/Media2.mp4', 'Boy Erased', '', '2025-09-07 19:07:39'),
(43, '45', '/uploads/Media3.mp4', '13 Going On 30', '', '2025-09-07 19:07:39'),
(44, '121', 'Who was president when the Gulf War started?', 'George W. Bush', '', '2025-09-07 19:21:25'),
(45, '121', 'General Robert E. Lee surrendered in which US state?', 'Virginia', 'California, Washington', '2025-09-07 19:21:25'),
(46, '121', 'What year was Abraham Lincoln assassinated?', '1865', '', '2025-09-07 19:21:25'),
(47, '122', 'What ocean borders Brazil?', 'Atlantic Ocean', 'Indian Ocean; Pacific Ocean', '2025-09-07 19:21:25'),
(48, '122', 'What is the capital of Northern Ireland?', 'Belfast!!!!', '', '2025-09-07 19:21:25'),
(49, '122', 'What is the name of the volcano in Hawaii that is constantly spewing lava?', 'Kilauea', 'Mayon', '2025-09-07 19:21:25'),
(50, '123', 'Which country has won the most overall medals in the summer Olympics?', 'United States', '', '2025-09-07 19:21:25'),
(51, '123', 'Which NFL team won Super Bowl LIII (53) played in 2019?', 'New England Patriots', '', '2025-09-07 19:21:25'),
(52, '123', 'Which WNBA player was the first to dunk twice during a game?', 'Brittney Griner', '', '2025-09-07 19:21:25'),
(53, '124', 'What was the first car company to sell a passenger airbag to the public?', 'General Motors', '', '2025-09-07 19:21:25'),
(54, '124', 'Which element has the atomic number 1?', 'Hydrogen', '', '2025-09-07 19:21:25'),
(55, '124', 'What is the primary protocol used to transfer web pages on the internet?', 'HTTP', '', '2025-09-07 19:21:25'),
(56, '125', 'Who Am I?', 'Julian Edelman', 'sample', '2025-09-07 19:21:25'),
(57, '125', 'Who Am I?', 'Nick Jonas', '', '2025-09-07 19:21:25'),
(58, '125', 'Who Am I?', 'Harry R. Truman', '', '2025-09-07 19:21:25'),
(59, '127', 'What is the name of the bear in the Jungle Book?', 'Baloo', 'Teddy', '2025-09-07 19:21:25'),
(60, '127', 'Sistine Chapel is located on which continent?', 'Europe', '', '2025-09-07 19:21:25'),
(61, '127', 'What does the Old Norse word \"Viking\" mean?', 'Pirate', '', '2025-09-07 19:21:25'),
(62, '128', 'Random Question 1', 'Tree of Life', 'sample', '2025-09-07 19:21:25'),
(63, '128', 'Random Question 2', 'A Quiet Place', 'sample', '2025-09-07 19:21:25'),
(64, '128', 'News of the World', 'News of the World', 'sample', '2025-09-07 19:21:25'),
(65, '129', 'Which actress played the role of Erin Brockovich in the movie titled \"Erin Brockovich\"?', 'Julia Roberts', '', '2025-09-07 19:21:25'),
(66, '129', 'What instrument is used in the Game of Thrones theme song?\r\n', 'Cello', '', '2025-09-07 19:21:25'),
(67, '129', 'Which 2014 film was notable for being filmed with the same cast over 12 years?', 'Boyhood', '', '2025-09-07 19:21:25'),
(68, '130', 'Name a famous classic arcade game.', '', '', '2025-09-07 19:21:25'),
(69, '131', 'The most species of Hummingbirds can be found on which continent? \r\n', 'South America', '', '2025-09-07 19:21:25'),
(70, '131', 'What is the deepest part of the Mariana Trench called? \r\n', 'Challenger Deep', '', '2025-09-07 19:21:25'),
(71, '131', 'What is the rarest type of gemstone on Earth?', 'Painite', '', '2025-09-07 19:21:25'),
(72, '133', 'What volcanic event is believed to have led to the demise of the Minoan civilization?\r\n', 'Thera Eruption', '', '2025-09-07 19:21:25'),
(73, '133', 'Which ancient civilization built the Temple of Karnak?!!!!!!', 'Egyptian', '', '2025-09-07 19:21:25'),
(74, '133', 'In German History, what year did  \"The Night of the Long Knives\" happen?', '1934', '1900, 1901, 1905', '2025-09-07 19:21:25'),
(75, '134', 'Question 12345', 'Sample 1', '', '2025-09-07 19:21:25'),
(76, '134', 'Question 2', 'Sample 2', '', '2025-09-07 19:21:25'),
(77, '134', 'Question 3', 'Sample 3', '', '2025-09-07 19:21:25'),
(78, '126', '/uploads/1754990931271.mp3', 'Back In Black', '', '2025-09-07 19:21:25'),
(79, '126', '/uploads/1754991129532.mp3', 'Jeremy', '', '2025-09-07 19:21:25'),
(80, '126', '/uploads/1754991412498.mp3', 'Somewhere With You', '', '2025-09-07 19:21:25'),
(81, '132', '/uploads/1754991887640.m4a', 'Wish You Were Here', '', '2025-09-07 19:21:25'),
(82, '132', '/uploads/1754992183449.m4a', 'Limelight', '', '2025-09-07 19:21:25'),
(83, '132', '/uploads/1754992363847.m4a', 'We\'re An American Band', '', '2025-09-07 19:21:25'),
(84, '135', '/uploads/Media1.mp4', 'Zootopia', '', '2025-09-07 19:21:25'),
(85, '135', '/uploads/Media2.mp4', 'Boy Erased', '', '2025-09-07 19:21:25'),
(86, '135', '/uploads/Media3.mp4', '13 Going On 30', '', '2025-09-07 19:21:25'),
(87, '166', 'Who was president when the Gulf War started?', 'George W. Bush', '', '2025-09-07 19:22:48'),
(88, '166', 'General Robert E. Lee surrendered in which US state?', 'Virginia', 'California, Washington', '2025-09-07 19:22:48'),
(89, '166', 'What year was Abraham Lincoln assassinated?', '1865', '', '2025-09-07 19:22:48'),
(90, '167', 'What ocean borders Brazil?', 'Atlantic Ocean', 'Indian Ocean; Pacific Ocean', '2025-09-07 19:22:48'),
(91, '167', 'What is the capital of Northern Ireland?', 'Belfast!!!!', '', '2025-09-07 19:22:48'),
(92, '167', 'What is the name of the volcano in Hawaii that is constantly spewing lava?', 'Kilauea', 'Mayon', '2025-09-07 19:22:48'),
(93, '168', 'Which country has won the most overall medals in the summer Olympics?', 'United States', '', '2025-09-07 19:22:48'),
(94, '168', 'Which NFL team won Super Bowl LIII (53) played in 2019?', 'New England Patriots', '', '2025-09-07 19:22:48'),
(95, '168', 'Which WNBA player was the first to dunk twice during a game?', 'Brittney Griner', '', '2025-09-07 19:22:48'),
(96, '169', 'What was the first car company to sell a passenger airbag to the public?', 'General Motors', '', '2025-09-07 19:22:48'),
(97, '169', 'Which element has the atomic number 1?', 'Hydrogen', '', '2025-09-07 19:22:48'),
(98, '169', 'What is the primary protocol used to transfer web pages on the internet?', 'HTTP', '', '2025-09-07 19:22:48'),
(99, '170', 'Who Am I?', 'Julian Edelman', 'sample', '2025-09-07 19:22:48'),
(100, '170', 'Who Am I?', 'Nick Jonas', '', '2025-09-07 19:22:48'),
(101, '170', 'Who Am I?', 'Harry R. Truman', '', '2025-09-07 19:22:48'),
(102, '172', 'What is the name of the bear in the Jungle Book?', 'Baloo', 'Teddy', '2025-09-07 19:22:48'),
(103, '172', 'Sistine Chapel is located on which continent?', 'Europe', '', '2025-09-07 19:22:48'),
(104, '172', 'What does the Old Norse word \"Viking\" mean?', 'Pirate', '', '2025-09-07 19:22:48'),
(105, '173', 'Random Question 1', 'Tree of Life', 'sample', '2025-09-07 19:22:48'),
(106, '173', 'Random Question 2', 'A Quiet Place', 'sample', '2025-09-07 19:22:48'),
(107, '173', 'News of the World', 'News of the World', 'sample', '2025-09-07 19:22:48'),
(108, '174', 'Which actress played the role of Erin Brockovich in the movie titled \"Erin Brockovich\"?', 'Julia Roberts', '', '2025-09-07 19:22:48'),
(109, '174', 'What instrument is used in the Game of Thrones theme song?\r\n', 'Cello', '', '2025-09-07 19:22:48'),
(110, '174', 'Which 2014 film was notable for being filmed with the same cast over 12 years?', 'Boyhood', '', '2025-09-07 19:22:48'),
(111, '175', 'Name a famous classic arcade game.', '', '', '2025-09-07 19:22:48'),
(112, '176', 'The most species of Hummingbirds can be found on which continent? \r\n', 'South America', '', '2025-09-07 19:22:48'),
(113, '176', 'What is the deepest part of the Mariana Trench called? \r\n', 'Challenger Deep', '', '2025-09-07 19:22:48'),
(114, '176', 'What is the rarest type of gemstone on Earth?', 'Painite', '', '2025-09-07 19:22:48'),
(115, '178', 'What volcanic event is believed to have led to the demise of the Minoan civilization?\r\n', 'Thera Eruption', '', '2025-09-07 19:22:48'),
(116, '178', 'Which ancient civilization built the Temple of Karnak?!!!!!!', 'Egyptian', '', '2025-09-07 19:22:48'),
(117, '178', 'In German History, what year did  \"The Night of the Long Knives\" happen?', '1934', '1900, 1901, 1905', '2025-09-07 19:22:48'),
(118, '179', 'Question 12345', 'Sample 1', '', '2025-09-07 19:22:48'),
(119, '179', 'Question 2', 'Sample 2', '', '2025-09-07 19:22:48'),
(120, '179', 'Question 3', 'Sample 3', '', '2025-09-07 19:22:48'),
(121, '171', '/uploads/1754990931271.mp3', 'Back In Black', '', '2025-09-07 19:22:48'),
(122, '171', '/uploads/1754991129532.mp3', 'Jeremy', '', '2025-09-07 19:22:48'),
(123, '171', '/uploads/1754991412498.mp3', 'Somewhere With You', '', '2025-09-07 19:22:48'),
(124, '177', '/uploads/1754991887640.m4a', 'Wish You Were Here', '', '2025-09-07 19:22:48'),
(125, '177', '/uploads/1754992183449.m4a', 'Limelight', '', '2025-09-07 19:22:48'),
(126, '177', '/uploads/1754992363847.m4a', 'We\'re An American Band', '', '2025-09-07 19:22:48'),
(127, '180', '/uploads/Media1.mp4', 'Zootopia', '', '2025-09-07 19:22:48'),
(128, '180', '/uploads/Media2.mp4', 'Boy Erased', '', '2025-09-07 19:22:48'),
(129, '180', '/uploads/Media3.mp4', '13 Going On 30', '', '2025-09-07 19:22:48'),
(130, '211', 'Who was president when the Gulf War started?', 'George W. Bush', '', '2025-09-07 19:30:26'),
(131, '211', 'General Robert E. Lee surrendered in which US state?', 'Virginia', 'California, Washington', '2025-09-07 19:30:26'),
(132, '211', 'What year was Abraham Lincoln assassinated?', '1865', '', '2025-09-07 19:30:26'),
(133, '212', 'What ocean borders Brazil?', 'Atlantic Ocean', 'Indian Ocean; Pacific Ocean', '2025-09-07 19:30:26'),
(134, '212', 'What is the capital of Northern Ireland?', 'Belfast!!!!', '', '2025-09-07 19:30:26'),
(135, '212', 'What is the name of the volcano in Hawaii that is constantly spewing lava?', 'Kilauea', 'Mayon', '2025-09-07 19:30:26'),
(136, '213', 'Which country has won the most overall medals in the summer Olympics?', 'United States', '', '2025-09-07 19:30:26'),
(137, '213', 'Which NFL team won Super Bowl LIII (53) played in 2019?', 'New England Patriots', '', '2025-09-07 19:30:26'),
(138, '213', 'Which WNBA player was the first to dunk twice during a game?', 'Brittney Griner', '', '2025-09-07 19:30:26'),
(139, '214', 'What was the first car company to sell a passenger airbag to the public?', 'General Motors', '', '2025-09-07 19:30:26'),
(140, '214', 'Which element has the atomic number 1?', 'Hydrogen', '', '2025-09-07 19:30:26'),
(141, '214', 'What is the primary protocol used to transfer web pages on the internet?', 'HTTP', '', '2025-09-07 19:30:26'),
(142, '215', 'Who Am I?', 'Julian Edelman', 'sample', '2025-09-07 19:30:26'),
(143, '215', 'Who Am I?', 'Nick Jonas', '', '2025-09-07 19:30:26'),
(144, '215', 'Who Am I?', 'Harry R. Truman', '', '2025-09-07 19:30:26'),
(145, '217', 'What is the name of the bear in the Jungle Book?', 'Baloo', 'Teddy', '2025-09-07 19:30:26'),
(146, '217', 'Sistine Chapel is located on which continent?', 'Europe', '', '2025-09-07 19:30:26'),
(147, '217', 'What does the Old Norse word \"Viking\" mean?', 'Pirate', '', '2025-09-07 19:30:26'),
(148, '218', 'Random Question 1', 'Tree of Life', 'sample', '2025-09-07 19:30:26'),
(149, '218', 'Random Question 2', 'A Quiet Place', 'sample', '2025-09-07 19:30:26'),
(150, '218', 'News of the World', 'News of the World', 'sample', '2025-09-07 19:30:26'),
(151, '219', 'Which actress played the role of Erin Brockovich in the movie titled \"Erin Brockovich\"?', 'Julia Roberts', '', '2025-09-07 19:30:26'),
(152, '219', 'What instrument is used in the Game of Thrones theme song?\r\n', 'Cello', '', '2025-09-07 19:30:26'),
(153, '219', 'Which 2014 film was notable for being filmed with the same cast over 12 years?', 'Boyhood', '', '2025-09-07 19:30:26'),
(154, '220', 'Name a famous classic arcade game.', '', '', '2025-09-07 19:30:26'),
(155, '221', 'The most species of Hummingbirds can be found on which continent? \r\n', 'South America', '', '2025-09-07 19:30:26'),
(156, '221', 'What is the deepest part of the Mariana Trench called? \r\n', 'Challenger Deep', '', '2025-09-07 19:30:26'),
(157, '221', 'What is the rarest type of gemstone on Earth?', 'Painite', '', '2025-09-07 19:30:26'),
(158, '223', 'What volcanic event is believed to have led to the demise of the Minoan civilization?\r\n', 'Thera Eruption', '', '2025-09-07 19:30:26'),
(159, '223', 'Which ancient civilization built the Temple of Karnak?!!!!!!', 'Egyptian', '', '2025-09-07 19:30:26'),
(160, '223', 'In German History, what year did  \"The Night of the Long Knives\" happen?', '1934', '1900, 1901, 1905', '2025-09-07 19:30:26'),
(161, '224', 'Question 12345', 'Sample 1', '', '2025-09-07 19:30:26'),
(162, '224', 'Question 2', 'Sample 2', '', '2025-09-07 19:30:26'),
(163, '224', 'Question 3', 'Sample 3', '', '2025-09-07 19:30:26'),
(164, '216', '/uploads/1754990931271.mp3', 'Back In Black', '', '2025-09-07 19:30:26'),
(165, '216', '/uploads/1754991129532.mp3', 'Jeremy', '', '2025-09-07 19:30:26'),
(166, '216', '/uploads/1754991412498.mp3', 'Somewhere With You', '', '2025-09-07 19:30:26'),
(167, '222', '/uploads/1754991887640.m4a', 'Wish You Were Here', '', '2025-09-07 19:30:26'),
(168, '222', '/uploads/1754992183449.m4a', 'Limelight', '', '2025-09-07 19:30:26'),
(169, '222', '/uploads/1754992363847.m4a', 'We\'re An American Band', '', '2025-09-07 19:30:26'),
(170, '225', '/uploads/Media1.mp4', 'Zootopia', '', '2025-09-07 19:30:26'),
(171, '225', '/uploads/Media2.mp4', 'Boy Erased', '', '2025-09-07 19:30:26'),
(172, '225', '/uploads/Media3.mp4', '13 Going On 30', '', '2025-09-07 19:30:26'),
(174, '241', 'Who was president when the Gulf War started?', 'George W. Bush', '', '2025-09-08 10:00:19'),
(175, '241', 'General Robert E. Lee surrendered in which US state?', 'Virginia', 'California, Washington', '2025-09-08 10:00:19'),
(176, '241', 'What year was Abraham Lincoln assassinated?', '1865', '', '2025-09-08 10:00:19'),
(177, '242', 'What ocean borders Brazil?', 'Atlantic Ocean', 'Indian Ocean; Pacific Ocean', '2025-09-08 10:00:19'),
(178, '242', 'What is the capital of Northern Ireland?', 'Belfast!!!!', '', '2025-09-08 10:00:19'),
(179, '242', 'What is the name of the volcano in Hawaii that is constantly spewing lava?', 'Kilauea', 'Mayon', '2025-09-08 10:00:19'),
(180, '243', 'Which country has won the most overall medals in the summer Olympics?', 'United States', '', '2025-09-08 10:00:19'),
(181, '243', 'Which NFL team won Super Bowl LIII (53) played in 2019?', 'New England Patriots', '', '2025-09-08 10:00:19'),
(182, '243', 'Which WNBA player was the first to dunk twice during a game?', 'Brittney Griner', '', '2025-09-08 10:00:19'),
(183, '244', 'What was the first car company to sell a passenger airbag to the public?', 'General Motors', '', '2025-09-08 10:00:19'),
(184, '244', 'Which element has the atomic number 1?', 'Hydrogen', '', '2025-09-08 10:00:19'),
(185, '244', 'What is the primary protocol used to transfer web pages on the internet?', 'HTTP', '', '2025-09-08 10:00:19'),
(186, '245', 'Who Am I?', 'Julian Edelman', 'sample', '2025-09-08 10:00:19'),
(187, '245', 'Who Am I?', 'Nick Jonas', '', '2025-09-08 10:00:19'),
(188, '245', 'Who Am I?', 'Harry R. Truman', '', '2025-09-08 10:00:19'),
(189, '247', 'What is the name of the bear in the Jungle Book?', 'Baloo', 'Teddy', '2025-09-08 10:00:19'),
(190, '247', 'Sistine Chapel is located on which continent?', 'Europe', '', '2025-09-08 10:00:19'),
(191, '247', 'What does the Old Norse word \"Viking\" mean?', 'Pirate', '', '2025-09-08 10:00:19'),
(192, '248', 'Random Question 1', 'Tree of Life', 'sample', '2025-09-08 10:00:19'),
(193, '248', 'Random Question 2', 'A Quiet Place', 'sample', '2025-09-08 10:00:19'),
(194, '248', 'News of the World', 'News of the World', 'sample', '2025-09-08 10:00:19'),
(195, '249', 'Which actress played the role of Erin Brockovich in the movie titled \"Erin Brockovich\"?', 'Julia Roberts', '', '2025-09-08 10:00:19'),
(196, '249', 'What instrument is used in the Game of Thrones theme song?\r\n', 'Cello', '', '2025-09-08 10:00:19'),
(197, '249', 'Which 2014 film was notable for being filmed with the same cast over 12 years?', 'Boyhood', '', '2025-09-08 10:00:19'),
(198, '250', 'Name a famous classic arcade game.', '', '', '2025-09-08 10:00:19'),
(199, '251', 'The most species of Hummingbirds can be found on which continent? \r\n', 'South America', '', '2025-09-08 10:00:19'),
(200, '251', 'What is the deepest part of the Mariana Trench called? \r\n', 'Challenger Deep', '', '2025-09-08 10:00:19'),
(201, '251', 'What is the rarest type of gemstone on Earth?', 'Painite', '', '2025-09-08 10:00:19'),
(202, '253', 'What volcanic event is believed to have led to the demise of the Minoan civilization?\r\n', 'Thera Eruption', '', '2025-09-08 10:00:19'),
(203, '253', 'Which ancient civilization built the Temple of Karnak?!!!!!!', 'Egyptian', '', '2025-09-08 10:00:19'),
(204, '253', 'In German History, what year did  \"The Night of the Long Knives\" happen?', '1934', '1900, 1901, 1905', '2025-09-08 10:00:19'),
(205, '254', 'Question 12345', 'Sample 1', '', '2025-09-08 10:00:19'),
(206, '254', 'Question 2', 'Sample 2', '', '2025-09-08 10:00:19'),
(207, '254', 'Question 3', 'Sample 3', '', '2025-09-08 10:00:19'),
(208, '246', '/uploads/1754990931271.mp3', 'Back In Black', '', '2025-09-08 10:00:19'),
(209, '246', '/uploads/1754991129532.mp3', 'Jeremy', '', '2025-09-08 10:00:19'),
(210, '246', '/uploads/1754991412498.mp3', 'Somewhere With You', '', '2025-09-08 10:00:19'),
(211, '252', '/uploads/1754991887640.m4a', 'Wish You Were Here', '', '2025-09-08 10:00:19'),
(212, '252', '/uploads/1754992183449.m4a', 'Limelight', '', '2025-09-08 10:00:19'),
(213, '252', '/uploads/1754992363847.m4a', 'We\'re An American Band', '', '2025-09-08 10:00:19'),
(214, '255', '/uploads/Media1.mp4', 'Zootopia', '', '2025-09-08 10:00:19'),
(215, '255', '/uploads/Media2.mp4', 'Boy Erased', '', '2025-09-08 10:00:19'),
(216, '255', '/uploads/Media3.mp4', '13 Going On 30', '', '2025-09-08 10:00:19'),
(217, '271', 'Who was president when the Gulf War started?', 'George W. Bush', '', '2025-09-08 10:06:55'),
(218, '271', 'General Robert E. Lee surrendered in which US state?', 'Virginia', 'California, Washington', '2025-09-08 10:06:55'),
(219, '271', 'What year was Abraham Lincoln assassinated?', '1865', '', '2025-09-08 10:06:55'),
(220, '272', 'What ocean borders Brazil?', 'Atlantic Ocean', 'Indian Ocean; Pacific Ocean', '2025-09-08 10:06:55'),
(221, '272', 'What is the capital of Northern Ireland?', 'Belfast!!!!', '', '2025-09-08 10:06:55'),
(222, '272', 'What is the name of the volcano in Hawaii that is constantly spewing lava?', 'Kilauea', 'Mayon', '2025-09-08 10:06:55'),
(223, '273', 'Which country has won the most overall medals in the summer Olympics?', 'United States', '', '2025-09-08 10:06:55'),
(224, '273', 'Which NFL team won Super Bowl LIII (53) played in 2019?', 'New England Patriots', '', '2025-09-08 10:06:55'),
(225, '273', 'Which WNBA player was the first to dunk twice during a game?', 'Brittney Griner', '', '2025-09-08 10:06:55'),
(226, '274', 'What was the first car company to sell a passenger airbag to the public?', 'General Motors', '', '2025-09-08 10:06:55'),
(227, '274', 'Which element has the atomic number 1?', 'Hydrogen', '', '2025-09-08 10:06:55'),
(228, '274', 'What is the primary protocol used to transfer web pages on the internet?', 'HTTP', '', '2025-09-08 10:06:55'),
(229, '275', 'Who Am I?', 'Julian Edelman', 'sample', '2025-09-08 10:06:55'),
(230, '275', 'Who Am I?', 'Nick Jonas', '', '2025-09-08 10:06:55'),
(231, '275', 'Who Am I?', 'Harry R. Truman', '', '2025-09-08 10:06:55'),
(232, '277', 'What is the name of the bear in the Jungle Book?', 'Baloo', 'Teddy', '2025-09-08 10:06:55'),
(233, '277', 'Sistine Chapel is located on which continent?', 'Europe', '', '2025-09-08 10:06:55'),
(234, '277', 'What does the Old Norse word \"Viking\" mean?', 'Pirate', '', '2025-09-08 10:06:55'),
(235, '278', 'Random Question 1', 'Tree of Life', 'sample', '2025-09-08 10:06:55'),
(236, '278', 'Random Question 2', 'A Quiet Place', 'sample', '2025-09-08 10:06:55'),
(237, '278', 'News of the World', 'News of the World', 'sample', '2025-09-08 10:06:55'),
(238, '279', 'Which actress played the role of Erin Brockovich in the movie titled \"Erin Brockovich\"?', 'Julia Roberts', '', '2025-09-08 10:06:55'),
(239, '279', 'What instrument is used in the Game of Thrones theme song?\r\n', 'Cello', '', '2025-09-08 10:06:55'),
(240, '279', 'Which 2014 film was notable for being filmed with the same cast over 12 years?', 'Boyhood', '', '2025-09-08 10:06:55'),
(241, '280', 'Name a famous classic arcade game.', '', '', '2025-09-08 10:06:55'),
(242, '281', 'The most species of Hummingbirds can be found on which continent? \r\n', 'South America', '', '2025-09-08 10:06:55'),
(243, '281', 'What is the deepest part of the Mariana Trench called? \r\n', 'Challenger Deep', '', '2025-09-08 10:06:55'),
(244, '281', 'What is the rarest type of gemstone on Earth?', 'Painite', '', '2025-09-08 10:06:55'),
(245, '283', 'What volcanic event is believed to have led to the demise of the Minoan civilization?\r\n', 'Thera Eruption', '', '2025-09-08 10:06:55'),
(246, '283', 'Which ancient civilization built the Temple of Karnak?!!!!!!', 'Egyptian', '', '2025-09-08 10:06:55'),
(247, '283', 'In German History, what year did  \"The Night of the Long Knives\" happen?', '1934', '1900, 1901, 1905', '2025-09-08 10:06:55'),
(248, '284', 'Question 12345', 'Sample 1', '', '2025-09-08 10:06:55'),
(249, '284', 'Question 2', 'Sample 2', '', '2025-09-08 10:06:55'),
(250, '284', 'Question 3', 'Sample 3', '', '2025-09-08 10:06:55'),
(251, '276', '/uploads/1754990931271.mp3', 'Back In Black', '', '2025-09-08 10:06:55'),
(252, '276', '/uploads/1754991129532.mp3', 'Jeremy', '', '2025-09-08 10:06:55'),
(253, '276', '/uploads/1754991412498.mp3', 'Somewhere With You', '', '2025-09-08 10:06:55'),
(254, '282', '/uploads/1754991887640.m4a', 'Wish You Were Here', '', '2025-09-08 10:06:55'),
(255, '282', '/uploads/1754992183449.m4a', 'Limelight', '', '2025-09-08 10:06:55'),
(256, '282', '/uploads/1754992363847.m4a', 'We\'re An American Band', '', '2025-09-08 10:06:55'),
(257, '285', '/uploads/Media1.mp4', 'Zootopia', '', '2025-09-08 10:06:55'),
(258, '285', '/uploads/Media2.mp4', 'Boy Erased', '', '2025-09-08 10:06:55'),
(259, '285', '/uploads/Media3.mp4', '13 Going On 30', '', '2025-09-08 10:06:55'),
(260, '301', 'Who was president when the Gulf War started?', 'George W. Bush', '', '2025-09-08 10:27:46'),
(261, '301', 'General Robert E. Lee surrendered in which US state?', 'Virginia', 'California, Washington', '2025-09-08 10:27:46'),
(262, '301', 'What year was Abraham Lincoln assassinated?', '1865', '', '2025-09-08 10:27:46'),
(263, '302', 'What ocean borders Brazil?', 'Atlantic Ocean', 'Indian Ocean; Pacific Ocean', '2025-09-08 10:27:46'),
(264, '302', 'What is the capital of Northern Ireland?', 'Belfast!!!!', '', '2025-09-08 10:27:46'),
(265, '302', 'What is the name of the volcano in Hawaii that is constantly spewing lava?', 'Kilauea', 'Mayon', '2025-09-08 10:27:46'),
(266, '303', 'Which country has won the most overall medals in the summer Olympics?', 'United States', '', '2025-09-08 10:27:46'),
(267, '303', 'Which NFL team won Super Bowl LIII (53) played in 2019?', 'New England Patriots', '', '2025-09-08 10:27:46'),
(268, '303', 'Which WNBA player was the first to dunk twice during a game?', 'Brittney Griner', '', '2025-09-08 10:27:46'),
(269, '304', 'What was the first car company to sell a passenger airbag to the public?', 'General Motors', '', '2025-09-08 10:27:46'),
(270, '304', 'Which element has the atomic number 1?', 'Hydrogen', '', '2025-09-08 10:27:46'),
(271, '304', 'What is the primary protocol used to transfer web pages on the internet?', 'HTTP', '', '2025-09-08 10:27:46'),
(272, '305', 'Who Am I?', 'Julian Edelman', 'sample', '2025-09-08 10:27:46'),
(273, '305', 'Who Am I?', 'Nick Jonas', '', '2025-09-08 10:27:46'),
(274, '305', 'Who Am I?', 'Harry R. Truman', '', '2025-09-08 10:27:46'),
(275, '307', 'What is the name of the bear in the Jungle Book?', 'Baloo', 'Teddy', '2025-09-08 10:27:46'),
(276, '307', 'Sistine Chapel is located on which continent?', 'Europe', '', '2025-09-08 10:27:46'),
(277, '307', 'What does the Old Norse word \"Viking\" mean?', 'Pirate', '', '2025-09-08 10:27:46'),
(278, '308', 'Random Question 1', 'Tree of Life', 'sample', '2025-09-08 10:27:46'),
(279, '308', 'Random Question 2', 'A Quiet Place', 'sample', '2025-09-08 10:27:46'),
(280, '308', 'News of the World', 'News of the World', 'sample', '2025-09-08 10:27:46'),
(281, '309', 'Which actress played the role of Erin Brockovich in the movie titled \"Erin Brockovich\"?', 'Julia Roberts', '', '2025-09-08 10:27:46'),
(282, '309', 'What instrument is used in the Game of Thrones theme song?\r\n', 'Cello', '', '2025-09-08 10:27:46'),
(283, '309', 'Which 2014 film was notable for being filmed with the same cast over 12 years?', 'Boyhood', '', '2025-09-08 10:27:46'),
(284, '310', 'Name a famous classic arcade game.', '', '', '2025-09-08 10:27:46'),
(285, '311', 'The most species of Hummingbirds can be found on which continent? \r\n', 'South America', '', '2025-09-08 10:27:46'),
(286, '311', 'What is the deepest part of the Mariana Trench called? \r\n', 'Challenger Deep', '', '2025-09-08 10:27:46'),
(287, '311', 'What is the rarest type of gemstone on Earth?', 'Painite', '', '2025-09-08 10:27:46'),
(288, '313', 'What volcanic event is believed to have led to the demise of the Minoan civilization?\r\n', 'Thera Eruption', '', '2025-09-08 10:27:46'),
(289, '313', 'Which ancient civilization built the Temple of Karnak?!!!!!!', 'Egyptian', '', '2025-09-08 10:27:46'),
(290, '313', 'In German History, what year did  \"The Night of the Long Knives\" happen?', '1934', '1900, 1901, 1905', '2025-09-08 10:27:46'),
(291, '314', 'Question 12345', 'Sample 1', '', '2025-09-08 10:27:46'),
(292, '314', 'Question 2', 'Sample 2', '', '2025-09-08 10:27:46'),
(293, '314', 'Question 3', 'Sample 3', '', '2025-09-08 10:27:46'),
(294, '306', '/uploads/1754990931271.mp3', 'Back In Black', '', '2025-09-08 10:27:46'),
(295, '306', '/uploads/1754991129532.mp3', 'Jeremy', '', '2025-09-08 10:27:46'),
(296, '306', '/uploads/1754991412498.mp3', 'Somewhere With You', '', '2025-09-08 10:27:46'),
(297, '312', '/uploads/1754991887640.m4a', 'Wish You Were Here', '', '2025-09-08 10:27:46'),
(298, '312', '/uploads/1754992183449.m4a', 'Limelight', '', '2025-09-08 10:27:46'),
(299, '312', '/uploads/1754992363847.m4a', 'We\'re An American Band', '', '2025-09-08 10:27:46'),
(300, '315', '/uploads/Media1.mp4', 'Zootopia', '', '2025-09-08 10:27:46'),
(301, '315', '/uploads/Media2.mp4', 'Boy Erased', '', '2025-09-08 10:27:46'),
(302, '315', '/uploads/Media3.mp4', '13 Going On 30', '', '2025-09-08 10:27:46'),
(303, '331', 'Who was president when the Gulf War started?', 'George W. Bush', NULL, '2025-09-08 10:30:50'),
(304, '331', 'General Robert E. Lee surrendered in which US state?', 'Virginia', 'California, Washington', '2025-09-08 10:30:50'),
(305, '331', 'What year was Abraham Lincoln assassinated?', '1865', '', '2025-09-08 10:30:50'),
(306, '332', 'What ocean borders Brazil?', 'Atlantic Ocean', 'Indian Ocean; Pacific Ocean', '2025-09-08 10:30:50'),
(307, '332', 'What is the capital of Northern Ireland?', 'Belfast!!!!', '', '2025-09-08 10:30:50'),
(308, '332', 'What is the name of the volcano in Hawaii that is constantly spewing lava?', 'Kilauea', 'Mayon', '2025-09-08 10:30:50'),
(309, '333', 'Which country has won the most overall medals in the summer Olympics?', 'United States', '', '2025-09-08 10:30:50'),
(310, '333', 'Which NFL team won Super Bowl LIII (53) played in 2019?', 'New England Patriots', '', '2025-09-08 10:30:50'),
(311, '333', 'Which WNBA player was the first to dunk twice during a game?', 'Brittney Griner', '', '2025-09-08 10:30:50'),
(312, '334', 'What was the first car company to sell a passenger airbag to the public?', 'General Motors', '', '2025-09-08 10:30:50'),
(313, '334', 'Which element has the atomic number 1?', 'Hydrogen', '', '2025-09-08 10:30:50'),
(314, '334', 'What is the primary protocol used to transfer web pages on the internet?', 'HTTP', '', '2025-09-08 10:30:50'),
(315, '335', 'Who Am I?', 'Julian Edelman', 'sample', '2025-09-08 10:30:50'),
(316, '335', 'Who Am I?', 'Nick Jonas', '', '2025-09-08 10:30:50'),
(317, '335', 'Who Am I?', 'Harry R. Truman', '', '2025-09-08 10:30:50'),
(318, '337', 'What is the name of the bear in the Jungle Book?', 'Baloo', 'Teddy', '2025-09-08 10:30:50'),
(319, '337', 'Sistine Chapel is located on which continent?', 'Europe', '', '2025-09-08 10:30:50'),
(320, '337', 'What does the Old Norse word \"Viking\" mean?', 'Pirate', '', '2025-09-08 10:30:50'),
(321, '338', 'Random Question 1', 'Tree of Life', 'sample', '2025-09-08 10:30:50'),
(322, '338', 'Random Question 2', 'A Quiet Place', 'sample', '2025-09-08 10:30:50'),
(323, '338', 'News of the World', 'News of the World', 'sample', '2025-09-08 10:30:50'),
(324, '339', 'Which actress played the role of Erin Brockovich in the movie titled \"Erin Brockovich\"?', 'Julia Roberts', '', '2025-09-08 10:30:50'),
(325, '339', 'What instrument is used in the Game of Thrones theme song?\r\n', 'Cello', '', '2025-09-08 10:30:50'),
(326, '339', 'Which 2014 film was notable for being filmed with the same cast over 12 years?', 'Boyhood', '', '2025-09-08 10:30:50'),
(327, '340', 'Name a famous classic arcade game.', '', '', '2025-09-08 10:30:50'),
(328, '341', 'The most species of Hummingbirds can be found on which continent? \r\n', 'South America', '', '2025-09-08 10:30:50'),
(329, '341', 'What is the deepest part of the Mariana Trench called? \r\n', 'Challenger Deep', '', '2025-09-08 10:30:50'),
(330, '341', 'What is the rarest type of gemstone on Earth?', 'Painite', '', '2025-09-08 10:30:50'),
(331, '343', 'What volcanic event is believed to have led to the demise of the Minoan civilization?\r\n', 'Thera Eruption', '', '2025-09-08 10:30:50'),
(332, '343', 'Which ancient civilization built the Temple of Karnak?!!!!!!', 'Egyptian', '', '2025-09-08 10:30:50'),
(333, '343', 'In German History, what year did  \"The Night of the Long Knives\" happen?', '1934', '1900, 1901, 1905', '2025-09-08 10:30:50'),
(334, '344', 'Question 12345', 'Sample 1', '', '2025-09-08 10:30:50'),
(335, '344', 'Question 2', 'Sample 2', '', '2025-09-08 10:30:50'),
(336, '344', 'Question 3', 'Sample 3', '', '2025-09-08 10:30:50'),
(337, '336', '/uploads/1754990931271.mp3', 'Back In Black', '', '2025-09-08 10:30:50'),
(338, '336', '/uploads/1754991129532.mp3', 'Jeremy', '', '2025-09-08 10:30:50'),
(339, '336', '/uploads/1754991412498.mp3', 'Somewhere With You', '', '2025-09-08 10:30:50'),
(340, '342', '/uploads/1754991887640.m4a', 'Wish You Were Here', '', '2025-09-08 10:30:50'),
(341, '342', '/uploads/1754992183449.m4a', 'Limelight', '', '2025-09-08 10:30:50'),
(342, '342', '/uploads/1754992363847.m4a', 'We\'re An American Band', '', '2025-09-08 10:30:50'),
(343, '345', '/uploads/Media1.mp4', 'Zootopia', '', '2025-09-08 10:30:50'),
(344, '345', '/uploads/Media2.mp4', 'Boy Erased', '', '2025-09-08 10:30:50'),
(345, '345', '/uploads/Media3.mp4', '13 Going On 30', '', '2025-09-08 10:30:50'),
(346, '361', 'Who was president when the Gulf War started?', 'George W. Bush', '', '2025-09-08 11:01:50'),
(347, '361', 'General Robert E. Lee surrendered in which US state?', 'Virginia', 'California, Washington', '2025-09-08 11:01:50'),
(348, '361', 'What year was Abraham Lincoln assassinated?', '1865', '', '2025-09-08 11:01:50'),
(349, '362', 'What ocean borders Brazil?', 'Atlantic Ocean', 'Indian Ocean; Pacific Ocean', '2025-09-08 11:01:50'),
(350, '362', 'What is the capital of Northern Ireland?', 'Belfast!!!!', '', '2025-09-08 11:01:50'),
(351, '362', 'What is the name of the volcano in Hawaii that is constantly spewing lava?', 'Kilauea', 'Mayon', '2025-09-08 11:01:50'),
(352, '363', 'Which country has won the most overall medals in the summer Olympics?', 'United States', '', '2025-09-08 11:01:50'),
(353, '363', 'Which NFL team won Super Bowl LIII (53) played in 2019?', 'New England Patriots', '', '2025-09-08 11:01:50'),
(354, '363', 'Which WNBA player was the first to dunk twice during a game?', 'Brittney Griner', '', '2025-09-08 11:01:50'),
(355, '364', 'What was the first car company to sell a passenger airbag to the public?', 'General Motors', '', '2025-09-08 11:01:50'),
(356, '364', 'Which element has the atomic number 1?', 'Hydrogen', '', '2025-09-08 11:01:50'),
(357, '364', 'What is the primary protocol used to transfer web pages on the internet?', 'HTTP', '', '2025-09-08 11:01:50'),
(358, '365', 'Who Am I?', 'Julian Edelman', 'sample', '2025-09-08 11:01:50'),
(359, '365', 'Who Am I?', 'Nick Jonas', '', '2025-09-08 11:01:50'),
(360, '365', 'Who Am I?', 'Harry R. Truman', '', '2025-09-08 11:01:50'),
(361, '367', 'What is the name of the bear in the Jungle Book?', 'Baloo', 'Teddy', '2025-09-08 11:01:50'),
(362, '367', 'Sistine Chapel is located on which continent?', 'Europe', '', '2025-09-08 11:01:50'),
(363, '367', 'What does the Old Norse word \"Viking\" mean?', 'Pirate', '', '2025-09-08 11:01:50'),
(364, '368', 'Random Question 1', 'Tree of Life', 'sample', '2025-09-08 11:01:50'),
(365, '368', 'Random Question 2', 'A Quiet Place', 'sample', '2025-09-08 11:01:50'),
(366, '368', 'News of the World', 'News of the World', 'sample', '2025-09-08 11:01:50'),
(367, '369', 'Which actress played the role of Erin Brockovich in the movie titled \"Erin Brockovich\"?', 'Julia Roberts', '', '2025-09-08 11:01:50'),
(368, '369', 'What instrument is used in the Game of Thrones theme song?\r\n', 'Cello', '', '2025-09-08 11:01:50'),
(369, '369', 'Which 2014 film was notable for being filmed with the same cast over 12 years?', 'Boyhood', '', '2025-09-08 11:01:50'),
(370, '370', 'Name a famous classic arcade game.', '', '', '2025-09-08 11:01:50'),
(371, '371', 'The most species of Hummingbirds can be found on which continent? \r\n', 'South America', '', '2025-09-08 11:01:50'),
(372, '371', 'What is the deepest part of the Mariana Trench called? \r\n', 'Challenger Deep', '', '2025-09-08 11:01:50'),
(373, '371', 'What is the rarest type of gemstone on Earth?', 'Painite', '', '2025-09-08 11:01:50'),
(374, '373', 'What volcanic event is believed to have led to the demise of the Minoan civilization?\r\n', 'Thera Eruption', '', '2025-09-08 11:01:50'),
(375, '373', 'Which ancient civilization built the Temple of Karnak?!!!!!!', 'Egyptian', '', '2025-09-08 11:01:50'),
(376, '373', 'In German History, what year did  \"The Night of the Long Knives\" happen?', '1934', '1900, 1901, 1905', '2025-09-08 11:01:50'),
(377, '374', 'Question 12345', 'Sample 1', '', '2025-09-08 11:01:50'),
(378, '374', 'Question 2', 'Sample 2', '', '2025-09-08 11:01:50'),
(379, '374', 'Question 3', 'Sample 3', '', '2025-09-08 11:01:50'),
(380, '366', '/uploads/1754990931271.mp3', 'Back In Black', '', '2025-09-08 11:01:50'),
(381, '366', '/uploads/1754991129532.mp3', 'Jeremy', '', '2025-09-08 11:01:50'),
(382, '366', '/uploads/1754991412498.mp3', 'Somewhere With You', '', '2025-09-08 11:01:50'),
(383, '372', '/uploads/1754991887640.m4a', 'Wish You Were Here', '', '2025-09-08 11:01:50'),
(384, '372', '/uploads/1754992183449.m4a', 'Limelight', '', '2025-09-08 11:01:50'),
(385, '372', '/uploads/1754992363847.m4a', 'We\'re An American Band', '', '2025-09-08 11:01:50'),
(386, '375', '/uploads/Media1.mp4', 'Zootopia', '', '2025-09-08 11:01:50'),
(387, '375', '/uploads/Media2.mp4', 'Boy Erased', '', '2025-09-08 11:01:50'),
(388, '375', '/uploads/Media3.mp4', '13 Going On 30', '', '2025-09-08 11:01:50'),
(389, '391', 'Who was president when the Gulf War started?', 'George W. Bush', '', '2025-09-08 11:08:41'),
(390, '391', 'General Robert E. Lee surrendered in which US state?', 'Virginia', 'California, Washington', '2025-09-08 11:08:41'),
(391, '391', 'What year was Abraham Lincoln assassinated?', '1865', '', '2025-09-08 11:08:41'),
(392, '392', 'What ocean borders Brazil?', 'Atlantic Ocean', 'Indian Ocean; Pacific Ocean', '2025-09-08 11:08:41'),
(393, '392', 'What is the capital of Northern Ireland?', 'Belfast!!!!', '', '2025-09-08 11:08:41'),
(394, '392', 'What is the name of the volcano in Hawaii that is constantly spewing lava?', 'Kilauea', 'Mayon', '2025-09-08 11:08:41'),
(395, '393', 'Which country has won the most overall medals in the summer Olympics?', 'United States', '', '2025-09-08 11:08:41'),
(396, '393', 'Which NFL team won Super Bowl LIII (53) played in 2019?', 'New England Patriots', '', '2025-09-08 11:08:41'),
(397, '393', 'Which WNBA player was the first to dunk twice during a game?', 'Brittney Griner', '', '2025-09-08 11:08:41'),
(398, '394', 'What was the first car company to sell a passenger airbag to the public?', 'General Motors', '', '2025-09-08 11:08:41'),
(399, '394', 'Which element has the atomic number 1?', 'Hydrogen', '', '2025-09-08 11:08:41'),
(400, '394', 'What is the primary protocol used to transfer web pages on the internet?', 'HTTP', '', '2025-09-08 11:08:41'),
(401, '395', 'Who Am I?', 'Julian Edelman', 'sample', '2025-09-08 11:08:41'),
(402, '395', 'Who Am I?', 'Nick Jonas', '', '2025-09-08 11:08:41'),
(403, '395', 'Who Am I?', 'Harry R. Truman', '', '2025-09-08 11:08:41'),
(404, '397', 'What is the name of the bear in the Jungle Book?', 'Baloo', 'Teddy', '2025-09-08 11:08:41'),
(405, '397', 'Sistine Chapel is located on which continent?', 'Europe', '', '2025-09-08 11:08:41'),
(406, '397', 'What does the Old Norse word \"Viking\" mean?', 'Pirate', '', '2025-09-08 11:08:41'),
(407, '398', 'Random Question 1', 'Tree of Life', 'sample', '2025-09-08 11:08:41'),
(408, '398', 'Random Question 2', 'A Quiet Place', 'sample', '2025-09-08 11:08:41'),
(409, '398', 'News of the World', 'News of the World', 'sample', '2025-09-08 11:08:41'),
(410, '399', 'Which actress played the role of Erin Brockovich in the movie titled \"Erin Brockovich\"?', 'Julia Roberts', '', '2025-09-08 11:08:41'),
(411, '399', 'What instrument is used in the Game of Thrones theme song?\r\n', 'Cello', '', '2025-09-08 11:08:41'),
(412, '399', 'Which 2014 film was notable for being filmed with the same cast over 12 years?', 'Boyhood', '', '2025-09-08 11:08:41'),
(413, '400', 'Name a famous classic arcade game.', '', '', '2025-09-08 11:08:41'),
(414, '401', 'The most species of Hummingbirds can be found on which continent? \r\n', 'South America', '', '2025-09-08 11:08:41'),
(415, '401', 'What is the deepest part of the Mariana Trench called? \r\n', 'Challenger Deep', '', '2025-09-08 11:08:41'),
(416, '401', 'What is the rarest type of gemstone on Earth?', 'Painite', '', '2025-09-08 11:08:41'),
(417, '403', 'What volcanic event is believed to have led to the demise of the Minoan civilization?\r\n', 'Thera Eruption', '', '2025-09-08 11:08:41'),
(418, '403', 'Which ancient civilization built the Temple of Karnak?!!!!!!', 'Egyptian', '', '2025-09-08 11:08:41'),
(419, '403', 'In German History, what year did  \"The Night of the Long Knives\" happen?', '1934', '1900, 1901, 1905', '2025-09-08 11:08:41'),
(420, '404', 'Question 12345', 'Sample 1', '', '2025-09-08 11:08:41'),
(421, '404', 'Question 2', 'Sample 2', '', '2025-09-08 11:08:41'),
(422, '404', 'Question 3', 'Sample 3', '', '2025-09-08 11:08:41'),
(423, '396', '/uploads/1754990931271.mp3', 'Back In Black', '', '2025-09-08 11:08:41'),
(424, '396', '/uploads/1754991129532.mp3', 'Jeremy', '', '2025-09-08 11:08:41'),
(425, '396', '/uploads/1754991412498.mp3', 'Somewhere With You', '', '2025-09-08 11:08:41'),
(426, '402', '/uploads/1754991887640.m4a', 'Wish You Were Here', '', '2025-09-08 11:08:41'),
(427, '402', '/uploads/1754992183449.m4a', 'Limelight', '', '2025-09-08 11:08:41'),
(428, '402', '/uploads/1754992363847.m4a', 'We\'re An American Band', '', '2025-09-08 11:08:41'),
(429, '405', '/uploads/Media1.mp4', 'Zootopia', '', '2025-09-08 11:08:41'),
(430, '405', '/uploads/Media2.mp4', 'Boy Erased', '', '2025-09-08 11:08:41'),
(431, '405', '/uploads/Media3.mp4', '13 Going On 30', '', '2025-09-08 11:08:41'),
(432, '421', 'Who was president when the Gulf War started?', 'George W. Bush', '', '2025-09-08 11:19:42'),
(433, '421', 'General Robert E. Lee surrendered in which US state?', 'Virginia', 'California, Washington', '2025-09-08 11:19:42'),
(434, '421', 'What year was Abraham Lincoln assassinated?', '1865', '', '2025-09-08 11:19:42'),
(435, '422', 'What ocean borders Brazil?', 'Atlantic Ocean', 'Indian Ocean; Pacific Ocean', '2025-09-08 11:19:42'),
(436, '422', 'What is the capital of Northern Ireland?', 'Belfast!!!!', '', '2025-09-08 11:19:42'),
(437, '422', 'What is the name of the volcano in Hawaii that is constantly spewing lava?', 'Kilauea', 'Mayon', '2025-09-08 11:19:42'),
(438, '423', 'Which country has won the most overall medals in the summer Olympics?', 'United States', '', '2025-09-08 11:19:42'),
(439, '423', 'Which NFL team won Super Bowl LIII (53) played in 2019?', 'New England Patriots', '', '2025-09-08 11:19:42'),
(440, '423', 'Which WNBA player was the first to dunk twice during a game?', 'Brittney Griner', '', '2025-09-08 11:19:42'),
(441, '424', 'What was the first car company to sell a passenger airbag to the public?', 'General Motors', '', '2025-09-08 11:19:42'),
(442, '424', 'Which element has the atomic number 1?', 'Hydrogen', '', '2025-09-08 11:19:42'),
(443, '424', 'What is the primary protocol used to transfer web pages on the internet?', 'HTTP', '', '2025-09-08 11:19:42'),
(444, '425', 'Who Am I?', 'Julian Edelman', 'sample', '2025-09-08 11:19:42'),
(445, '425', 'Who Am I?', 'Nick Jonas', '', '2025-09-08 11:19:42'),
(446, '425', 'Who Am I?', 'Harry R. Truman', '', '2025-09-08 11:19:42'),
(447, '427', 'What is the name of the bear in the Jungle Book?', 'Baloo', 'Teddy', '2025-09-08 11:19:42'),
(448, '427', 'Sistine Chapel is located on which continent?', 'Europe', '', '2025-09-08 11:19:42'),
(449, '427', 'What does the Old Norse word \"Viking\" mean?', 'Pirate', '', '2025-09-08 11:19:42'),
(450, '428', 'Random Question 1', 'Tree of Life', 'sample', '2025-09-08 11:19:42'),
(451, '428', 'Random Question 2', 'A Quiet Place', 'sample', '2025-09-08 11:19:42'),
(452, '428', 'News of the World', 'News of the World', 'sample', '2025-09-08 11:19:42'),
(453, '429', 'Which actress played the role of Erin Brockovich in the movie titled \"Erin Brockovich\"?', 'Julia Roberts', '', '2025-09-08 11:19:42'),
(454, '429', 'What instrument is used in the Game of Thrones theme song?\r\n', 'Cello', '', '2025-09-08 11:19:42'),
(455, '429', 'Which 2014 film was notable for being filmed with the same cast over 12 years?', 'Boyhood', '', '2025-09-08 11:19:42'),
(456, '430', 'Name a famous classic arcade game.', '', '', '2025-09-08 11:19:42'),
(457, '431', 'The most species of Hummingbirds can be found on which continent? \r\n', 'South America', '', '2025-09-08 11:19:42'),
(458, '431', 'What is the deepest part of the Mariana Trench called? \r\n', 'Challenger Deep', '', '2025-09-08 11:19:42'),
(459, '431', 'What is the rarest type of gemstone on Earth?', 'Painite', '', '2025-09-08 11:19:42'),
(460, '433', 'What volcanic event is believed to have led to the demise of the Minoan civilization?\r\n', 'Thera Eruption', '', '2025-09-08 11:19:42'),
(461, '433', 'Which ancient civilization built the Temple of Karnak?!!!!!!', 'Egyptian', '', '2025-09-08 11:19:42'),
(462, '433', 'In German History, what year did  \"The Night of the Long Knives\" happen?', '1934', '1900, 1901, 1905', '2025-09-08 11:19:42'),
(463, '434', 'Question 12345', 'Sample 1', '', '2025-09-08 11:19:42'),
(464, '434', 'Question 2', 'Sample 2', '', '2025-09-08 11:19:42'),
(465, '434', 'Question 3', 'Sample 3', '', '2025-09-08 11:19:42'),
(466, '426', '/uploads/1754990931271.mp3', 'Back In Black', '', '2025-09-08 11:19:42'),
(467, '426', '/uploads/1754991129532.mp3', 'Jeremy', '', '2025-09-08 11:19:42'),
(468, '426', '/uploads/1754991412498.mp3', 'Somewhere With You', '', '2025-09-08 11:19:42'),
(469, '432', '/uploads/1754991887640.m4a', 'Wish You Were Here', '', '2025-09-08 11:19:42'),
(470, '432', '/uploads/1754992183449.m4a', 'Limelight', '', '2025-09-08 11:19:42'),
(471, '432', '/uploads/1754992363847.m4a', 'We\'re An American Band', '', '2025-09-08 11:19:42'),
(472, '435', '/uploads/Media1.mp4', 'Zootopia', '', '2025-09-08 11:19:42'),
(473, '435', '/uploads/Media2.mp4', 'Boy Erased', '', '2025-09-08 11:19:42'),
(474, '435', '/uploads/Media3.mp4', '13 Going On 30', '', '2025-09-08 11:19:42'),
(475, '451', 'Who was president when the Gulf War started?', 'George W. Bush', NULL, '2025-09-08 11:22:16'),
(476, '451', 'General Robert E. Lee surrendered in which US state?', 'Virginia', 'California, Washington', '2025-09-08 11:22:16'),
(477, '451', 'What year was Abraham Lincoln assassinated?', '1865', '', '2025-09-08 11:22:16'),
(478, '452', 'What ocean borders Brazil?', 'Atlantic Ocean', 'Indian Ocean; Pacific Ocean', '2025-09-08 11:22:16'),
(479, '452', 'What is the capital of Northern Ireland?', 'Belfast!!!!', '', '2025-09-08 11:22:16'),
(480, '452', 'What is the name of the volcano in Hawaii that is constantly spewing lava?', 'Kilauea', 'Mayon', '2025-09-08 11:22:16'),
(481, '453', 'Which country has won the most overall medals in the summer Olympics?', 'United States', '', '2025-09-08 11:22:16'),
(482, '453', 'Which NFL team won Super Bowl LIII (53) played in 2019?', 'New England Patriots', '', '2025-09-08 11:22:16'),
(483, '453', 'Which WNBA player was the first to dunk twice during a game?', 'Brittney Griner', '', '2025-09-08 11:22:16'),
(484, '454', 'What was the first car company to sell a passenger airbag to the public?', 'General Motors', '', '2025-09-08 11:22:16'),
(485, '454', 'Which element has the atomic number 1?', 'Hydrogen', '', '2025-09-08 11:22:16'),
(486, '454', 'What is the primary protocol used to transfer web pages on the internet?', 'HTTP', '', '2025-09-08 11:22:16'),
(487, '455', 'Who Am I?', 'Julian Edelman', 'sample', '2025-09-08 11:22:16'),
(488, '455', 'Who Am I?', 'Nick Jonas', '', '2025-09-08 11:22:16'),
(489, '455', 'Who Am I?', 'Harry R. Truman', '', '2025-09-08 11:22:16'),
(490, '457', 'What is the name of the bear in the Jungle Book?', 'Baloo', 'Teddy', '2025-09-08 11:22:16'),
(491, '457', 'Sistine Chapel is located on which continent?', 'Europe', '', '2025-09-08 11:22:16'),
(492, '457', 'What does the Old Norse word \"Viking\" mean?', 'Pirate', '', '2025-09-08 11:22:16'),
(493, '458', 'Random Question 1', 'Tree of Life', 'sample', '2025-09-08 11:22:16'),
(494, '458', 'Random Question 2', 'A Quiet Place', 'sample', '2025-09-08 11:22:16'),
(495, '458', 'News of the World', 'News of the World', 'sample', '2025-09-08 11:22:16');
INSERT INTO `quiz_questions` (`id`, `round_id`, `question_text`, `correct_answer`, `wrong_answer`, `created_at`) VALUES
(496, '459', 'Which actress played the role of Erin Brockovich in the movie titled \"Erin Brockovich\"?', 'Julia Roberts', '', '2025-09-08 11:22:16'),
(497, '459', 'What instrument is used in the Game of Thrones theme song?\r\n', 'Cello', '', '2025-09-08 11:22:16'),
(498, '459', 'Which 2014 film was notable for being filmed with the same cast over 12 years?', 'Boyhood', '', '2025-09-08 11:22:16'),
(499, '460', 'Name a famous classic arcade game.', '', '', '2025-09-08 11:22:16'),
(500, '461', 'The most species of Hummingbirds can be found on which continent? \r\n', 'South America', '', '2025-09-08 11:22:16'),
(501, '461', 'What is the deepest part of the Mariana Trench called? \r\n', 'Challenger Deep', '', '2025-09-08 11:22:16'),
(502, '461', 'What is the rarest type of gemstone on Earth?', 'Painite', '', '2025-09-08 11:22:16'),
(503, '463', 'What volcanic event is believed to have led to the demise of the Minoan civilization?\r\n', 'Thera Eruption', '', '2025-09-08 11:22:16'),
(504, '463', 'Which ancient civilization built the Temple of Karnak?!!!!!!', 'Egyptian', '', '2025-09-08 11:22:16'),
(505, '463', 'In German History, what year did  \"The Night of the Long Knives\" happen?', '1934', '1900, 1901, 1905', '2025-09-08 11:22:16'),
(506, '464', 'Question 12345', 'Sample 1', '', '2025-09-08 11:22:16'),
(507, '464', 'Question 2', 'Sample 2', '', '2025-09-08 11:22:16'),
(508, '464', 'Question 3', 'Sample 3', '', '2025-09-08 11:22:16'),
(509, '456', '/uploads/1754990931271.mp3', 'Back In Black', '', '2025-09-08 11:22:16'),
(510, '456', '/uploads/1754991129532.mp3', 'Jeremy', '', '2025-09-08 11:22:16'),
(511, '456', '/uploads/1754991412498.mp3', 'Somewhere With You', '', '2025-09-08 11:22:16'),
(512, '462', '/uploads/1754991887640.m4a', 'Wish You Were Here', '', '2025-09-08 11:22:16'),
(513, '462', '/uploads/1754992183449.m4a', 'Limelight', '', '2025-09-08 11:22:16'),
(514, '462', '/uploads/1754992363847.m4a', 'We\'re An American Band', '', '2025-09-08 11:22:16'),
(515, '465', '/uploads/Media1.mp4', 'Zootopia', '', '2025-09-08 11:22:16'),
(516, '465', '/uploads/Media2.mp4', 'Boy Erased', '', '2025-09-08 11:22:16'),
(517, '465', '/uploads/Media3.mp4', '13 Going On 30', '', '2025-09-08 11:22:16'),
(518, '481', 'Who was president when the Gulf War started?', 'George W. Bush', '', '2025-09-08 12:28:21'),
(519, '481', 'General Robert E. Lee surrendered in which US state?', 'Virginia', 'California, Washington', '2025-09-08 12:28:21'),
(520, '481', 'What year was Abraham Lincoln assassinated?', '1865', '', '2025-09-08 12:28:21'),
(521, '482', 'What ocean borders Brazil?', 'Atlantic Ocean', 'Indian Ocean; Pacific Ocean', '2025-09-08 12:28:21'),
(522, '482', 'What is the capital of Northern Ireland?', 'Belfast!!!!', '', '2025-09-08 12:28:21'),
(523, '482', 'What is the name of the volcano in Hawaii that is constantly spewing lava?', 'Kilauea', 'Mayon', '2025-09-08 12:28:21'),
(524, '483', 'Which country has won the most overall medals in the summer Olympics?', 'United States', '', '2025-09-08 12:28:21'),
(525, '483', 'Which NFL team won Super Bowl LIII (53) played in 2019?', 'New England Patriots', '', '2025-09-08 12:28:21'),
(526, '483', 'Which WNBA player was the first to dunk twice during a game?', 'Brittney Griner', '', '2025-09-08 12:28:21'),
(527, '484', 'What was the first car company to sell a passenger airbag to the public?', 'General Motors', '', '2025-09-08 12:28:21'),
(528, '484', 'Which element has the atomic number 1?', 'Hydrogen', '', '2025-09-08 12:28:21'),
(529, '484', 'What is the primary protocol used to transfer web pages on the internet?', 'HTTP', '', '2025-09-08 12:28:21'),
(530, '485', 'Who Am I?', 'Julian Edelman', 'sample', '2025-09-08 12:28:21'),
(531, '485', 'Who Am I?', 'Nick Jonas', '', '2025-09-08 12:28:21'),
(532, '485', 'Who Am I?', 'Harry R. Truman', '', '2025-09-08 12:28:21'),
(533, '487', 'What is the name of the bear in the Jungle Book?', 'Baloo', 'Teddy', '2025-09-08 12:28:21'),
(534, '487', 'Sistine Chapel is located on which continent?', 'Europe', '', '2025-09-08 12:28:21'),
(535, '487', 'What does the Old Norse word \"Viking\" mean?', 'Pirate', '', '2025-09-08 12:28:21'),
(536, '488', 'Random Question 1', 'Tree of Life', 'sample', '2025-09-08 12:28:21'),
(537, '488', 'Random Question 2', 'A Quiet Place', 'sample', '2025-09-08 12:28:21'),
(538, '488', 'News of the World', 'News of the World', 'sample', '2025-09-08 12:28:21'),
(539, '489', 'Which actress played the role of Erin Brockovich in the movie titled \"Erin Brockovich\"?', 'Julia Roberts', '', '2025-09-08 12:28:21'),
(540, '489', 'What instrument is used in the Game of Thrones theme song?\r\n', 'Cello', '', '2025-09-08 12:28:21'),
(541, '489', 'Which 2014 film was notable for being filmed with the same cast over 12 years?', 'Boyhood', '', '2025-09-08 12:28:21'),
(542, '490', 'Name a famous classic arcade game.', '', '', '2025-09-08 12:28:21'),
(543, '491', 'The most species of Hummingbirds can be found on which continent? \r\n', 'South America', '', '2025-09-08 12:28:21'),
(544, '491', 'What is the deepest part of the Mariana Trench called? \r\n', 'Challenger Deep', '', '2025-09-08 12:28:21'),
(545, '491', 'What is the rarest type of gemstone on Earth?', 'Painite', '', '2025-09-08 12:28:21'),
(546, '493', 'What volcanic event is believed to have led to the demise of the Minoan civilization?\r\n', 'Thera Eruption', '', '2025-09-08 12:28:21'),
(547, '493', 'Which ancient civilization built the Temple of Karnak?!!!!!!', 'Egyptian', '', '2025-09-08 12:28:21'),
(548, '493', 'In German History, what year did  \"The Night of the Long Knives\" happen?', '1934', '1900, 1901, 1905', '2025-09-08 12:28:21'),
(549, '494', 'Question 12345', 'Sample 1', '', '2025-09-08 12:28:21'),
(550, '494', 'Question 2', 'Sample 2', '', '2025-09-08 12:28:21'),
(551, '494', 'Question 3', 'Sample 3', '', '2025-09-08 12:28:21'),
(552, '486', '/uploads/1754990931271.mp3', 'Back In Black', '', '2025-09-08 12:28:21'),
(553, '486', '/uploads/1754991129532.mp3', 'Jeremy', '', '2025-09-08 12:28:21'),
(554, '486', '/uploads/1754991412498.mp3', 'Somewhere With You', '', '2025-09-08 12:28:21'),
(555, '492', '/uploads/1754991887640.m4a', 'Wish You Were Here', '', '2025-09-08 12:28:21'),
(556, '492', '/uploads/1754992183449.m4a', 'Limelight', '', '2025-09-08 12:28:21'),
(557, '492', '/uploads/1754992363847.m4a', 'We\'re An American Band', '', '2025-09-08 12:28:21'),
(558, '495', '/uploads/Media1.mp4', 'Zootopia', '', '2025-09-08 12:28:21'),
(559, '495', '/uploads/Media2.mp4', 'Boy Erased', '', '2025-09-08 12:28:21'),
(560, '495', '/uploads/Media3.mp4', '13 Going On 30', '', '2025-09-08 12:28:21'),
(561, '511', 'Who was president when the Gulf War started?', 'George W. Bush', NULL, '2025-09-08 12:29:11'),
(562, '511', 'General Robert E. Lee surrendered in which US state?', 'Virginia', 'California, Washington', '2025-09-08 12:29:11'),
(563, '511', 'What year was Abraham Lincoln assassinated?', '1865', '', '2025-09-08 12:29:11'),
(564, '512', 'What ocean borders Brazil?', 'Atlantic Ocean', 'Indian Ocean; Pacific Ocean', '2025-09-08 12:29:11'),
(565, '512', 'What is the capital of Northern Ireland?', 'Belfast!!!!', '', '2025-09-08 12:29:11'),
(566, '512', 'What is the name of the volcano in Hawaii that is constantly spewing lava?', 'Kilauea', 'Mayon', '2025-09-08 12:29:11'),
(567, '513', 'Which country has won the most overall medals in the summer Olympics?', 'United States', '', '2025-09-08 12:29:11'),
(568, '513', 'Which NFL team won Super Bowl LIII (53) played in 2019?', 'New England Patriots', '', '2025-09-08 12:29:11'),
(569, '513', 'Which WNBA player was the first to dunk twice during a game?', 'Brittney Griner', '', '2025-09-08 12:29:11'),
(570, '514', 'What was the first car company to sell a passenger airbag to the public?', 'General Motors', '', '2025-09-08 12:29:11'),
(571, '514', 'Which element has the atomic number 1?', 'Hydrogen', '', '2025-09-08 12:29:11'),
(572, '514', 'What is the primary protocol used to transfer web pages on the internet?', 'HTTP', '', '2025-09-08 12:29:11'),
(573, '515', 'Who Am I?', 'Julian Edelman', 'sample', '2025-09-08 12:29:11'),
(574, '515', 'Who Am I?', 'Nick Jonas', '', '2025-09-08 12:29:11'),
(575, '515', 'Who Am I?', 'Harry R. Truman', '', '2025-09-08 12:29:11'),
(576, '517', 'What is the name of the bear in the Jungle Book?', 'Baloo', 'Teddy', '2025-09-08 12:29:11'),
(577, '517', 'Sistine Chapel is located on which continent?', 'Europe', '', '2025-09-08 12:29:11'),
(578, '517', 'What does the Old Norse word \"Viking\" mean?', 'Pirate', '', '2025-09-08 12:29:11'),
(579, '518', 'Random Question 1', 'Tree of Life', 'sample', '2025-09-08 12:29:11'),
(580, '518', 'Random Question 2', 'A Quiet Place', 'sample', '2025-09-08 12:29:11'),
(581, '518', 'News of the World', 'News of the World', 'sample', '2025-09-08 12:29:11'),
(582, '519', 'Which actress played the role of Erin Brockovich in the movie titled \"Erin Brockovich\"?', 'Julia Roberts', '', '2025-09-08 12:29:11'),
(583, '519', 'What instrument is used in the Game of Thrones theme song?\r\n', 'Cello', '', '2025-09-08 12:29:11'),
(584, '519', 'Which 2014 film was notable for being filmed with the same cast over 12 years?', 'Boyhood', '', '2025-09-08 12:29:11'),
(585, '520', 'Name a famous classic arcade game.', '', '', '2025-09-08 12:29:11'),
(586, '521', 'The most species of Hummingbirds can be found on which continent? \r\n', 'South America', '', '2025-09-08 12:29:11'),
(587, '521', 'What is the deepest part of the Mariana Trench called? \r\n', 'Challenger Deep', '', '2025-09-08 12:29:11'),
(588, '521', 'What is the rarest type of gemstone on Earth?', 'Painite', '', '2025-09-08 12:29:11'),
(589, '523', 'What volcanic event is believed to have led to the demise of the Minoan civilization?\r\n', 'Thera Eruption', '', '2025-09-08 12:29:11'),
(590, '523', 'Which ancient civilization built the Temple of Karnak?!!!!!!', 'Egyptian', '', '2025-09-08 12:29:11'),
(591, '523', 'In German History, what year did  \"The Night of the Long Knives\" happen?', '1934', '1900, 1901, 1905', '2025-09-08 12:29:11'),
(592, '524', 'Question 12345', 'Sample 1', '', '2025-09-08 12:29:11'),
(593, '524', 'Question 2', 'Sample 2', '', '2025-09-08 12:29:11'),
(594, '524', 'Question 3', 'Sample 3', '', '2025-09-08 12:29:11'),
(595, '516', '/uploads/1754990931271.mp3', 'Back In Black', '', '2025-09-08 12:29:11'),
(596, '516', '/uploads/1754991129532.mp3', 'Jeremy', '', '2025-09-08 12:29:11'),
(597, '516', '/uploads/1754991412498.mp3', 'Somewhere With You', '', '2025-09-08 12:29:11'),
(598, '522', '/uploads/1754991887640.m4a', 'Wish You Were Here', '', '2025-09-08 12:29:11'),
(599, '522', '/uploads/1754992183449.m4a', 'Limelight', '', '2025-09-08 12:29:11'),
(600, '522', '/uploads/1754992363847.m4a', 'We\'re An American Band', '', '2025-09-08 12:29:11'),
(601, '525', '/uploads/Media1.mp4', 'Zootopia', '', '2025-09-08 12:29:11'),
(602, '525', '/uploads/Media2.mp4', 'Boy Erased', '', '2025-09-08 12:29:11'),
(603, '525', '/uploads/Media3.mp4', '13 Going On 30', '', '2025-09-08 12:29:11'),
(604, '541', 'Who was president when the Gulf War started?', 'George W. Bush', NULL, '2025-09-08 13:18:26'),
(605, '541', 'General Robert E. Lee surrendered in which US state?', 'Virginia', 'California, Washington', '2025-09-08 13:18:26'),
(606, '541', 'What year was Abraham Lincoln assassinated?', '1865', '', '2025-09-08 13:18:26'),
(607, '542', 'What ocean borders Brazil?', 'Atlantic Ocean', 'Indian Ocean; Pacific Ocean', '2025-09-08 13:18:26'),
(608, '542', 'What is the capital of Northern Ireland?', 'Belfast!!!!', '', '2025-09-08 13:18:26'),
(609, '542', 'What is the name of the volcano in Hawaii that is constantly spewing lava?', 'Kilauea', 'Mayon', '2025-09-08 13:18:26'),
(610, '543', 'Which country has won the most overall medals in the summer Olympics?', 'United States', '', '2025-09-08 13:18:26'),
(611, '543', 'Which NFL team won Super Bowl LIII (53) played in 2019?', 'New England Patriots', '', '2025-09-08 13:18:26'),
(612, '543', 'Which WNBA player was the first to dunk twice during a game?', 'Brittney Griner', '', '2025-09-08 13:18:26'),
(613, '544', 'What was the first car company to sell a passenger airbag to the public?', 'General Motors', '', '2025-09-08 13:18:26'),
(614, '544', 'Which element has the atomic number 1?', 'Hydrogen', '', '2025-09-08 13:18:26'),
(615, '544', 'What is the primary protocol used to transfer web pages on the internet?', 'HTTP', '', '2025-09-08 13:18:26'),
(616, '545', 'Who Am I?', 'Julian Edelman', 'sample', '2025-09-08 13:18:26'),
(617, '545', 'Who Am I?', 'Nick Jonas', '', '2025-09-08 13:18:26'),
(618, '545', 'Who Am I?', 'Harry R. Truman', '', '2025-09-08 13:18:26'),
(619, '547', 'What is the name of the bear in the Jungle Book?', 'Baloo', 'Teddy', '2025-09-08 13:18:26'),
(620, '547', 'Sistine Chapel is located on which continent?', 'Europe', '', '2025-09-08 13:18:26'),
(621, '547', 'What does the Old Norse word \"Viking\" mean?', 'Pirate', '', '2025-09-08 13:18:26'),
(622, '548', 'Random Question 1', 'Tree of Life', 'sample', '2025-09-08 13:18:26'),
(623, '548', 'Random Question 2', 'A Quiet Place', 'sample', '2025-09-08 13:18:26'),
(624, '548', 'News of the World', 'News of the World', 'sample', '2025-09-08 13:18:26'),
(625, '549', 'Which actress played the role of Erin Brockovich in the movie titled \"Erin Brockovich\"?', 'Julia Roberts', '', '2025-09-08 13:18:26'),
(626, '549', 'What instrument is used in the Game of Thrones theme song?\r\n', 'Cello', '', '2025-09-08 13:18:26'),
(627, '549', 'Which 2014 film was notable for being filmed with the same cast over 12 years?', 'Boyhood', '', '2025-09-08 13:18:26'),
(628, '550', 'Name a famous classic arcade game.', '', '', '2025-09-08 13:18:26'),
(629, '551', 'The most species of Hummingbirds can be found on which continent? \r\n', 'South America', '', '2025-09-08 13:18:26'),
(630, '551', 'What is the deepest part of the Mariana Trench called? \r\n', 'Challenger Deep', '', '2025-09-08 13:18:26'),
(631, '551', 'What is the rarest type of gemstone on Earth?', 'Painite', '', '2025-09-08 13:18:26'),
(632, '553', 'What volcanic event is believed to have led to the demise of the Minoan civilization?\r\n', 'Thera Eruption', '', '2025-09-08 13:18:26'),
(633, '553', 'Which ancient civilization built the Temple of Karnak?!!!!!!', 'Egyptian', '', '2025-09-08 13:18:26'),
(634, '553', 'In German History, what year did  \"The Night of the Long Knives\" happen?', '1934', '1900, 1901, 1905', '2025-09-08 13:18:26'),
(635, '554', 'Question 12345', 'Sample 1', '', '2025-09-08 13:18:26'),
(636, '554', 'Question 2', 'Sample 2', '', '2025-09-08 13:18:26'),
(637, '554', 'Question 3', 'Sample 3', '', '2025-09-08 13:18:26'),
(638, '546', '/uploads/1754990931271.mp3', 'Back In Black', '', '2025-09-08 13:18:26'),
(639, '546', '/uploads/1754991129532.mp3', 'Jeremy', '', '2025-09-08 13:18:26'),
(640, '546', '/uploads/1754991412498.mp3', 'Somewhere With You', '', '2025-09-08 13:18:26'),
(641, '552', '/uploads/1754991887640.m4a', 'Wish You Were Here', '', '2025-09-08 13:18:26'),
(642, '552', '/uploads/1754992183449.m4a', 'Limelight', '', '2025-09-08 13:18:26'),
(643, '552', '/uploads/1754992363847.m4a', 'We\'re An American Band', '', '2025-09-08 13:18:26'),
(644, '555', '/uploads/Media1.mp4', 'Zootopia', '', '2025-09-08 13:18:26'),
(645, '555', '/uploads/Media2.mp4', 'Boy Erased', '', '2025-09-08 13:18:26'),
(646, '555', '/uploads/Media3.mp4', '13 Going On 30', '', '2025-09-08 13:18:26'),
(647, '571', 'Who was president when the Gulf War started?', 'George W. Bush', NULL, '2025-09-08 17:10:36'),
(648, '571', 'General Robert E. Lee surrendered in which US state?', 'Virginia', 'California, Washington', '2025-09-08 17:10:36'),
(649, '571', 'What year was Abraham Lincoln assassinated?', '1865', '', '2025-09-08 17:10:36'),
(650, '572', 'What ocean borders Brazil?', 'Atlantic Ocean', 'Indian Ocean; Pacific Ocean', '2025-09-08 17:10:36'),
(651, '572', 'What is the capital of Northern Ireland?', 'Belfast', NULL, '2025-09-08 17:10:36'),
(652, '572', 'What is the name of the volcano in Hawaii that is constantly spewing lava?', 'Kilauea', 'Mayon', '2025-09-08 17:10:36'),
(653, '573', 'Which country has won the most overall medals in the summer Olympics?', 'United States', '', '2025-09-08 17:10:36'),
(654, '573', 'Which NFL team won Super Bowl LIII (53) played in 2019?', 'New England Patriots', '', '2025-09-08 17:10:36'),
(655, '573', 'Which WNBA player was the first to dunk twice during a game?', 'Brittney Griner', '', '2025-09-08 17:10:36'),
(656, '574', 'What was the first car company to sell a passenger airbag to the public?', 'General Motors', '', '2025-09-08 17:10:36'),
(657, '574', 'Which element has the atomic number 1?', 'Hydrogen', '', '2025-09-08 17:10:36'),
(658, '574', 'What is the primary protocol used to transfer web pages on the internet?', 'HTTP', '', '2025-09-08 17:10:36'),
(659, '575', 'Who Am I?', 'Julian Edelman', 'sample', '2025-09-08 17:10:36'),
(660, '575', 'Who Am I?', 'Nick Jonas', '', '2025-09-08 17:10:36'),
(661, '575', 'Who Am I?', 'Harry R. Truman', '', '2025-09-08 17:10:36'),
(662, '577', 'What is the name of the bear in the Jungle Book?', 'Baloo', 'Teddy', '2025-09-08 17:10:36'),
(663, '577', 'Sistine Chapel is located on which continent?', 'Europe', '', '2025-09-08 17:10:36'),
(664, '577', 'What does the Old Norse word \"Viking\" mean?', 'Pirate', '', '2025-09-08 17:10:36'),
(665, '578', 'Random Question 1', 'Tree of Life', 'sample', '2025-09-08 17:10:36'),
(666, '578', 'Random Question 2', 'A Quiet Place', 'sample', '2025-09-08 17:10:36'),
(667, '578', 'News of the World', 'News of the World', 'sample', '2025-09-08 17:10:36'),
(668, '579', 'Which actress played the role of Erin Brockovich in the movie titled \"Erin Brockovich\"?', 'Julia Roberts', '', '2025-09-08 17:10:36'),
(669, '579', 'What instrument is used in the Game of Thrones theme song?\r\n', 'Cello', '', '2025-09-08 17:10:36'),
(670, '579', 'Which 2014 film was notable for being filmed with the same cast over 12 years?', 'Boyhood', '', '2025-09-08 17:10:36'),
(671, '580', 'Name a famous classic arcade game.', '', '', '2025-09-08 17:10:36'),
(672, '581', 'The most species of Hummingbirds can be found on which continent? \r\n', 'South America', '', '2025-09-08 17:10:36'),
(673, '581', 'What is the deepest part of the Mariana Trench called? \r\n', 'Challenger Deep', '', '2025-09-08 17:10:36'),
(674, '581', 'What is the rarest type of gemstone on Earth?', 'Painite', '', '2025-09-08 17:10:36'),
(675, '583', 'What volcanic event is believed to have led to the demise of the Minoan civilization?\r\n', 'Thera Eruption', '', '2025-09-08 17:10:36'),
(676, '583', 'Which ancient civilization built the Temple of Karnak?!!!!!!', 'Egyptian', '', '2025-09-08 17:10:36'),
(677, '583', 'In German History, what year did  \"The Night of the Long Knives\" happen?', '1934', '1900, 1901, 1905', '2025-09-08 17:10:36'),
(678, '584', 'Question 12345', 'Sample 1', '', '2025-09-08 17:10:36'),
(679, '584', 'Question 2', 'Sample 2', '', '2025-09-08 17:10:36'),
(680, '584', 'Question 3', 'Sample 3', '', '2025-09-08 17:10:36'),
(681, '576', '/uploads/1754990931271.mp3', 'Back In Black', '', '2025-09-08 17:10:36'),
(682, '576', '/uploads/1754991129532.mp3', 'Jeremy', '', '2025-09-08 17:10:36'),
(683, '576', '/uploads/1754991412498.mp3', 'Somewhere With You', '', '2025-09-08 17:10:36'),
(684, '582', '/uploads/1754991887640.m4a', 'Wish You Were Here', '', '2025-09-08 17:10:36'),
(685, '582', '/uploads/1754992183449.m4a', 'Limelight', '', '2025-09-08 17:10:36'),
(686, '582', '/uploads/1754992363847.m4a', 'We\'re An American Band', '', '2025-09-08 17:10:36'),
(687, '585', '/uploads/Media1.mp4', 'Zootopia', '', '2025-09-08 17:10:36'),
(688, '585', '/uploads/Media2.mp4', 'Boy Erased', '', '2025-09-08 17:10:36'),
(689, '585', '/uploads/Media3.mp4', '13 Going On 30', '', '2025-09-08 17:10:36');

-- --------------------------------------------------------

--
-- Table structure for table `quiz_results`
--

CREATE TABLE `quiz_results` (
  `id` char(36) NOT NULL,
  `game_id` char(36) NOT NULL,
  `round_id` int(11) NOT NULL,
  `question_id` int(11) NOT NULL,
  `team_a_score` int(11) DEFAULT 0,
  `team_b_score` int(11) DEFAULT 0,
  `team_c_score` int(11) DEFAULT 0,
  `status` enum('inactive','completed') DEFAULT 'inactive',
  `saved_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rounds`
--

CREATE TABLE `rounds` (
  `id` int(11) NOT NULL,
  `game_id` char(36) NOT NULL,
  `round_number` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `title` varchar(255) NOT NULL,
  `category` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rounds`
--

INSERT INTO `rounds` (`id`, `game_id`, `round_number`, `created_at`, `title`, `category`) VALUES
(1, 'aeea0442-6f72-4fd6-a381-2aaa215d5fb7', 1, '2025-08-31 09:14:00', 'Round 1', 'American History'),
(2, 'aeea0442-6f72-4fd6-a381-2aaa215d5fb7', 2, '2025-08-31 09:14:00', 'Round 2', 'Geography'),
(3, 'aeea0442-6f72-4fd6-a381-2aaa215d5fb7', 3, '2025-08-31 09:14:00', 'Round 3', 'Sports'),
(4, 'aeea0442-6f72-4fd6-a381-2aaa215d5fb7', 4, '2025-08-31 09:14:00', 'Round 4', 'Science & Tech'),
(5, 'aeea0442-6f72-4fd6-a381-2aaa215d5fb7', 5, '2025-08-31 09:14:00', 'Round 5', 'Who Am I?'),
(6, 'aeea0442-6f72-4fd6-a381-2aaa215d5fb7', 6, '2025-08-31 09:14:00', 'Round 6', 'Music Round'),
(7, 'aeea0442-6f72-4fd6-a381-2aaa215d5fb7', 7, '2025-08-31 09:14:00', 'Round 7', 'Arts & Literature'),
(8, 'aeea0442-6f72-4fd6-a381-2aaa215d5fb7', 8, '2025-08-31 09:14:00', 'Round 8', 'Random'),
(9, 'aeea0442-6f72-4fd6-a381-2aaa215d5fb7', 9, '2025-08-31 09:14:00', 'Round 9', 'Entertainment'),
(10, 'aeea0442-6f72-4fd6-a381-2aaa215d5fb7', 10, '2025-08-31 09:14:00', 'Round 10', 'Feud'),
(11, 'aeea0442-6f72-4fd6-a381-2aaa215d5fb7', 11, '2025-08-31 09:14:00', 'Round 11', 'Nature'),
(12, 'aeea0442-6f72-4fd6-a381-2aaa215d5fb7', 12, '2025-08-31 09:14:00', 'Round 12', 'Music Round'),
(13, 'aeea0442-6f72-4fd6-a381-2aaa215d5fb7', 13, '2025-08-31 09:14:00', 'Round 13', 'World History'),
(14, 'aeea0442-6f72-4fd6-a381-2aaa215d5fb7', 14, '2025-08-31 09:14:00', 'Round 14', 'Wager Round'),
(15, 'aeea0442-6f72-4fd6-a381-2aaa215d5fb7', 15, '2025-08-31 09:14:00', 'Round 15', 'Final Round'),
(16, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 1, '2025-09-07 11:07:38', 'Round 1', 'American History'),
(17, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 2, '2025-09-07 11:07:38', 'Round 2', 'Geography'),
(18, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 3, '2025-09-07 11:07:38', 'Round 3', 'Sports'),
(19, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 4, '2025-09-07 11:07:38', 'Round 4', 'Science & Tech'),
(20, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 5, '2025-09-07 11:07:38', 'Round 5', 'Who Am I?'),
(21, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 6, '2025-09-07 11:07:38', 'Round 6', 'Music Round'),
(22, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 7, '2025-09-07 11:07:38', 'Round 7', 'Arts & Literature'),
(23, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 8, '2025-09-07 11:07:38', 'Round 8', 'Random'),
(24, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 9, '2025-09-07 11:07:38', 'Round 9', 'Entertainment'),
(25, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 10, '2025-09-07 11:07:38', 'Round 10', 'Feud'),
(26, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 11, '2025-09-07 11:07:38', 'Round 11', 'Nature'),
(27, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 12, '2025-09-07 11:07:38', 'Round 12', 'Music Round'),
(28, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 13, '2025-09-07 11:07:38', 'Round 13', 'World History'),
(29, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 14, '2025-09-07 11:07:38', 'Round 14', 'Wager Round'),
(30, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 15, '2025-09-07 11:07:38', 'Round 15', 'Final Round'),
(31, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 1, '2025-09-07 11:07:39', 'Round 1', 'American History'),
(32, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 2, '2025-09-07 11:07:39', 'Round 2', 'Geography'),
(33, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 3, '2025-09-07 11:07:39', 'Round 3', 'Sports'),
(34, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 4, '2025-09-07 11:07:39', 'Round 4', 'Science & Tech'),
(35, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 5, '2025-09-07 11:07:39', 'Round 5', 'Who Am I?'),
(36, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 6, '2025-09-07 11:07:39', 'Round 6', 'Music'),
(37, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 7, '2025-09-07 11:07:39', 'Round 7', 'Arts & Literature'),
(38, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 8, '2025-09-07 11:07:39', 'Round 8', 'Random'),
(39, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 9, '2025-09-07 11:07:39', 'Round 9', 'Entertainment'),
(40, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 10, '2025-09-07 11:07:39', 'Round 10', 'Feud'),
(41, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 11, '2025-09-07 11:07:39', 'Round 11', 'Nature'),
(42, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 12, '2025-09-07 11:07:39', 'Round 12', 'Music'),
(43, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 13, '2025-09-07 11:07:39', 'Round 13', 'World History'),
(44, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 14, '2025-09-07 11:07:39', 'Round 14', 'Wager Round'),
(45, 'd90c7b31-5e78-49c2-862a-292afb6c9bf4', 15, '2025-09-07 11:07:39', 'Round 15', 'Name That Movie'),
(46, '5b8c1edd-5f18-4a5c-b57d-92cfebebfd4f', 1, '2025-09-07 11:08:48', 'Round 1', 'American History'),
(47, '5b8c1edd-5f18-4a5c-b57d-92cfebebfd4f', 2, '2025-09-07 11:08:48', 'Round 2', 'Geography'),
(48, '5b8c1edd-5f18-4a5c-b57d-92cfebebfd4f', 3, '2025-09-07 11:08:48', 'Round 3', 'Sports'),
(49, '5b8c1edd-5f18-4a5c-b57d-92cfebebfd4f', 4, '2025-09-07 11:08:48', 'Round 4', 'Science & Tech'),
(50, '5b8c1edd-5f18-4a5c-b57d-92cfebebfd4f', 5, '2025-09-07 11:08:48', 'Round 5', 'Who Am I?'),
(51, '5b8c1edd-5f18-4a5c-b57d-92cfebebfd4f', 6, '2025-09-07 11:08:48', 'Round 6', 'Music Round'),
(52, '5b8c1edd-5f18-4a5c-b57d-92cfebebfd4f', 7, '2025-09-07 11:08:48', 'Round 7', 'Arts & Literature'),
(53, '5b8c1edd-5f18-4a5c-b57d-92cfebebfd4f', 8, '2025-09-07 11:08:48', 'Round 8', 'Random'),
(54, '5b8c1edd-5f18-4a5c-b57d-92cfebebfd4f', 9, '2025-09-07 11:08:48', 'Round 9', 'Entertainment'),
(55, '5b8c1edd-5f18-4a5c-b57d-92cfebebfd4f', 10, '2025-09-07 11:08:48', 'Round 10', 'Feud'),
(56, '5b8c1edd-5f18-4a5c-b57d-92cfebebfd4f', 11, '2025-09-07 11:08:48', 'Round 11', 'Nature'),
(57, '5b8c1edd-5f18-4a5c-b57d-92cfebebfd4f', 12, '2025-09-07 11:08:48', 'Round 12', 'Music Round'),
(58, '5b8c1edd-5f18-4a5c-b57d-92cfebebfd4f', 13, '2025-09-07 11:08:48', 'Round 13', 'World History'),
(59, '5b8c1edd-5f18-4a5c-b57d-92cfebebfd4f', 14, '2025-09-07 11:08:48', 'Round 14', 'Wager Round'),
(60, '5b8c1edd-5f18-4a5c-b57d-92cfebebfd4f', 15, '2025-09-07 11:08:48', 'Round 15', 'Final Round'),
(61, 'f1528019-4527-42b1-93a3-e6b8fbb3243c', 1, '2025-09-07 11:18:26', 'Round 1', 'American History'),
(62, 'f1528019-4527-42b1-93a3-e6b8fbb3243c', 2, '2025-09-07 11:18:26', 'Round 2', 'Geography'),
(63, 'f1528019-4527-42b1-93a3-e6b8fbb3243c', 3, '2025-09-07 11:18:26', 'Round 3', 'Sports'),
(64, 'f1528019-4527-42b1-93a3-e6b8fbb3243c', 4, '2025-09-07 11:18:26', 'Round 4', 'Science & Tech'),
(65, 'f1528019-4527-42b1-93a3-e6b8fbb3243c', 5, '2025-09-07 11:18:26', 'Round 5', 'Who Am I?'),
(66, 'f1528019-4527-42b1-93a3-e6b8fbb3243c', 6, '2025-09-07 11:18:26', 'Round 6', 'Music Round'),
(67, 'f1528019-4527-42b1-93a3-e6b8fbb3243c', 7, '2025-09-07 11:18:26', 'Round 7', 'Arts & Literature'),
(68, 'f1528019-4527-42b1-93a3-e6b8fbb3243c', 8, '2025-09-07 11:18:26', 'Round 8', 'Random'),
(69, 'f1528019-4527-42b1-93a3-e6b8fbb3243c', 9, '2025-09-07 11:18:26', 'Round 9', 'Entertainment'),
(70, 'f1528019-4527-42b1-93a3-e6b8fbb3243c', 10, '2025-09-07 11:18:26', 'Round 10', 'Feud'),
(71, 'f1528019-4527-42b1-93a3-e6b8fbb3243c', 11, '2025-09-07 11:18:26', 'Round 11', 'Nature'),
(72, 'f1528019-4527-42b1-93a3-e6b8fbb3243c', 12, '2025-09-07 11:18:26', 'Round 12', 'Music Round'),
(73, 'f1528019-4527-42b1-93a3-e6b8fbb3243c', 13, '2025-09-07 11:18:26', 'Round 13', 'World History'),
(74, 'f1528019-4527-42b1-93a3-e6b8fbb3243c', 14, '2025-09-07 11:18:26', 'Round 14', 'Wager Round'),
(75, 'f1528019-4527-42b1-93a3-e6b8fbb3243c', 15, '2025-09-07 11:18:26', 'Round 15', 'Final Round'),
(76, '48', 1, '2025-09-07 11:18:26', 'Round 1', 'American History'),
(77, '48', 2, '2025-09-07 11:18:26', 'Round 2', 'Geography'),
(78, '48', 3, '2025-09-07 11:18:26', 'Round 3', 'Sports'),
(79, '48', 4, '2025-09-07 11:18:26', 'Round 4', 'Science & Tech'),
(80, '48', 5, '2025-09-07 11:18:26', 'Round 5', 'Who Am I?'),
(81, '48', 6, '2025-09-07 11:18:26', 'Round 6', 'Music Round'),
(82, '48', 7, '2025-09-07 11:18:26', 'Round 7', 'Arts & Literature'),
(83, '48', 8, '2025-09-07 11:18:26', 'Round 8', 'Random'),
(84, '48', 9, '2025-09-07 11:18:26', 'Round 9', 'Entertainment'),
(85, '48', 10, '2025-09-07 11:18:26', 'Round 10', 'Feud'),
(86, '48', 11, '2025-09-07 11:18:27', 'Round 11', 'Nature'),
(87, '48', 12, '2025-09-07 11:18:27', 'Round 12', 'Music Round'),
(88, '48', 13, '2025-09-07 11:18:27', 'Round 13', 'World History'),
(89, '48', 14, '2025-09-07 11:18:27', 'Round 14', 'Wager Round'),
(90, '48', 15, '2025-09-07 11:18:27', 'Round 15', 'Final Round'),
(91, 'a2d6353d-924e-4de5-a06b-1cc570bf23f2', 1, '2025-09-07 11:18:34', 'Round 1', 'American History'),
(92, 'a2d6353d-924e-4de5-a06b-1cc570bf23f2', 2, '2025-09-07 11:18:34', 'Round 2', 'Geography'),
(93, 'a2d6353d-924e-4de5-a06b-1cc570bf23f2', 3, '2025-09-07 11:18:34', 'Round 3', 'Sports'),
(94, 'a2d6353d-924e-4de5-a06b-1cc570bf23f2', 4, '2025-09-07 11:18:34', 'Round 4', 'Science & Tech'),
(95, 'a2d6353d-924e-4de5-a06b-1cc570bf23f2', 5, '2025-09-07 11:18:34', 'Round 5', 'Who Am I?'),
(96, 'a2d6353d-924e-4de5-a06b-1cc570bf23f2', 6, '2025-09-07 11:18:34', 'Round 6', 'Music Round'),
(97, 'a2d6353d-924e-4de5-a06b-1cc570bf23f2', 7, '2025-09-07 11:18:34', 'Round 7', 'Arts & Literature'),
(98, 'a2d6353d-924e-4de5-a06b-1cc570bf23f2', 8, '2025-09-07 11:18:34', 'Round 8', 'Random'),
(99, 'a2d6353d-924e-4de5-a06b-1cc570bf23f2', 9, '2025-09-07 11:18:34', 'Round 9', 'Entertainment'),
(100, 'a2d6353d-924e-4de5-a06b-1cc570bf23f2', 10, '2025-09-07 11:18:34', 'Round 10', 'Feud'),
(101, 'a2d6353d-924e-4de5-a06b-1cc570bf23f2', 11, '2025-09-07 11:18:34', 'Round 11', 'Nature'),
(102, 'a2d6353d-924e-4de5-a06b-1cc570bf23f2', 12, '2025-09-07 11:18:34', 'Round 12', 'Music Round'),
(103, 'a2d6353d-924e-4de5-a06b-1cc570bf23f2', 13, '2025-09-07 11:18:34', 'Round 13', 'World History'),
(104, 'a2d6353d-924e-4de5-a06b-1cc570bf23f2', 14, '2025-09-07 11:18:34', 'Round 14', 'Wager Round'),
(105, 'a2d6353d-924e-4de5-a06b-1cc570bf23f2', 15, '2025-09-07 11:18:34', 'Round 15', 'Final Round'),
(106, '766de059-3976-4318-9f97-9b026e873a3a', 1, '2025-09-07 11:21:24', 'Round 1', 'American History'),
(107, '766de059-3976-4318-9f97-9b026e873a3a', 2, '2025-09-07 11:21:24', 'Round 2', 'Geography'),
(108, '766de059-3976-4318-9f97-9b026e873a3a', 3, '2025-09-07 11:21:24', 'Round 3', 'Sports'),
(109, '766de059-3976-4318-9f97-9b026e873a3a', 4, '2025-09-07 11:21:24', 'Round 4', 'Science & Tech'),
(110, '766de059-3976-4318-9f97-9b026e873a3a', 5, '2025-09-07 11:21:24', 'Round 5', 'Who Am I?'),
(111, '766de059-3976-4318-9f97-9b026e873a3a', 6, '2025-09-07 11:21:24', 'Round 6', 'Music Round'),
(112, '766de059-3976-4318-9f97-9b026e873a3a', 7, '2025-09-07 11:21:24', 'Round 7', 'Arts & Literature'),
(113, '766de059-3976-4318-9f97-9b026e873a3a', 8, '2025-09-07 11:21:24', 'Round 8', 'Random'),
(114, '766de059-3976-4318-9f97-9b026e873a3a', 9, '2025-09-07 11:21:24', 'Round 9', 'Entertainment'),
(115, '766de059-3976-4318-9f97-9b026e873a3a', 10, '2025-09-07 11:21:24', 'Round 10', 'Feud'),
(116, '766de059-3976-4318-9f97-9b026e873a3a', 11, '2025-09-07 11:21:24', 'Round 11', 'Nature'),
(117, '766de059-3976-4318-9f97-9b026e873a3a', 12, '2025-09-07 11:21:24', 'Round 12', 'Music Round'),
(118, '766de059-3976-4318-9f97-9b026e873a3a', 13, '2025-09-07 11:21:24', 'Round 13', 'World History'),
(119, '766de059-3976-4318-9f97-9b026e873a3a', 14, '2025-09-07 11:21:24', 'Round 14', 'Wager Round'),
(120, '766de059-3976-4318-9f97-9b026e873a3a', 15, '2025-09-07 11:21:24', 'Round 15', 'Final Round'),
(121, '766de059-3976-4318-9f97-9b026e873a3a', 1, '2025-09-07 11:21:25', 'Round 1', 'American History'),
(122, '766de059-3976-4318-9f97-9b026e873a3a', 2, '2025-09-07 11:21:25', 'Round 2', 'Geography'),
(123, '766de059-3976-4318-9f97-9b026e873a3a', 3, '2025-09-07 11:21:25', 'Round 3', 'Sports'),
(124, '766de059-3976-4318-9f97-9b026e873a3a', 4, '2025-09-07 11:21:25', 'Round 4', 'Science & Tech'),
(125, '766de059-3976-4318-9f97-9b026e873a3a', 5, '2025-09-07 11:21:25', 'Round 5', 'Who Am I?'),
(126, '766de059-3976-4318-9f97-9b026e873a3a', 6, '2025-09-07 11:21:25', 'Round 6', 'Music'),
(127, '766de059-3976-4318-9f97-9b026e873a3a', 7, '2025-09-07 11:21:25', 'Round 7', 'Arts & Literature'),
(128, '766de059-3976-4318-9f97-9b026e873a3a', 8, '2025-09-07 11:21:25', 'Round 8', 'Random'),
(129, '766de059-3976-4318-9f97-9b026e873a3a', 9, '2025-09-07 11:21:25', 'Round 9', 'Entertainment'),
(130, '766de059-3976-4318-9f97-9b026e873a3a', 10, '2025-09-07 11:21:25', 'Round 10', 'Feud'),
(131, '766de059-3976-4318-9f97-9b026e873a3a', 11, '2025-09-07 11:21:25', 'Round 11', 'Nature'),
(132, '766de059-3976-4318-9f97-9b026e873a3a', 12, '2025-09-07 11:21:25', 'Round 12', 'Music'),
(133, '766de059-3976-4318-9f97-9b026e873a3a', 13, '2025-09-07 11:21:25', 'Round 13', 'World History'),
(134, '766de059-3976-4318-9f97-9b026e873a3a', 14, '2025-09-07 11:21:25', 'Round 14', 'Wager Round'),
(135, '766de059-3976-4318-9f97-9b026e873a3a', 15, '2025-09-07 11:21:25', 'Round 15', 'Name That Movie'),
(136, 'ba24a7ac-ee1a-474d-99fd-eed3904a0584', 1, '2025-09-07 11:21:30', 'Round 1', 'American History'),
(137, 'ba24a7ac-ee1a-474d-99fd-eed3904a0584', 2, '2025-09-07 11:21:30', 'Round 2', 'Geography'),
(138, 'ba24a7ac-ee1a-474d-99fd-eed3904a0584', 3, '2025-09-07 11:21:30', 'Round 3', 'Sports'),
(139, 'ba24a7ac-ee1a-474d-99fd-eed3904a0584', 4, '2025-09-07 11:21:30', 'Round 4', 'Science & Tech'),
(140, 'ba24a7ac-ee1a-474d-99fd-eed3904a0584', 5, '2025-09-07 11:21:30', 'Round 5', 'Who Am I?'),
(141, 'ba24a7ac-ee1a-474d-99fd-eed3904a0584', 6, '2025-09-07 11:21:30', 'Round 6', 'Music Round'),
(142, 'ba24a7ac-ee1a-474d-99fd-eed3904a0584', 7, '2025-09-07 11:21:30', 'Round 7', 'Arts & Literature'),
(143, 'ba24a7ac-ee1a-474d-99fd-eed3904a0584', 8, '2025-09-07 11:21:30', 'Round 8', 'Random'),
(144, 'ba24a7ac-ee1a-474d-99fd-eed3904a0584', 9, '2025-09-07 11:21:30', 'Round 9', 'Entertainment'),
(145, 'ba24a7ac-ee1a-474d-99fd-eed3904a0584', 10, '2025-09-07 11:21:30', 'Round 10', 'Feud'),
(146, 'ba24a7ac-ee1a-474d-99fd-eed3904a0584', 11, '2025-09-07 11:21:30', 'Round 11', 'Nature'),
(147, 'ba24a7ac-ee1a-474d-99fd-eed3904a0584', 12, '2025-09-07 11:21:30', 'Round 12', 'Music Round'),
(148, 'ba24a7ac-ee1a-474d-99fd-eed3904a0584', 13, '2025-09-07 11:21:30', 'Round 13', 'World History'),
(149, 'ba24a7ac-ee1a-474d-99fd-eed3904a0584', 14, '2025-09-07 11:21:30', 'Round 14', 'Wager Round'),
(150, 'ba24a7ac-ee1a-474d-99fd-eed3904a0584', 15, '2025-09-07 11:21:30', 'Round 15', 'Final Round'),
(151, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 1, '2025-09-07 11:22:47', 'Round 1', 'American History'),
(152, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 2, '2025-09-07 11:22:47', 'Round 2', 'Geography'),
(153, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 3, '2025-09-07 11:22:47', 'Round 3', 'Sports'),
(154, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 4, '2025-09-07 11:22:47', 'Round 4', 'Science & Tech'),
(155, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 5, '2025-09-07 11:22:47', 'Round 5', 'Who Am I?'),
(156, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 6, '2025-09-07 11:22:47', 'Round 6', 'Music Round'),
(157, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 7, '2025-09-07 11:22:47', 'Round 7', 'Arts & Literature'),
(158, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 8, '2025-09-07 11:22:47', 'Round 8', 'Random'),
(159, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 9, '2025-09-07 11:22:47', 'Round 9', 'Entertainment'),
(160, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 10, '2025-09-07 11:22:47', 'Round 10', 'Feud'),
(161, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 11, '2025-09-07 11:22:47', 'Round 11', 'Nature'),
(162, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 12, '2025-09-07 11:22:47', 'Round 12', 'Music Round'),
(163, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 13, '2025-09-07 11:22:47', 'Round 13', 'World History'),
(164, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 14, '2025-09-07 11:22:47', 'Round 14', 'Wager Round'),
(165, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 15, '2025-09-07 11:22:47', 'Round 15', 'Final Round'),
(166, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 1, '2025-09-07 11:22:48', 'Round 1', 'American History'),
(167, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 2, '2025-09-07 11:22:48', 'Round 2', 'Geography'),
(168, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 3, '2025-09-07 11:22:48', 'Round 3', 'Sports'),
(169, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 4, '2025-09-07 11:22:48', 'Round 4', 'Science & Tech'),
(170, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 5, '2025-09-07 11:22:48', 'Round 5', 'Who Am I?'),
(171, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 6, '2025-09-07 11:22:48', 'Round 6', 'Music'),
(172, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 7, '2025-09-07 11:22:48', 'Round 7', 'Arts & Literature'),
(173, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 8, '2025-09-07 11:22:48', 'Round 8', 'Random'),
(174, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 9, '2025-09-07 11:22:48', 'Round 9', 'Entertainment'),
(175, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 10, '2025-09-07 11:22:48', 'Round 10', 'Feud'),
(176, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 11, '2025-09-07 11:22:48', 'Round 11', 'Nature'),
(177, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 12, '2025-09-07 11:22:48', 'Round 12', 'Music'),
(178, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 13, '2025-09-07 11:22:48', 'Round 13', 'World History'),
(179, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 14, '2025-09-07 11:22:48', 'Round 14', 'Wager Round'),
(180, 'cca41624-5142-45d8-8cac-a4c3a2d81fef', 15, '2025-09-07 11:22:48', 'Round 15', 'Name That Movie'),
(181, '48276f87-1162-4a44-b5ca-917f9f891282', 1, '2025-09-07 11:22:52', 'Round 1', 'American History'),
(182, '48276f87-1162-4a44-b5ca-917f9f891282', 2, '2025-09-07 11:22:52', 'Round 2', 'Geography'),
(183, '48276f87-1162-4a44-b5ca-917f9f891282', 3, '2025-09-07 11:22:52', 'Round 3', 'Sports'),
(184, '48276f87-1162-4a44-b5ca-917f9f891282', 4, '2025-09-07 11:22:52', 'Round 4', 'Science & Tech'),
(185, '48276f87-1162-4a44-b5ca-917f9f891282', 5, '2025-09-07 11:22:52', 'Round 5', 'Who Am I?'),
(186, '48276f87-1162-4a44-b5ca-917f9f891282', 6, '2025-09-07 11:22:52', 'Round 6', 'Music Round'),
(187, '48276f87-1162-4a44-b5ca-917f9f891282', 7, '2025-09-07 11:22:52', 'Round 7', 'Arts & Literature'),
(188, '48276f87-1162-4a44-b5ca-917f9f891282', 8, '2025-09-07 11:22:52', 'Round 8', 'Random'),
(189, '48276f87-1162-4a44-b5ca-917f9f891282', 9, '2025-09-07 11:22:52', 'Round 9', 'Entertainment'),
(190, '48276f87-1162-4a44-b5ca-917f9f891282', 10, '2025-09-07 11:22:52', 'Round 10', 'Feud'),
(191, '48276f87-1162-4a44-b5ca-917f9f891282', 11, '2025-09-07 11:22:52', 'Round 11', 'Nature'),
(192, '48276f87-1162-4a44-b5ca-917f9f891282', 12, '2025-09-07 11:22:52', 'Round 12', 'Music Round'),
(193, '48276f87-1162-4a44-b5ca-917f9f891282', 13, '2025-09-07 11:22:52', 'Round 13', 'World History'),
(194, '48276f87-1162-4a44-b5ca-917f9f891282', 14, '2025-09-07 11:22:52', 'Round 14', 'Wager Round'),
(195, '48276f87-1162-4a44-b5ca-917f9f891282', 15, '2025-09-07 11:22:52', 'Round 15', 'Final Round'),
(196, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 1, '2025-09-07 11:30:25', 'Round 1', 'American History'),
(197, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 2, '2025-09-07 11:30:25', 'Round 2', 'Geography'),
(198, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 3, '2025-09-07 11:30:25', 'Round 3', 'Sports'),
(199, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 4, '2025-09-07 11:30:25', 'Round 4', 'Science & Tech'),
(200, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 5, '2025-09-07 11:30:25', 'Round 5', 'Who Am I?'),
(201, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 6, '2025-09-07 11:30:25', 'Round 6', 'Music Round'),
(202, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 7, '2025-09-07 11:30:25', 'Round 7', 'Arts & Literature'),
(203, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 8, '2025-09-07 11:30:25', 'Round 8', 'Random'),
(204, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 9, '2025-09-07 11:30:25', 'Round 9', 'Entertainment'),
(205, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 10, '2025-09-07 11:30:25', 'Round 10', 'Feud'),
(206, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 11, '2025-09-07 11:30:25', 'Round 11', 'Nature'),
(207, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 12, '2025-09-07 11:30:25', 'Round 12', 'Music Round'),
(208, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 13, '2025-09-07 11:30:25', 'Round 13', 'World History'),
(209, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 14, '2025-09-07 11:30:25', 'Round 14', 'Wager Round'),
(210, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 15, '2025-09-07 11:30:25', 'Round 15', 'Final Round'),
(211, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 1, '2025-09-07 11:30:26', 'Round 1', 'American History'),
(212, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 2, '2025-09-07 11:30:26', 'Round 2', 'Geography'),
(213, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 3, '2025-09-07 11:30:26', 'Round 3', 'Sports'),
(214, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 4, '2025-09-07 11:30:26', 'Round 4', 'Science & Tech'),
(215, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 5, '2025-09-07 11:30:26', 'Round 5', 'Who Am I?'),
(216, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 6, '2025-09-07 11:30:26', 'Round 6', 'Music'),
(217, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 7, '2025-09-07 11:30:26', 'Round 7', 'Arts & Literature'),
(218, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 8, '2025-09-07 11:30:26', 'Round 8', 'Random'),
(219, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 9, '2025-09-07 11:30:26', 'Round 9', 'Entertainment'),
(220, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 10, '2025-09-07 11:30:26', 'Round 10', 'Feud'),
(221, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 11, '2025-09-07 11:30:26', 'Round 11', 'Nature'),
(222, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 12, '2025-09-07 11:30:26', 'Round 12', 'Music'),
(223, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 13, '2025-09-07 11:30:26', 'Round 13', 'World History'),
(224, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 14, '2025-09-07 11:30:26', 'Round 14', 'Wager Round'),
(225, '550b15f7-08d2-442d-947a-d92e9cfc79f6', 15, '2025-09-07 11:30:26', 'Round 15', 'Name That Movie'),
(226, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 1, '2025-09-08 02:00:19', 'Round 1', 'American History'),
(227, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 2, '2025-09-08 02:00:19', 'Round 2', 'Geography'),
(228, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 3, '2025-09-08 02:00:19', 'Round 3', 'Sports'),
(229, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 4, '2025-09-08 02:00:19', 'Round 4', 'Science & Tech'),
(230, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 5, '2025-09-08 02:00:19', 'Round 5', 'Who Am I?'),
(231, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 6, '2025-09-08 02:00:19', 'Round 6', 'Music Round'),
(232, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 7, '2025-09-08 02:00:19', 'Round 7', 'Arts & Literature'),
(233, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 8, '2025-09-08 02:00:19', 'Round 8', 'Random'),
(234, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 9, '2025-09-08 02:00:19', 'Round 9', 'Entertainment'),
(235, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 10, '2025-09-08 02:00:19', 'Round 10', 'Feud'),
(236, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 11, '2025-09-08 02:00:19', 'Round 11', 'Nature'),
(237, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 12, '2025-09-08 02:00:19', 'Round 12', 'Music Round'),
(238, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 13, '2025-09-08 02:00:19', 'Round 13', 'World History'),
(239, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 14, '2025-09-08 02:00:19', 'Round 14', 'Wager Round'),
(240, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 15, '2025-09-08 02:00:19', 'Round 15', 'Final Round'),
(241, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 1, '2025-09-08 02:00:19', 'Round 1', 'American History'),
(242, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 2, '2025-09-08 02:00:19', 'Round 2', 'Geography'),
(243, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 3, '2025-09-08 02:00:19', 'Round 3', 'Sports'),
(244, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 4, '2025-09-08 02:00:19', 'Round 4', 'Science & Tech'),
(245, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 5, '2025-09-08 02:00:19', 'Round 5', 'Who Am I?'),
(246, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 6, '2025-09-08 02:00:19', 'Round 6', 'Music'),
(247, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 7, '2025-09-08 02:00:19', 'Round 7', 'Arts & Literature'),
(248, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 8, '2025-09-08 02:00:19', 'Round 8', 'Random'),
(249, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 9, '2025-09-08 02:00:19', 'Round 9', 'Entertainment'),
(250, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 10, '2025-09-08 02:00:19', 'Round 10', 'Feud'),
(251, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 11, '2025-09-08 02:00:19', 'Round 11', 'Nature'),
(252, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 12, '2025-09-08 02:00:19', 'Round 12', 'Music'),
(253, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 13, '2025-09-08 02:00:19', 'Round 13', 'World History'),
(254, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 14, '2025-09-08 02:00:19', 'Round 14', 'Wager Round'),
(255, '50f99693-05d1-4809-a9a5-c384ffb6ecac', 15, '2025-09-08 02:00:19', 'Round 15', 'Name That Movie'),
(256, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 1, '2025-09-08 02:06:54', 'Round 1', 'American History'),
(257, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 2, '2025-09-08 02:06:54', 'Round 2', 'Geography'),
(258, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 3, '2025-09-08 02:06:54', 'Round 3', 'Sports'),
(259, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 4, '2025-09-08 02:06:54', 'Round 4', 'Science & Tech'),
(260, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 5, '2025-09-08 02:06:54', 'Round 5', 'Who Am I?'),
(261, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 6, '2025-09-08 02:06:54', 'Round 6', 'Music Round'),
(262, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 7, '2025-09-08 02:06:54', 'Round 7', 'Arts & Literature'),
(263, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 8, '2025-09-08 02:06:54', 'Round 8', 'Random'),
(264, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 9, '2025-09-08 02:06:54', 'Round 9', 'Entertainment'),
(265, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 10, '2025-09-08 02:06:54', 'Round 10', 'Feud'),
(266, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 11, '2025-09-08 02:06:54', 'Round 11', 'Nature'),
(267, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 12, '2025-09-08 02:06:54', 'Round 12', 'Music Round'),
(268, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 13, '2025-09-08 02:06:54', 'Round 13', 'World History'),
(269, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 14, '2025-09-08 02:06:54', 'Round 14', 'Wager Round'),
(270, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 15, '2025-09-08 02:06:54', 'Round 15', 'Final Round'),
(271, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 1, '2025-09-08 02:06:55', 'Round 1', 'American History'),
(272, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 2, '2025-09-08 02:06:55', 'Round 2', 'Geography'),
(273, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 3, '2025-09-08 02:06:55', 'Round 3', 'Sports'),
(274, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 4, '2025-09-08 02:06:55', 'Round 4', 'Science & Tech'),
(275, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 5, '2025-09-08 02:06:55', 'Round 5', 'Who Am I?'),
(276, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 6, '2025-09-08 02:06:55', 'Round 6', 'Music'),
(277, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 7, '2025-09-08 02:06:55', 'Round 7', 'Arts & Literature'),
(278, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 8, '2025-09-08 02:06:55', 'Round 8', 'Random'),
(279, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 9, '2025-09-08 02:06:55', 'Round 9', 'Entertainment'),
(280, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 10, '2025-09-08 02:06:55', 'Round 10', 'Feud'),
(281, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 11, '2025-09-08 02:06:55', 'Round 11', 'Nature'),
(282, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 12, '2025-09-08 02:06:55', 'Round 12', 'Music'),
(283, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 13, '2025-09-08 02:06:55', 'Round 13', 'World History'),
(284, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 14, '2025-09-08 02:06:55', 'Round 14', 'Wager Round'),
(285, 'b7cadff0-04c4-4caa-9bc9-312b6886d8df', 15, '2025-09-08 02:06:55', 'Round 15', 'Name That Movie'),
(286, '95508912-56d5-4857-8412-10b18bec8a24', 1, '2025-09-08 02:27:46', 'Round 1', 'American History'),
(287, '95508912-56d5-4857-8412-10b18bec8a24', 2, '2025-09-08 02:27:46', 'Round 2', 'Geography'),
(288, '95508912-56d5-4857-8412-10b18bec8a24', 3, '2025-09-08 02:27:46', 'Round 3', 'Sports'),
(289, '95508912-56d5-4857-8412-10b18bec8a24', 4, '2025-09-08 02:27:46', 'Round 4', 'Science & Tech'),
(290, '95508912-56d5-4857-8412-10b18bec8a24', 5, '2025-09-08 02:27:46', 'Round 5', 'Who Am I?'),
(291, '95508912-56d5-4857-8412-10b18bec8a24', 6, '2025-09-08 02:27:46', 'Round 6', 'Music Round'),
(292, '95508912-56d5-4857-8412-10b18bec8a24', 7, '2025-09-08 02:27:46', 'Round 7', 'Arts & Literature'),
(293, '95508912-56d5-4857-8412-10b18bec8a24', 8, '2025-09-08 02:27:46', 'Round 8', 'Random'),
(294, '95508912-56d5-4857-8412-10b18bec8a24', 9, '2025-09-08 02:27:46', 'Round 9', 'Entertainment'),
(295, '95508912-56d5-4857-8412-10b18bec8a24', 10, '2025-09-08 02:27:46', 'Round 10', 'Feud'),
(296, '95508912-56d5-4857-8412-10b18bec8a24', 11, '2025-09-08 02:27:46', 'Round 11', 'Nature'),
(297, '95508912-56d5-4857-8412-10b18bec8a24', 12, '2025-09-08 02:27:46', 'Round 12', 'Music Round'),
(298, '95508912-56d5-4857-8412-10b18bec8a24', 13, '2025-09-08 02:27:46', 'Round 13', 'World History'),
(299, '95508912-56d5-4857-8412-10b18bec8a24', 14, '2025-09-08 02:27:46', 'Round 14', 'Wager Round'),
(300, '95508912-56d5-4857-8412-10b18bec8a24', 15, '2025-09-08 02:27:46', 'Round 15', 'Final Round'),
(301, '95508912-56d5-4857-8412-10b18bec8a24', 1, '2025-09-08 02:27:46', 'Round 1', 'American History'),
(302, '95508912-56d5-4857-8412-10b18bec8a24', 2, '2025-09-08 02:27:46', 'Round 2', 'Geography'),
(303, '95508912-56d5-4857-8412-10b18bec8a24', 3, '2025-09-08 02:27:46', 'Round 3', 'Sports'),
(304, '95508912-56d5-4857-8412-10b18bec8a24', 4, '2025-09-08 02:27:46', 'Round 4', 'Science & Tech'),
(305, '95508912-56d5-4857-8412-10b18bec8a24', 5, '2025-09-08 02:27:46', 'Round 5', 'Who Am I?'),
(306, '95508912-56d5-4857-8412-10b18bec8a24', 6, '2025-09-08 02:27:46', 'Round 6', 'Music'),
(307, '95508912-56d5-4857-8412-10b18bec8a24', 7, '2025-09-08 02:27:46', 'Round 7', 'Arts & Literature'),
(308, '95508912-56d5-4857-8412-10b18bec8a24', 8, '2025-09-08 02:27:46', 'Round 8', 'Random'),
(309, '95508912-56d5-4857-8412-10b18bec8a24', 9, '2025-09-08 02:27:46', 'Round 9', 'Entertainment'),
(310, '95508912-56d5-4857-8412-10b18bec8a24', 10, '2025-09-08 02:27:46', 'Round 10', 'Feud'),
(311, '95508912-56d5-4857-8412-10b18bec8a24', 11, '2025-09-08 02:27:46', 'Round 11', 'Nature'),
(312, '95508912-56d5-4857-8412-10b18bec8a24', 12, '2025-09-08 02:27:46', 'Round 12', 'Music'),
(313, '95508912-56d5-4857-8412-10b18bec8a24', 13, '2025-09-08 02:27:46', 'Round 13', 'World History'),
(314, '95508912-56d5-4857-8412-10b18bec8a24', 14, '2025-09-08 02:27:46', 'Round 14', 'Wager Round'),
(315, '95508912-56d5-4857-8412-10b18bec8a24', 15, '2025-09-08 02:27:46', 'Round 15', 'Name That Movie'),
(316, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 1, '2025-09-08 02:30:49', 'Round 1', 'American History'),
(317, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 2, '2025-09-08 02:30:49', 'Round 2', 'Geography'),
(318, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 3, '2025-09-08 02:30:49', 'Round 3', 'Sports'),
(319, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 4, '2025-09-08 02:30:49', 'Round 4', 'Science & Tech'),
(320, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 5, '2025-09-08 02:30:49', 'Round 5', 'Who Am I?'),
(321, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 6, '2025-09-08 02:30:49', 'Round 6', 'Music Round'),
(322, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 7, '2025-09-08 02:30:49', 'Round 7', 'Arts & Literature'),
(323, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 8, '2025-09-08 02:30:49', 'Round 8', 'Random'),
(324, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 9, '2025-09-08 02:30:49', 'Round 9', 'Entertainment'),
(325, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 10, '2025-09-08 02:30:49', 'Round 10', 'Feud'),
(326, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 11, '2025-09-08 02:30:49', 'Round 11', 'Nature'),
(327, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 12, '2025-09-08 02:30:49', 'Round 12', 'Music Round'),
(328, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 13, '2025-09-08 02:30:49', 'Round 13', 'World History'),
(329, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 14, '2025-09-08 02:30:49', 'Round 14', 'Wager Round'),
(330, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 15, '2025-09-08 02:30:49', 'Round 15', 'Final Round'),
(331, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 1, '2025-09-08 02:30:50', 'Round 1', 'American History'),
(332, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 2, '2025-09-08 02:30:50', 'Round 2', 'Geography'),
(333, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 3, '2025-09-08 02:30:50', 'Round 3', 'Sports'),
(334, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 4, '2025-09-08 02:30:50', 'Round 4', 'Science & Tech'),
(335, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 5, '2025-09-08 02:30:50', 'Round 5', 'Who Am I?'),
(336, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 6, '2025-09-08 02:30:50', 'Round 6', 'Music'),
(337, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 7, '2025-09-08 02:30:50', 'Round 7', 'Arts & Literature'),
(338, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 8, '2025-09-08 02:30:50', 'Round 8', 'Random'),
(339, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 9, '2025-09-08 02:30:50', 'Round 9', 'Entertainment'),
(340, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 10, '2025-09-08 02:30:50', 'Round 10', 'Feud'),
(341, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 11, '2025-09-08 02:30:50', 'Round 11', 'Nature'),
(342, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 12, '2025-09-08 02:30:50', 'Round 12', 'Music'),
(343, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 13, '2025-09-08 02:30:50', 'Round 13', 'World History'),
(344, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 14, '2025-09-08 02:30:50', 'Round 14', 'Wager Round'),
(345, '5789a8e6-4cb6-46cf-9c94-db317bd160b3', 15, '2025-09-08 02:30:50', 'Round 15', 'Name That Movie'),
(346, '5335e716-bd37-49d2-8946-c99026ed9eb8', 1, '2025-09-08 03:01:50', 'Round 1', 'American History'),
(347, '5335e716-bd37-49d2-8946-c99026ed9eb8', 2, '2025-09-08 03:01:50', 'Round 2', 'Geography'),
(348, '5335e716-bd37-49d2-8946-c99026ed9eb8', 3, '2025-09-08 03:01:50', 'Round 3', 'Sports'),
(349, '5335e716-bd37-49d2-8946-c99026ed9eb8', 4, '2025-09-08 03:01:50', 'Round 4', 'Science & Tech'),
(350, '5335e716-bd37-49d2-8946-c99026ed9eb8', 5, '2025-09-08 03:01:50', 'Round 5', 'Who Am I?'),
(351, '5335e716-bd37-49d2-8946-c99026ed9eb8', 6, '2025-09-08 03:01:50', 'Round 6', 'Music Round'),
(352, '5335e716-bd37-49d2-8946-c99026ed9eb8', 7, '2025-09-08 03:01:50', 'Round 7', 'Arts & Literature'),
(353, '5335e716-bd37-49d2-8946-c99026ed9eb8', 8, '2025-09-08 03:01:50', 'Round 8', 'Random'),
(354, '5335e716-bd37-49d2-8946-c99026ed9eb8', 9, '2025-09-08 03:01:50', 'Round 9', 'Entertainment'),
(355, '5335e716-bd37-49d2-8946-c99026ed9eb8', 10, '2025-09-08 03:01:50', 'Round 10', 'Feud'),
(356, '5335e716-bd37-49d2-8946-c99026ed9eb8', 11, '2025-09-08 03:01:50', 'Round 11', 'Nature'),
(357, '5335e716-bd37-49d2-8946-c99026ed9eb8', 12, '2025-09-08 03:01:50', 'Round 12', 'Music Round'),
(358, '5335e716-bd37-49d2-8946-c99026ed9eb8', 13, '2025-09-08 03:01:50', 'Round 13', 'World History'),
(359, '5335e716-bd37-49d2-8946-c99026ed9eb8', 14, '2025-09-08 03:01:50', 'Round 14', 'Wager Round'),
(360, '5335e716-bd37-49d2-8946-c99026ed9eb8', 15, '2025-09-08 03:01:50', 'Round 15', 'Final Round'),
(361, '5335e716-bd37-49d2-8946-c99026ed9eb8', 1, '2025-09-08 03:01:50', 'Round 1', 'American History'),
(362, '5335e716-bd37-49d2-8946-c99026ed9eb8', 2, '2025-09-08 03:01:50', 'Round 2', 'Geography'),
(363, '5335e716-bd37-49d2-8946-c99026ed9eb8', 3, '2025-09-08 03:01:50', 'Round 3', 'Sports'),
(364, '5335e716-bd37-49d2-8946-c99026ed9eb8', 4, '2025-09-08 03:01:50', 'Round 4', 'Science & Tech'),
(365, '5335e716-bd37-49d2-8946-c99026ed9eb8', 5, '2025-09-08 03:01:50', 'Round 5', 'Who Am I?'),
(366, '5335e716-bd37-49d2-8946-c99026ed9eb8', 6, '2025-09-08 03:01:50', 'Round 6', 'Music'),
(367, '5335e716-bd37-49d2-8946-c99026ed9eb8', 7, '2025-09-08 03:01:50', 'Round 7', 'Arts & Literature'),
(368, '5335e716-bd37-49d2-8946-c99026ed9eb8', 8, '2025-09-08 03:01:50', 'Round 8', 'Random'),
(369, '5335e716-bd37-49d2-8946-c99026ed9eb8', 9, '2025-09-08 03:01:50', 'Round 9', 'Entertainment'),
(370, '5335e716-bd37-49d2-8946-c99026ed9eb8', 10, '2025-09-08 03:01:50', 'Round 10', 'Feud'),
(371, '5335e716-bd37-49d2-8946-c99026ed9eb8', 11, '2025-09-08 03:01:50', 'Round 11', 'Nature'),
(372, '5335e716-bd37-49d2-8946-c99026ed9eb8', 12, '2025-09-08 03:01:50', 'Round 12', 'Music'),
(373, '5335e716-bd37-49d2-8946-c99026ed9eb8', 13, '2025-09-08 03:01:50', 'Round 13', 'World History'),
(374, '5335e716-bd37-49d2-8946-c99026ed9eb8', 14, '2025-09-08 03:01:50', 'Round 14', 'Wager Round'),
(375, '5335e716-bd37-49d2-8946-c99026ed9eb8', 15, '2025-09-08 03:01:50', 'Round 15', 'Name That Movie'),
(376, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 1, '2025-09-08 03:08:41', 'Round 1', 'American History'),
(377, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 2, '2025-09-08 03:08:41', 'Round 2', 'Geography'),
(378, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 3, '2025-09-08 03:08:41', 'Round 3', 'Sports'),
(379, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 4, '2025-09-08 03:08:41', 'Round 4', 'Science & Tech'),
(380, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 5, '2025-09-08 03:08:41', 'Round 5', 'Who Am I?'),
(381, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 6, '2025-09-08 03:08:41', 'Round 6', 'Music Round'),
(382, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 7, '2025-09-08 03:08:41', 'Round 7', 'Arts & Literature'),
(383, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 8, '2025-09-08 03:08:41', 'Round 8', 'Random'),
(384, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 9, '2025-09-08 03:08:41', 'Round 9', 'Entertainment'),
(385, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 10, '2025-09-08 03:08:41', 'Round 10', 'Feud'),
(386, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 11, '2025-09-08 03:08:41', 'Round 11', 'Nature'),
(387, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 12, '2025-09-08 03:08:41', 'Round 12', 'Music Round'),
(388, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 13, '2025-09-08 03:08:41', 'Round 13', 'World History'),
(389, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 14, '2025-09-08 03:08:41', 'Round 14', 'Wager Round'),
(390, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 15, '2025-09-08 03:08:41', 'Round 15', 'Final Round'),
(391, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 1, '2025-09-08 03:08:41', 'Round 1', 'American History'),
(392, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 2, '2025-09-08 03:08:41', 'Round 2', 'Geography'),
(393, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 3, '2025-09-08 03:08:41', 'Round 3', 'Sports'),
(394, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 4, '2025-09-08 03:08:41', 'Round 4', 'Science & Tech'),
(395, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 5, '2025-09-08 03:08:41', 'Round 5', 'Who Am I?'),
(396, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 6, '2025-09-08 03:08:41', 'Round 6', 'Music'),
(397, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 7, '2025-09-08 03:08:41', 'Round 7', 'Arts & Literature'),
(398, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 8, '2025-09-08 03:08:41', 'Round 8', 'Random'),
(399, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 9, '2025-09-08 03:08:41', 'Round 9', 'Entertainment'),
(400, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 10, '2025-09-08 03:08:41', 'Round 10', 'Feud'),
(401, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 11, '2025-09-08 03:08:41', 'Round 11', 'Nature'),
(402, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 12, '2025-09-08 03:08:41', 'Round 12', 'Music'),
(403, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 13, '2025-09-08 03:08:41', 'Round 13', 'World History'),
(404, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 14, '2025-09-08 03:08:41', 'Round 14', 'Wager Round'),
(405, 'ca48aa95-3e97-4cc3-8780-34ed71311a3b', 15, '2025-09-08 03:08:41', 'Round 15', 'Name That Movie'),
(406, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 1, '2025-09-08 03:19:42', 'Round 1', 'American History'),
(407, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 2, '2025-09-08 03:19:42', 'Round 2', 'Geography'),
(408, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 3, '2025-09-08 03:19:42', 'Round 3', 'Sports'),
(409, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 4, '2025-09-08 03:19:42', 'Round 4', 'Science & Tech'),
(410, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 5, '2025-09-08 03:19:42', 'Round 5', 'Who Am I?'),
(411, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 6, '2025-09-08 03:19:42', 'Round 6', 'Music Round'),
(412, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 7, '2025-09-08 03:19:42', 'Round 7', 'Arts & Literature'),
(413, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 8, '2025-09-08 03:19:42', 'Round 8', 'Random'),
(414, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 9, '2025-09-08 03:19:42', 'Round 9', 'Entertainment'),
(415, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 10, '2025-09-08 03:19:42', 'Round 10', 'Feud'),
(416, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 11, '2025-09-08 03:19:42', 'Round 11', 'Nature'),
(417, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 12, '2025-09-08 03:19:42', 'Round 12', 'Music Round'),
(418, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 13, '2025-09-08 03:19:42', 'Round 13', 'World History'),
(419, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 14, '2025-09-08 03:19:42', 'Round 14', 'Wager Round'),
(420, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 15, '2025-09-08 03:19:42', 'Round 15', 'Final Round'),
(421, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 1, '2025-09-08 03:19:42', 'Round 1', 'American History'),
(422, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 2, '2025-09-08 03:19:42', 'Round 2', 'Geography'),
(423, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 3, '2025-09-08 03:19:42', 'Round 3', 'Sports'),
(424, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 4, '2025-09-08 03:19:42', 'Round 4', 'Science & Tech'),
(425, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 5, '2025-09-08 03:19:42', 'Round 5', 'Who Am I?'),
(426, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 6, '2025-09-08 03:19:42', 'Round 6', 'Music'),
(427, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 7, '2025-09-08 03:19:42', 'Round 7', 'Arts & Literature'),
(428, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 8, '2025-09-08 03:19:42', 'Round 8', 'Random'),
(429, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 9, '2025-09-08 03:19:42', 'Round 9', 'Entertainment'),
(430, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 10, '2025-09-08 03:19:42', 'Round 10', 'Feud'),
(431, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 11, '2025-09-08 03:19:42', 'Round 11', 'Nature'),
(432, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 12, '2025-09-08 03:19:42', 'Round 12', 'Music'),
(433, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 13, '2025-09-08 03:19:42', 'Round 13', 'World History'),
(434, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 14, '2025-09-08 03:19:42', 'Round 14', 'Wager Round'),
(435, '973aa3ce-c156-455a-b02f-2d5300d21fa0', 15, '2025-09-08 03:19:42', 'Round 15', 'Name That Movie'),
(436, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 1, '2025-09-08 03:22:16', 'Round 1', 'American History'),
(437, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 2, '2025-09-08 03:22:16', 'Round 2', 'Geography'),
(438, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 3, '2025-09-08 03:22:16', 'Round 3', 'Sports'),
(439, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 4, '2025-09-08 03:22:16', 'Round 4', 'Science & Tech'),
(440, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 5, '2025-09-08 03:22:16', 'Round 5', 'Who Am I?'),
(441, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 6, '2025-09-08 03:22:16', 'Round 6', 'Music Round'),
(442, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 7, '2025-09-08 03:22:16', 'Round 7', 'Arts & Literature'),
(443, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 8, '2025-09-08 03:22:16', 'Round 8', 'Random'),
(444, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 9, '2025-09-08 03:22:16', 'Round 9', 'Entertainment'),
(445, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 10, '2025-09-08 03:22:16', 'Round 10', 'Feud'),
(446, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 11, '2025-09-08 03:22:16', 'Round 11', 'Nature'),
(447, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 12, '2025-09-08 03:22:16', 'Round 12', 'Music Round'),
(448, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 13, '2025-09-08 03:22:16', 'Round 13', 'World History'),
(449, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 14, '2025-09-08 03:22:16', 'Round 14', 'Wager Round'),
(450, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 15, '2025-09-08 03:22:16', 'Round 15', 'Final Round'),
(451, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 1, '2025-09-08 03:22:16', 'Round 1', 'American History'),
(452, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 2, '2025-09-08 03:22:16', 'Round 2', 'Geography'),
(453, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 3, '2025-09-08 03:22:16', 'Round 3', 'Sports'),
(454, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 4, '2025-09-08 03:22:16', 'Round 4', 'Science & Tech'),
(455, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 5, '2025-09-08 03:22:16', 'Round 5', 'Who Am I?'),
(456, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 6, '2025-09-08 03:22:16', 'Round 6', 'Music'),
(457, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 7, '2025-09-08 03:22:16', 'Round 7', 'Arts & Literature'),
(458, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 8, '2025-09-08 03:22:16', 'Round 8', 'Random'),
(459, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 9, '2025-09-08 03:22:16', 'Round 9', 'Entertainment'),
(460, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 10, '2025-09-08 03:22:16', 'Round 10', 'Feud'),
(461, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 11, '2025-09-08 03:22:16', 'Round 11', 'Nature'),
(462, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 12, '2025-09-08 03:22:16', 'Round 12', 'Music'),
(463, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 13, '2025-09-08 03:22:16', 'Round 13', 'World History'),
(464, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 14, '2025-09-08 03:22:16', 'Round 14', 'Wager Round'),
(465, 'babd1edc-8bc9-4037-8ab5-3d1e214370a0', 15, '2025-09-08 03:22:16', 'Round 15', 'Name That Movie'),
(466, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 1, '2025-09-08 04:28:21', 'Round 1', 'American History'),
(467, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 2, '2025-09-08 04:28:21', 'Round 2', 'Geography'),
(468, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 3, '2025-09-08 04:28:21', 'Round 3', 'Sports'),
(469, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 4, '2025-09-08 04:28:21', 'Round 4', 'Science & Tech'),
(470, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 5, '2025-09-08 04:28:21', 'Round 5', 'Who Am I?'),
(471, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 6, '2025-09-08 04:28:21', 'Round 6', 'Music Round'),
(472, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 7, '2025-09-08 04:28:21', 'Round 7', 'Arts & Literature'),
(473, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 8, '2025-09-08 04:28:21', 'Round 8', 'Random'),
(474, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 9, '2025-09-08 04:28:21', 'Round 9', 'Entertainment'),
(475, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 10, '2025-09-08 04:28:21', 'Round 10', 'Feud'),
(476, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 11, '2025-09-08 04:28:21', 'Round 11', 'Nature'),
(477, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 12, '2025-09-08 04:28:21', 'Round 12', 'Music Round'),
(478, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 13, '2025-09-08 04:28:21', 'Round 13', 'World History'),
(479, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 14, '2025-09-08 04:28:21', 'Round 14', 'Wager Round'),
(480, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 15, '2025-09-08 04:28:21', 'Round 15', 'Final Round'),
(481, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 1, '2025-09-08 04:28:21', 'Round 1', 'American History'),
(482, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 2, '2025-09-08 04:28:21', 'Round 2', 'Geography'),
(483, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 3, '2025-09-08 04:28:21', 'Round 3', 'Sports'),
(484, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 4, '2025-09-08 04:28:21', 'Round 4', 'Science & Tech'),
(485, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 5, '2025-09-08 04:28:21', 'Round 5', 'Who Am I?'),
(486, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 6, '2025-09-08 04:28:21', 'Round 6', 'Music'),
(487, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 7, '2025-09-08 04:28:21', 'Round 7', 'Arts & Literature'),
(488, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 8, '2025-09-08 04:28:21', 'Round 8', 'Random'),
(489, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 9, '2025-09-08 04:28:21', 'Round 9', 'Entertainment'),
(490, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 10, '2025-09-08 04:28:21', 'Round 10', 'Feud'),
(491, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 11, '2025-09-08 04:28:21', 'Round 11', 'Nature'),
(492, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 12, '2025-09-08 04:28:21', 'Round 12', 'Music'),
(493, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 13, '2025-09-08 04:28:21', 'Round 13', 'World History'),
(494, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 14, '2025-09-08 04:28:21', 'Round 14', 'Wager Round'),
(495, '2c7edceb-f080-4289-99f0-f4d4a3ec3337', 15, '2025-09-08 04:28:21', 'Round 15', 'Name That Movie'),
(496, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 1, '2025-09-08 04:29:11', 'Round 1', 'American History'),
(497, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 2, '2025-09-08 04:29:11', 'Round 2', 'Geography'),
(498, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 3, '2025-09-08 04:29:11', 'Round 3', 'Sports'),
(499, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 4, '2025-09-08 04:29:11', 'Round 4', 'Science & Tech'),
(500, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 5, '2025-09-08 04:29:11', 'Round 5', 'Who Am I?'),
(501, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 6, '2025-09-08 04:29:11', 'Round 6', 'Music Round'),
(502, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 7, '2025-09-08 04:29:11', 'Round 7', 'Arts & Literature'),
(503, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 8, '2025-09-08 04:29:11', 'Round 8', 'Random'),
(504, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 9, '2025-09-08 04:29:11', 'Round 9', 'Entertainment'),
(505, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 10, '2025-09-08 04:29:11', 'Round 10', 'Feud'),
(506, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 11, '2025-09-08 04:29:11', 'Round 11', 'Nature'),
(507, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 12, '2025-09-08 04:29:11', 'Round 12', 'Music Round'),
(508, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 13, '2025-09-08 04:29:11', 'Round 13', 'World History'),
(509, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 14, '2025-09-08 04:29:11', 'Round 14', 'Wager Round'),
(510, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 15, '2025-09-08 04:29:11', 'Round 15', 'Final Round'),
(511, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 1, '2025-09-08 04:29:11', 'Round 1', 'American History'),
(512, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 2, '2025-09-08 04:29:11', 'Round 2', 'Geography'),
(513, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 3, '2025-09-08 04:29:11', 'Round 3', 'Sports'),
(514, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 4, '2025-09-08 04:29:11', 'Round 4', 'Science & Tech'),
(515, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 5, '2025-09-08 04:29:11', 'Round 5', 'Who Am I?'),
(516, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 6, '2025-09-08 04:29:11', 'Round 6', 'Music'),
(517, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 7, '2025-09-08 04:29:11', 'Round 7', 'Arts & Literature'),
(518, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 8, '2025-09-08 04:29:11', 'Round 8', 'Random'),
(519, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 9, '2025-09-08 04:29:11', 'Round 9', 'Entertainment'),
(520, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 10, '2025-09-08 04:29:11', 'Round 10', 'Feud');
INSERT INTO `rounds` (`id`, `game_id`, `round_number`, `created_at`, `title`, `category`) VALUES
(521, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 11, '2025-09-08 04:29:11', 'Round 11', 'Nature'),
(522, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 12, '2025-09-08 04:29:11', 'Round 12', 'Music'),
(523, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 13, '2025-09-08 04:29:11', 'Round 13', 'World History'),
(524, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 14, '2025-09-08 04:29:11', 'Round 14', 'Wager Round'),
(525, '971e4ce8-a7a0-49f6-ba7b-6a54de66cfbc', 15, '2025-09-08 04:29:11', 'Round 15', 'Name That Movie'),
(526, '9997f065-e9a5-4d88-9133-461f2ed899ef', 1, '2025-09-08 05:18:26', 'Round 1', 'American History'),
(527, '9997f065-e9a5-4d88-9133-461f2ed899ef', 2, '2025-09-08 05:18:26', 'Round 2', 'Geography'),
(528, '9997f065-e9a5-4d88-9133-461f2ed899ef', 3, '2025-09-08 05:18:26', 'Round 3', 'Sports'),
(529, '9997f065-e9a5-4d88-9133-461f2ed899ef', 4, '2025-09-08 05:18:26', 'Round 4', 'Science & Tech'),
(530, '9997f065-e9a5-4d88-9133-461f2ed899ef', 5, '2025-09-08 05:18:26', 'Round 5', 'Who Am I?'),
(531, '9997f065-e9a5-4d88-9133-461f2ed899ef', 6, '2025-09-08 05:18:26', 'Round 6', 'Music Round'),
(532, '9997f065-e9a5-4d88-9133-461f2ed899ef', 7, '2025-09-08 05:18:26', 'Round 7', 'Arts & Literature'),
(533, '9997f065-e9a5-4d88-9133-461f2ed899ef', 8, '2025-09-08 05:18:26', 'Round 8', 'Random'),
(534, '9997f065-e9a5-4d88-9133-461f2ed899ef', 9, '2025-09-08 05:18:26', 'Round 9', 'Entertainment'),
(535, '9997f065-e9a5-4d88-9133-461f2ed899ef', 10, '2025-09-08 05:18:26', 'Round 10', 'Feud'),
(536, '9997f065-e9a5-4d88-9133-461f2ed899ef', 11, '2025-09-08 05:18:26', 'Round 11', 'Nature'),
(537, '9997f065-e9a5-4d88-9133-461f2ed899ef', 12, '2025-09-08 05:18:26', 'Round 12', 'Music Round'),
(538, '9997f065-e9a5-4d88-9133-461f2ed899ef', 13, '2025-09-08 05:18:26', 'Round 13', 'World History'),
(539, '9997f065-e9a5-4d88-9133-461f2ed899ef', 14, '2025-09-08 05:18:26', 'Round 14', 'Wager Round'),
(540, '9997f065-e9a5-4d88-9133-461f2ed899ef', 15, '2025-09-08 05:18:26', 'Round 15', 'Final Round'),
(541, '9997f065-e9a5-4d88-9133-461f2ed899ef', 1, '2025-09-08 05:18:26', 'Round 1', 'American History'),
(542, '9997f065-e9a5-4d88-9133-461f2ed899ef', 2, '2025-09-08 05:18:26', 'Round 2', 'Geography'),
(543, '9997f065-e9a5-4d88-9133-461f2ed899ef', 3, '2025-09-08 05:18:26', 'Round 3', 'Sports'),
(544, '9997f065-e9a5-4d88-9133-461f2ed899ef', 4, '2025-09-08 05:18:26', 'Round 4', 'Science & Tech'),
(545, '9997f065-e9a5-4d88-9133-461f2ed899ef', 5, '2025-09-08 05:18:26', 'Round 5', 'Who Am I?'),
(546, '9997f065-e9a5-4d88-9133-461f2ed899ef', 6, '2025-09-08 05:18:26', 'Round 6', 'Music'),
(547, '9997f065-e9a5-4d88-9133-461f2ed899ef', 7, '2025-09-08 05:18:26', 'Round 7', 'Arts & Literature'),
(548, '9997f065-e9a5-4d88-9133-461f2ed899ef', 8, '2025-09-08 05:18:26', 'Round 8', 'Random'),
(549, '9997f065-e9a5-4d88-9133-461f2ed899ef', 9, '2025-09-08 05:18:26', 'Round 9', 'Entertainment'),
(550, '9997f065-e9a5-4d88-9133-461f2ed899ef', 10, '2025-09-08 05:18:26', 'Round 10', 'Feud'),
(551, '9997f065-e9a5-4d88-9133-461f2ed899ef', 11, '2025-09-08 05:18:26', 'Round 11', 'Nature'),
(552, '9997f065-e9a5-4d88-9133-461f2ed899ef', 12, '2025-09-08 05:18:26', 'Round 12', 'Music'),
(553, '9997f065-e9a5-4d88-9133-461f2ed899ef', 13, '2025-09-08 05:18:26', 'Round 13', 'World History'),
(554, '9997f065-e9a5-4d88-9133-461f2ed899ef', 14, '2025-09-08 05:18:26', 'Round 14', 'Wager Round'),
(555, '9997f065-e9a5-4d88-9133-461f2ed899ef', 15, '2025-09-08 05:18:26', 'Round 15', 'Name That Movie'),
(556, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 1, '2025-09-08 09:10:36', 'Round 1', 'American History'),
(557, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 2, '2025-09-08 09:10:36', 'Round 2', 'Geography'),
(558, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 3, '2025-09-08 09:10:36', 'Round 3', 'Sports'),
(559, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 4, '2025-09-08 09:10:36', 'Round 4', 'Science & Tech'),
(560, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 5, '2025-09-08 09:10:36', 'Round 5', 'Who Am I?'),
(561, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 6, '2025-09-08 09:10:36', 'Round 6', 'Music Round'),
(562, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 7, '2025-09-08 09:10:36', 'Round 7', 'Arts & Literature'),
(563, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 8, '2025-09-08 09:10:36', 'Round 8', 'Random'),
(564, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 9, '2025-09-08 09:10:36', 'Round 9', 'Entertainment'),
(565, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 10, '2025-09-08 09:10:36', 'Round 10', 'Feud'),
(566, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 11, '2025-09-08 09:10:36', 'Round 11', 'Nature'),
(567, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 12, '2025-09-08 09:10:36', 'Round 12', 'Music Round'),
(568, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 13, '2025-09-08 09:10:36', 'Round 13', 'World History'),
(569, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 14, '2025-09-08 09:10:36', 'Round 14', 'Wager Round'),
(570, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 15, '2025-09-08 09:10:36', 'Round 15', 'Final Round'),
(571, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 1, '2025-09-08 09:10:36', 'Round 1', 'American History'),
(572, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 2, '2025-09-08 09:10:36', 'Round 2', 'Geography'),
(573, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 3, '2025-09-08 09:10:36', 'Round 3', 'Sports'),
(574, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 4, '2025-09-08 09:10:36', 'Round 4', 'Science & Tech'),
(575, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 5, '2025-09-08 09:10:36', 'Round 5', 'Who Am I?'),
(576, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 6, '2025-09-08 09:10:36', 'Round 6', 'Music'),
(577, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 7, '2025-09-08 09:10:36', 'Round 7', 'Arts & Literature'),
(578, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 8, '2025-09-08 09:10:36', 'Round 8', 'Random'),
(579, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 9, '2025-09-08 09:10:36', 'Round 9', 'Entertainment'),
(580, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 10, '2025-09-08 09:10:36', 'Round 10', 'Feud'),
(581, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 11, '2025-09-08 09:10:36', 'Round 11', 'Nature'),
(582, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 12, '2025-09-08 09:10:36', 'Round 12', 'Music'),
(583, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 13, '2025-09-08 09:10:36', 'Round 13', 'World History'),
(584, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 14, '2025-09-08 09:10:36', 'Round 14', 'Wager Round'),
(585, '6994ef1f-1ca6-4362-b0bb-0b91b7aebf89', 15, '2025-09-08 09:10:36', 'Round 15', 'Name That Movie');

-- --------------------------------------------------------

--
-- Table structure for table `wager_images`
--

CREATE TABLE `wager_images` (
  `id` int(11) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `type` enum('half','full') NOT NULL DEFAULT 'half',
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `wager_images`
--

INSERT INTO `wager_images` (`id`, `file_path`, `type`, `uploaded_at`) VALUES
(1, '/uploads/1748490728085-248-2483586_logo-facebook-instagram-whatsapp-logo-facebook-instagram-youtube.png', 'half', '2025-05-29 03:52:08'),
(2, '/uploads/1748490974787-17_Assassins-Creed.jpg', 'half', '2025-05-29 03:56:14'),
(3, '/uploads/1748491318859-47ac52a0afaf9635a496e2fe2f459b82.jpg', 'half', '2025-05-29 04:01:58'),
(4, '/uploads/1748491318899-47ac52a0afaf9635a496e2fe2f459b82.jpg', 'half', '2025-05-29 04:01:58'),
(5, '/uploads/1748491355235-6646.jpg', 'half', '2025-05-29 04:02:35'),
(6, '/uploads/1748491355266-6646.jpg', 'half', '2025-05-29 04:02:35'),
(7, '/uploads/1748491879739-170-1702142_translation-and-localization-translation-icon.png', 'half', '2025-05-29 04:11:19'),
(8, '/uploads/1748491879777-170-1702142_translation-and-localization-translation-icon.png', 'half', '2025-05-29 04:11:19'),
(9, '/uploads/1748492042839-47ac52a0afaf9635a496e2fe2f459b82.jpg', 'half', '2025-05-29 04:14:02'),
(10, '/uploads/1748492042892-47ac52a0afaf9635a496e2fe2f459b82.jpg', 'half', '2025-05-29 04:14:02'),
(11, 'uploads/1748508319467.jpgleft\0\0\0', 'half', '2025-05-29 08:45:19'),
(12, 'uploads/1748508319472.jpgright\0\0\0', 'half', '2025-05-29 08:45:19'),
(13, 'uploads/1748508377095.jpgleft\0B', 'half', '2025-05-29 08:46:17'),
(15, '1748509171299.jpg', 'half', '2025-05-29 08:59:31'),
(16, '1748509171305.jpg', 'half', '2025-05-29 08:59:31'),
(17, '1748509693149.jpg', 'half', '2025-05-29 09:08:13'),
(18, '1748509693155.jpg', 'half', '2025-05-29 09:08:13'),
(19, '1748516892118.jpg', 'half', '2025-05-29 11:08:12'),
(20, '1748516892122.jpg', 'half', '2025-05-29 11:08:12'),
(21, '1748569391361.jpg', 'half', '2025-05-30 01:43:11'),
(22, '1748569391366.jpg', 'half', '2025-05-30 01:43:11'),
(23, '1748572209933.jpg', 'half', '2025-05-30 02:30:09'),
(24, '1748578931093.jpg', 'half', '2025-05-30 04:22:11'),
(25, '1748578931098.jpg', 'half', '2025-05-30 04:22:11'),
(27, '1748580709547.png', 'half', '2025-05-30 04:51:49'),
(28, '1748592936326.jpg', 'half', '2025-05-30 08:15:36'),
(29, '1748592945875.jpg', 'half', '2025-05-30 08:15:45'),
(32, '1748594599115.jpg', 'half', '2025-05-30 08:43:19'),
(33, '1748594599120.jpg', 'half', '2025-05-30 08:43:19'),
(34, '1748752386152.jpg', 'half', '2025-06-01 04:33:06'),
(35, '1748752416381.jpg', 'half', '2025-06-01 04:33:36'),
(36, '1748752416385.jpg', 'half', '2025-06-01 04:33:36'),
(37, '1748752834219.jpg', 'half', '2025-06-01 04:40:34'),
(38, '1748753973961.jpg', 'half', '2025-06-01 04:59:33'),
(39, '1748753973964.jpg', 'half', '2025-06-01 04:59:33'),
(40, '1748753984361.jpg', 'half', '2025-06-01 04:59:44'),
(41, '1748832215150.jpg', 'half', '2025-06-02 02:43:35'),
(42, '1748832215159.jpg', 'half', '2025-06-02 02:43:35'),
(43, '1748832281581.png', 'half', '2025-06-02 02:44:41'),
(44, '1748835947438.jpg', 'half', '2025-06-02 03:45:47'),
(45, '1748837284789.jpg', 'half', '2025-06-02 04:08:04'),
(46, '1748838291840.jpg', 'half', '2025-06-02 04:24:51'),
(47, '1748838395917.jpg', 'half', '2025-06-02 04:26:35'),
(50, '1748839364658.jpg', 'half', '2025-06-02 04:42:44'),
(51, '1748839364662.jpg', 'half', '2025-06-02 04:42:44'),
(52, '1748839399590.jpg', 'half', '2025-06-02 04:43:19'),
(54, '1748839460599.jpg', 'half', '2025-06-02 04:44:20'),
(56, '1748839611908.jpg', 'half', '2025-06-02 04:46:51'),
(59, '1748839649514.jpg', 'half', '2025-06-02 04:47:29'),
(60, '1748839719280.jpg', 'half', '2025-06-02 04:48:39'),
(62, '1748839740759.jpg', 'half', '2025-06-02 04:49:01'),
(64, '1748840366832.jpg', 'half', '2025-06-02 04:59:26'),
(65, '1748840366834.jpg', 'half', '2025-06-02 04:59:26'),
(66, '1748840829328.jpg', 'half', '2025-06-02 05:07:09'),
(67, '1748840829356.jpg', 'half', '2025-06-02 05:07:09'),
(68, '1748840912401.jpg', 'half', '2025-06-02 05:08:32'),
(69, '1748840912428.jpg', 'half', '2025-06-02 05:08:32'),
(70, '1748850036013.jpg', 'half', '2025-06-02 07:40:36'),
(71, '1748850036007.jpg', 'half', '2025-06-02 07:40:36'),
(72, '1748850065316.jpg', 'half', '2025-06-02 07:41:05'),
(73, '1748850065308.jpg', 'half', '2025-06-02 07:41:05'),
(74, '1748850325394.jpg', 'half', '2025-06-02 07:45:25'),
(75, '1748850344429.jpg', 'half', '2025-06-02 07:45:44'),
(76, '1748850374859.jpg', 'half', '2025-06-02 07:46:14'),
(77, '1748850576856.jpg', 'half', '2025-06-02 07:49:36'),
(78, '1748850847487.jpg', 'half', '2025-06-02 07:54:07'),
(79, '1748850868150.jpg', 'half', '2025-06-02 07:54:28'),
(80, '1749004525448.jpg', 'half', '2025-06-04 02:35:25'),
(81, '1749004525453.jpg', 'half', '2025-06-04 02:35:25'),
(82, '1749004647861.jpg', 'half', '2025-06-04 02:37:27'),
(83, '1749004647866.jpg', 'half', '2025-06-04 02:37:27'),
(86, '1749005388739.jpg', 'half', '2025-06-04 02:49:48'),
(87, '1749119760043.jpg', 'half', '2025-06-05 10:36:00'),
(88, '1749119776724.jpg', 'half', '2025-06-05 10:36:16'),
(89, '1749119814699.jpg', 'half', '2025-06-05 10:36:54'),
(90, '1749286110036.jpg', 'half', '2025-06-07 08:48:30'),
(91, '1749286110040.jpg', 'half', '2025-06-07 08:48:30'),
(92, '1749286186058.jpg', 'half', '2025-06-07 08:49:46'),
(93, '1749286186062.jpg', 'half', '2025-06-07 08:49:46'),
(94, '1749286511227.jpg', 'half', '2025-06-07 08:55:11'),
(95, '1749361174536.jpg', 'half', '2025-06-08 05:39:34'),
(96, '1749361190570.jpg', 'half', '2025-06-08 05:39:50'),
(97, '1749361190577.jpg', 'half', '2025-06-08 05:39:50'),
(98, '1749361199297.jpg', 'half', '2025-06-08 05:39:59'),
(99, '1750741200266.jpg', 'half', '2025-06-24 05:00:00'),
(100, '1750741200266.jpg', 'half', '2025-06-24 05:00:00'),
(101, '1750741273881.jpg', 'half', '2025-06-24 05:01:13'),
(102, '1750741292963.jpg', 'half', '2025-06-24 05:01:32'),
(103, '1750760897743.jpg', 'half', '2025-06-24 10:28:17'),
(104, '1750760897746.png', 'half', '2025-06-24 10:28:17'),
(105, '1753521763632.png', 'half', '2025-07-26 09:22:43'),
(106, '1753521763632.png', 'half', '2025-07-26 09:22:43'),
(107, '1753592087383.png', 'half', '2025-07-27 04:54:47'),
(108, '1753592087389.png', 'full', '2025-07-27 04:54:47'),
(109, '1753594954891.png', 'half', '2025-07-27 05:42:34'),
(110, '1753594954893.png', 'half', '2025-07-27 05:42:34'),
(111, '1753594954927-full.jpg', 'full', '2025-07-27 05:42:35'),
(112, '1753595109572.png', 'half', '2025-07-27 05:45:09'),
(113, '1753595109573.png', 'half', '2025-07-27 05:45:09'),
(114, '1753595109630-full.jpg', 'full', '2025-07-27 05:45:09'),
(115, '1754724880820.jpg', 'half', '2025-08-09 07:34:40'),
(116, '1754724880823.jpg', 'half', '2025-08-09 07:34:40'),
(117, '1754724909926.jpg', 'half', '2025-08-09 07:35:09'),
(118, '1754724909928.jpg', 'half', '2025-08-09 07:35:09'),
(119, '1754724941119.jpg', 'half', '2025-08-09 07:35:41'),
(120, '1754724941124.jpg', 'half', '2025-08-09 07:35:41'),
(121, '1754724965139.jpg', 'half', '2025-08-09 07:36:05'),
(122, '1754724965141.jpg', 'half', '2025-08-09 07:36:05'),
(123, '1754724988921.png', 'half', '2025-08-09 07:36:28'),
(124, '1754724988924.png', 'half', '2025-08-09 07:36:28');

-- --------------------------------------------------------

--
-- Table structure for table `wager_submissions`
--

CREATE TABLE `wager_submissions` (
  `id` int(11) NOT NULL,
  `correct_answer` varchar(255) NOT NULL,
  `wrong_answer` varchar(255) NOT NULL,
  `wager_tags` varchar(100) NOT NULL,
  `image_id_left` int(11) DEFAULT NULL,
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `image_id_right` int(11) DEFAULT NULL,
  `image_id_full` int(11) NOT NULL,
  `round_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `wager_submissions`
--

INSERT INTO `wager_submissions` (`id`, `correct_answer`, `wrong_answer`, `wager_tags`, `image_id_left`, `submitted_at`, `image_id_right`, `image_id_full`, `round_id`) VALUES
(1, 'dwqdqw', 'fewfwefew', '', 1, '2025-05-29 03:52:08', NULL, 0, 31),
(2, 'dwqdqd', 'fewfewfwefew', '', 3, '2025-05-29 04:01:58', NULL, 0, 31),
(3, 'dwqdqd', 'fewfewfwefew', '', 4, '2025-05-29 04:01:58', NULL, 0, 31),
(4, 'dwqdwq', 'ggerhthh', '', 5, '2025-05-29 04:02:35', NULL, 0, 31),
(5, 'dwqdwq', 'ggerhthh', '', 6, '2025-05-29 04:02:35', NULL, 0, 31),
(6, 'sqs', 'swqdqwdqw', '', 7, '2025-05-29 04:11:19', NULL, 0, 31),
(7, 'sqs', 'swqdqwdqw', '', 8, '2025-05-29 04:11:19', NULL, 0, 31),
(8, 'dwqdwq', 'fewfwefew', '', 9, '2025-05-29 04:14:02', NULL, 0, 31),
(9, 'dwqdwq', 'fewfwefew', '', 10, '2025-05-29 04:14:02', NULL, 0, 31),
(10, 'aaaaaaaa', 'fewfwefwe', '', NULL, '2025-05-29 08:59:31', 10, 0, 31),
(11, 'dwqdqwd', 'fewfwefew', '', 44, '2025-05-29 09:08:13', NULL, 0, 31),
(12, 'dqwdwq', 'aaaaaaaa', '', NULL, '2025-05-29 11:08:12', 12, 0, 31),
(13, 'dwqdqwd', 'aaaaaaaaa', '', NULL, '2025-05-30 01:43:11', 13, 0, 31),
(17, 'aaaaaaaaa', 'aa', '', NULL, '2025-05-30 08:43:19', 17, 0, 31),
(18, 'dwqdq', 'aaaaaaaaaaaa', '', NULL, '2025-06-01 04:33:36', 18, 0, 31),
(19, 'fewfwef', 'aaaaaaaa', '', NULL, '2025-06-01 04:59:34', 19, 0, 31),
(20, 'sample sampl', 'sample sample', '', NULL, '2025-06-02 02:43:35', 43, 0, 31),
(24, 'sample', 'sample wrong answer 123546789', 'aaaaaaaaaaaa', 95, '2025-06-02 04:59:26', 88, 0, 31),
(26, 'dwqqw', 'fewwe', 'aaaa', 90, '2025-06-07 08:48:30', 26, 0, 31),
(27, 'Dokken - Dream Warriors', 'sample wrong answer 1111111111', 'rock, metal!!!!', 92, '2025-06-07 08:49:46', 27, 0, 31),
(28, 'dwqdwq', 'fewfewfew', 'dfwdwqdw', 96, '2025-06-08 05:39:50', 97, 0, 31),
(29, 'sample correct answer', 'sample correct answer', 'dwqdwd', 102, '2025-06-24 05:00:00', 101, 0, 31),
(30, 'Dokken - Dream Warriors 111111', 'Dokken - Dream Warriors 111111', 'Dokken - Dream Warriors 111111', 103, '2025-06-24 10:28:17', 104, 0, 31),
(31, 'Pillsbury', 'Fudgee Bar', 'None', 105, '2025-07-26 09:22:43', 106, 0, 31),
(32, 'Pillsbury', 'Monde', 'Bread', 107, '2025-07-27 04:54:47', 108, 0, 31),
(33, 'Pillsbury', 'BreadPan', 'None', 109, '2025-07-27 05:42:35', 110, 111, 31),
(34, 'Pillsbury', 'BreadPan', 'None', 112, '2025-07-27 05:45:09', 113, 114, 31);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `category_name` (`category_name`),
  ADD UNIQUE KEY `category_slug` (`category_slug`);

--
-- Indexes for table `choices`
--
ALTER TABLE `choices`
  ADD PRIMARY KEY (`id`),
  ADD KEY `question_id` (`question_id`);

--
-- Indexes for table `feud`
--
ALTER TABLE `feud`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `games`
--
ALTER TABLE `games`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auto_id` (`auto_id`);

--
-- Indexes for table `game_sessions`
--
ALTER TABLE `game_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_game_id` (`game_id`);

--
-- Indexes for table `images`
--
ALTER TABLE `images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `question_id` (`question_id`);

--
-- Indexes for table `images_music`
--
ALTER TABLE `images_music`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_images_music_question` (`music_question_id`);

--
-- Indexes for table `movies`
--
ALTER TABLE `movies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `movie_images`
--
ALTER TABLE `movie_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `movie_id` (`movie_id`);

--
-- Indexes for table `music_questions`
--
ALTER TABLE `music_questions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `questions`
--
ALTER TABLE `questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `fk_round` (`round_id`);

--
-- Indexes for table `quiz_questions`
--
ALTER TABLE `quiz_questions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `quiz_results`
--
ALTER TABLE `quiz_results`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_game_round_question` (`game_id`,`round_id`,`question_id`),
  ADD KEY `fk_qr_round` (`round_id`),
  ADD KEY `fk_qr_question` (`question_id`);

--
-- Indexes for table `rounds`
--
ALTER TABLE `rounds`
  ADD PRIMARY KEY (`id`),
  ADD KEY `game_id` (`game_id`);

--
-- Indexes for table `wager_images`
--
ALTER TABLE `wager_images`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wager_submissions`
--
ALTER TABLE `wager_submissions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `image_id` (`image_id_left`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `choices`
--
ALTER TABLE `choices`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `feud`
--
ALTER TABLE `feud`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `games`
--
ALTER TABLE `games`
  MODIFY `auto_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT for table `images`
--
ALTER TABLE `images`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=106;

--
-- AUTO_INCREMENT for table `images_music`
--
ALTER TABLE `images_music`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `movies`
--
ALTER TABLE `movies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=158;

--
-- AUTO_INCREMENT for table `movie_images`
--
ALTER TABLE `movie_images`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=140;

--
-- AUTO_INCREMENT for table `music_questions`
--
ALTER TABLE `music_questions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `questions`
--
ALTER TABLE `questions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=333;

--
-- AUTO_INCREMENT for table `quiz_questions`
--
ALTER TABLE `quiz_questions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=690;

--
-- AUTO_INCREMENT for table `rounds`
--
ALTER TABLE `rounds`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=586;

--
-- AUTO_INCREMENT for table `wager_images`
--
ALTER TABLE `wager_images`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=126;

--
-- AUTO_INCREMENT for table `wager_submissions`
--
ALTER TABLE `wager_submissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `choices`
--
ALTER TABLE `choices`
  ADD CONSTRAINT `choices_ibfk_1` FOREIGN KEY (`question_id`) REFERENCES `questions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `images`
--
ALTER TABLE `images`
  ADD CONSTRAINT `images_ibfk_1` FOREIGN KEY (`question_id`) REFERENCES `questions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `movie_images`
--
ALTER TABLE `movie_images`
  ADD CONSTRAINT `movie_images_ibfk_1` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`id`);

--
-- Constraints for table `questions`
--
ALTER TABLE `questions`
  ADD CONSTRAINT `questions_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `quiz_results`
--
ALTER TABLE `quiz_results`
  ADD CONSTRAINT `fk_qr_game` FOREIGN KEY (`game_id`) REFERENCES `games` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_qr_question` FOREIGN KEY (`question_id`) REFERENCES `quiz_questions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_qr_round` FOREIGN KEY (`round_id`) REFERENCES `rounds` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `wager_submissions`
--
ALTER TABLE `wager_submissions`
  ADD CONSTRAINT `wager_submissions_ibfk_1` FOREIGN KEY (`image_id_left`) REFERENCES `wager_images` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
