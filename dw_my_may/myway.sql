-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : ven. 15 mai 2026 à 12:01
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `myway`
--

-- --------------------------------------------------------

--
-- Structure de la table `abonnements`
--

CREATE TABLE `abonnements` (
  `id` int(11) NOT NULL,
  `utilisateur_id` int(11) NOT NULL,
  `type` enum('mensuel','trimestriel','annuel') NOT NULL,
  `reseau` varchar(100) NOT NULL,
  `prix_paye` decimal(8,3) NOT NULL,
  `tarif_type` enum('normal','etudiant') DEFAULT 'normal',
  `qr_data` text DEFAULT NULL,
  `statut` enum('actif','expire') DEFAULT 'actif',
  `date_debut` date NOT NULL,
  `date_fin` date NOT NULL,
  `cree_le` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `abonnements_formules`
--

CREATE TABLE `abonnements_formules` (
  `id` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `categorie` enum('mensuel','semestriel','annuel','etudiant','hebdo') NOT NULL,
  `prix` decimal(8,3) NOT NULL,
  `periode` varchar(30) NOT NULL,
  `badge_label` varchar(30) NOT NULL,
  `featured` tinyint(1) DEFAULT 0,
  `actif` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `abonnements_formules`
--

INSERT INTO `abonnements_formules` (`id`, `nom`, `categorie`, `prix`, `periode`, `badge_label`, `featured`, `actif`) VALUES
(1, 'Bus — 1 section', 'mensuel', 30.000, 'mois', 'Bus', 0, 1),
(2, 'Bus — 2 sections', 'mensuel', 40.000, 'mois', 'Bus', 0, 1),
(3, 'Bus — Réseau Général', 'mensuel', 90.000, 'mois', 'Bus', 0, 1),
(4, 'Métro — 1 Ligne', 'mensuel', 30.000, 'mois', 'Métro', 0, 1),
(5, 'Métro — Réseau Général', 'mensuel', 40.000, 'mois', 'Métro', 1, 1),
(6, 'TGM 1ère Classe', 'mensuel', 50.000, 'mois', 'TGM', 0, 1),
(7, 'TGM 2ème Classe', 'mensuel', 30.000, 'mois', 'TGM', 0, 1),
(8, 'Bus + Métro Réseau Général', 'mensuel', 110.000, 'mois', 'Combiné', 1, 1),
(9, 'Bus + Métro + TGM Tout Réseau', 'mensuel', 125.000, 'mois', 'Complet', 0, 1),
(10, 'Bus — 1 section (Annuel)', 'annuel', 300.000, 'an', 'Bus', 0, 1),
(11, 'Bus — Réseau Général (Annuel)', 'annuel', 900.000, 'an', 'Bus', 0, 1),
(12, 'Métro — 1 Ligne (Annuel)', 'annuel', 300.000, 'an', 'Métro', 0, 1),
(13, 'Métro — Réseau Général (Annuel)', 'annuel', 400.000, 'an', 'Métro', 1, 1),
(14, 'TGM 1ère Classe (Annuel)', 'annuel', 500.000, 'an', 'TGM', 0, 1),
(15, 'TGM 2ème Classe (Annuel)', 'annuel', 300.000, 'an', 'TGM', 0, 1),
(16, 'Bus + Métro Réseau (Annuel)', 'annuel', 1100.000, 'an', 'Combiné', 1, 1),
(17, 'Tout Réseau (Annuel)', 'annuel', 1250.000, 'an', 'Complet', 0, 1),
(18, 'Zone 1 — 1 section', 'hebdo', 5.000, 'semaine', 'Zone 1', 0, 1),
(19, 'Zone 2 — 2 sections', 'hebdo', 8.000, 'semaine', 'Zone 2', 1, 1),
(20, 'Zone 3 — 3 sections', 'hebdo', 12.000, 'semaine', 'Zone 3', 0, 1),
(21, 'TGM Hebdomadaire', 'hebdo', 6.500, 'semaine', 'TGM', 0, 1),
(22, 'Étudiant Bus — 1 section', 'etudiant', 24.000, 'mois', 'Étudiant', 0, 1),
(23, 'Étudiant Bus — Réseau Général', 'etudiant', 72.000, 'mois', 'Étudiant', 0, 1),
(24, 'Étudiant Métro — 1 Ligne', 'etudiant', 24.000, 'mois', 'Étudiant', 0, 1),
(25, 'Étudiant Métro — Réseau', 'etudiant', 32.000, 'mois', 'Étudiant', 1, 1),
(26, 'Étudiant Bus + Métro', 'etudiant', 88.000, 'mois', 'Étudiant', 1, 1);

-- --------------------------------------------------------

--
-- Structure de la table `arrets`
--

CREATE TABLE `arrets` (
  `id` int(11) NOT NULL,
  `ligne_id` int(11) NOT NULL,
  `nom` varchar(150) NOT NULL,
  `ordre` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `arrets`
--

INSERT INTO `arrets` (`id`, `ligne_id`, `nom`, `ordre`) VALUES
(1, 1, 'Tunis Marine', 1),
(2, 1, 'Place Barcelone', 2),
(3, 1, 'Palestine', 3),
(4, 1, 'Bab El Alioua', 4),
(5, 1, 'Jebel Jelloud', 5),
(6, 1, 'Bir El Kassaa', 6),
(7, 1, 'El Ouardia', 7),
(8, 1, 'El Mourouj 1', 8),
(9, 1, 'Mégrine', 9),
(10, 1, 'Mégrine Erriadh', 10),
(11, 1, 'Ben Arous', 11),
(12, 2, 'Tunis Marine', 1),
(13, 2, 'République', 2),
(14, 2, 'Place Barcelone', 3),
(15, 2, 'Montfleury', 4),
(16, 2, 'Bab Saadoun', 5),
(17, 2, 'El Manar', 6),
(18, 2, 'Khereddine Pacha', 7),
(19, 2, 'Cité Sportive', 8),
(20, 2, 'Les Jardins', 9),
(21, 2, 'Ain Zaghouan', 10),
(22, 2, 'Ariana Sogoma', 11),
(23, 2, 'Ariana', 12),
(24, 3, 'Tunis Marine', 1),
(25, 3, 'République', 2),
(26, 3, 'Place Barcelone', 3),
(27, 3, 'Bab Sidi Abdessalem', 4),
(28, 3, 'Hached', 5),
(29, 3, 'Gorjani', 6),
(30, 3, 'Bouchoucha', 7),
(31, 3, 'Cité El Khadra', 8),
(32, 3, 'Les Jasmins', 9),
(33, 3, 'El Mellassine', 10),
(34, 3, 'Sidi Bechir', 11),
(35, 3, 'Manouba', 12),
(36, 3, 'Ibn Khaldoun', 13),
(37, 4, 'Tunis Marine', 1),
(38, 4, 'Palestine', 2),
(39, 4, 'République', 3),
(40, 4, 'Place Barcelone', 4),
(41, 4, 'Bab Sidi Abdessalem', 5),
(42, 4, 'Hached', 6),
(43, 4, 'Gorjani', 7),
(44, 4, 'Bouchoucha', 8),
(45, 4, 'Cité El Khadra', 9),
(46, 4, 'Ibn Khaldoun', 10),
(47, 4, 'Monji Slim', 11),
(48, 4, 'Cité Jardins', 12),
(49, 4, 'Cité Ettahrir', 13),
(50, 4, 'Bardo', 14),
(51, 4, 'Cité El Intilaka', 15),
(52, 4, 'El Mourouj 4', 16),
(53, 4, 'Cité Ennasr', 17),
(54, 4, 'Manouba Université', 18),
(55, 4, 'Den Den', 19),
(56, 4, 'Kheireddine', 20),
(57, 5, 'Place Barcelone', 1),
(58, 5, 'Bab Sidi Abdessalem', 2),
(59, 5, 'Hached', 3),
(60, 5, 'Gorjani', 4),
(61, 5, 'Sidi Bechir', 5),
(62, 5, 'El Mellassine', 6),
(63, 5, 'Les Jasmins', 7),
(64, 5, 'Ettadhamen Nogra', 8),
(65, 5, 'Cité Ettadhamen', 9),
(66, 5, 'Intilaka', 10),
(67, 6, 'Tunis Marine', 1),
(68, 6, 'Place Barcelone', 2),
(69, 6, 'Palestine', 3),
(70, 6, 'Bab El Alioua', 4),
(71, 6, 'Jebel Jelloud', 5),
(72, 6, 'El Ouardia', 6),
(73, 6, 'Bir El Kassaa', 7),
(74, 6, 'El Mourouj 1', 8),
(75, 6, 'El Mourouj 2', 9),
(76, 6, 'El Mourouj 3', 10),
(77, 6, 'El Mourouj 4', 11),
(78, 7, 'Tunis Marine', 1),
(79, 7, 'Tunis Le Bac', 2),
(80, 7, 'La Goulette Vieille', 3),
(81, 7, 'La Goulette Casino', 4),
(82, 8, 'Tunis Marine', 1),
(83, 8, 'Tunis Le Bac', 2),
(84, 8, 'La Goulette Vieille', 3),
(85, 8, 'La Goulette Casino', 4),
(86, 8, 'La Goulette Neuve', 5),
(87, 8, 'Kheireddine', 6),
(88, 8, 'Le Kram', 7),
(89, 8, 'Carthage Salammbô', 8),
(90, 8, 'Carthage Dermech', 9),
(91, 8, 'Carthage Hannibal', 10),
(92, 8, 'Carthage Présidence', 11),
(93, 8, 'Carthage Byrsa', 12),
(94, 8, 'Amilcar', 13),
(95, 8, 'Gammarth', 14),
(96, 8, 'La Marsa Corniche', 15),
(97, 8, 'La Marsa Plage', 16),
(98, 70, 'Tunis Marine', 1),
(99, 70, 'Place Barcelone', 2),
(100, 70, 'Bab Souika', 3),
(101, 70, 'Bab Saadoun', 4),
(102, 70, 'Montfleury', 5),
(103, 70, 'Hay Ettahrir', 6),
(104, 70, 'Jebel Jelloud', 7),
(105, 70, 'Ben Arous', 8),
(106, 70, 'Ministère AE', 9),
(107, 64, 'Tunis Marine', 1),
(108, 64, 'Montfleury', 2),
(109, 64, 'Bab Saadoun', 3),
(110, 64, 'Cité Sportive', 4),
(111, 64, 'Aéroport Tunis Carthage', 5),
(112, 64, 'Charguia', 6),
(113, 80, 'Tunis Marine', 1),
(114, 80, 'Place Barcelone', 2),
(115, 80, 'Khereddine', 3),
(116, 80, 'Le Kram', 4),
(117, 80, 'Aéroport Tunis Carthage', 5),
(118, 59, 'Intilaka', 1),
(119, 59, 'Hay Ettadhamen', 2),
(120, 59, 'Ariana', 3),
(121, 59, 'Hay Ennasr', 4),
(122, 59, 'Charguia', 5),
(123, 59, 'Kalâat El Andalous', 6);

-- --------------------------------------------------------

--
-- Structure de la table `lignes`
--

CREATE TABLE `lignes` (
  `id` int(11) NOT NULL,
  `code` varchar(20) NOT NULL,
  `nom` varchar(200) NOT NULL,
  `type` enum('Bus','Metro','TGM') NOT NULL,
  `frequence` varchar(50) DEFAULT NULL,
  `actif` tinyint(1) DEFAULT 1,
  `cree_le` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `lignes`
--

INSERT INTO `lignes` (`id`, `code`, `nom`, `type`, `frequence`, `actif`, `cree_le`) VALUES
(1, 'M1', 'Métro 1 — Tunis Marine ↔ Ben Arous', 'Metro', NULL, 1, '2026-05-15 09:12:49'),
(2, 'M2', 'Métro 2 — Tunis Marine ↔ Ariana', 'Metro', NULL, 1, '2026-05-15 09:12:49'),
(3, 'M3', 'Métro 3 — Tunis Marine ↔ Ibn Khaldoun', 'Metro', NULL, 1, '2026-05-15 09:12:49'),
(4, 'M4', 'Métro 4 — Tunis Marine ↔ Kheireddine', 'Metro', NULL, 1, '2026-05-15 09:12:49'),
(5, 'M5', 'Métro 5 — Tunis Marine ↔ Intilaka', 'Metro', NULL, 1, '2026-05-15 09:12:49'),
(6, 'M6', 'Métro 6 — Tunis Marine ↔ El Mourouj 4', 'Metro', NULL, 1, '2026-05-15 09:12:49'),
(7, 'TGM1', 'TGM — Tunis Marine ↔ La Goulette Casino', 'TGM', NULL, 1, '2026-05-15 09:12:49'),
(8, 'TGM2', 'TGM — Tunis Marine ↔ La Marsa Plage', 'TGM', NULL, 1, '2026-05-15 09:12:49'),
(9, 'B23', 'Bus 23 — Slimene Kahia ↔ Borj El Amri', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(10, 'B_23', 'Bus /23 — Slimene Kahia ↔ Borj El Amri', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(11, 'Bb23', 'Bus ب23 — Slimene Kahia ↔ 20-mars', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(12, 'Bth23', 'Bus ث23 — Slimene Kahia ↔ Sidi Hamida', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(13, 'Bt23', 'Bus ت23 — Slimene Kahia ↔ Sidi Hamida', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(14, 'Bj23', 'Bus ج23 — Slimene Kahia ↔ Goraïa', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(15, 'Bkh23', 'Bus خ23 — Slimene Kahia ↔ Borj Ennour', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(16, 'Bh23', 'Bus ح23 — Slimene Kahia ↔ Sidi Medine', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(17, 'Btt23', 'Bus ط23 — Slimene Kahia ↔ Tilech / Ksar Jedid', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(18, 'B48', 'Bus 48 — Slimene Kahia ↔ Hay El Bessatine', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(19, 'B61', 'Bus 61 — Slimene Kahia ↔ Prison Mornaguia', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(20, 'B90', 'Bus 90 — Slimene Kahia ↔ Hay Eddaâ oua Telfza', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(21, 'B91', 'Bus 91 — Slimene Kahia ↔ Hay Hassene Belkhodja', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(22, 'B92', 'Bus 92 — Slimene Kahia ↔ Hay El Bortoukal', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(23, 'B87', 'Bus 87 — Slimene Kahia ↔ Maghira', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(24, 'B433', 'Bus 433 — Slimene Kahia ↔ Tayeb Mehiri', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(25, 'B489', 'Bus 489 — Slimene Kahia ↔ 20 Mars', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(26, 'B94', 'Bus 94 — Slimene Kahia ↔ Tbourba / Borj El Amri', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(27, 'B95', 'Bus 95 — Slimene Kahia ↔ Khaled Ibn El Oualid', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(28, 'B50', 'Bus 50 — Bab Alioua ↔ Charguia', 'Bus', '30 min', 1, '2026-05-15 09:12:49'),
(29, 'B65', 'Bus 65 — Bab Alioua ↔ Hay Ezzouhour 5', 'Bus', '20 min', 1, '2026-05-15 09:12:49'),
(30, 'B72', 'Bus 72 — Bab Alioua ↔ Hay Khaled Ibn El Oualid', 'Bus', '40 min', 1, '2026-05-15 09:12:49'),
(31, 'B78', 'Bus 78 — Bab Alioua ↔ El Omrane Supérieur', 'Bus', '40 min', 1, '2026-05-15 09:12:49'),
(32, 'B79', 'Bus 79 — Bab Alioua ↔ Hay El Mechti', 'Bus', '30 min', 1, '2026-05-15 09:12:49'),
(33, 'B116', 'Bus 116 — Bab Alioua ↔ Tbourba', 'Bus', '60 min', 1, '2026-05-15 09:12:49'),
(34, 'BB9', 'Bus ب9 — Barcelone ↔ Hay Thameur', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(35, 'BB10', 'Bus ب10 — Barcelone ↔ Cité Nouvelle', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(36, 'BB11', 'Bus ب11 — Barcelone ↔ Jasminettes', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(37, 'BB12', 'Bus ب12 — Barcelone ↔ Batata', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(38, 'BB13', 'Bus ب13 — Barcelone ↔ Port de Radès', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(39, 'BB14', 'Bus ب14 — Barcelone ↔ Mégrine Coteau', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(40, 'BB15', 'Bus ب15 — Barcelone ↔ Mégrine Chaker', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(41, 'BB16', 'Bus ب16 — Barcelone ↔ Cité Nouvelle 1', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(42, 'BB17', 'Bus ب17 — Barcelone ↔ Cité Nouvelle 2', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(43, 'BB18', 'Bus ب18 — Barcelone ↔ Cité Nouvelle 3', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(44, 'BB19', 'Bus ب19 — Barcelone ↔ Radès Forêt', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(45, 'BB20', 'Bus ب20 — Barcelone ↔ Mégrine Chaker', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(46, 'BB21', 'Bus ب21 — Barcelone ↔ Hôpital Brûlés', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(47, 'BB22', 'Bus ب22 — Barcelone ↔ Ben Arous', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(48, 'BB23', 'Bus ب23 — Barcelone ↔ Jasminettes', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(49, 'BB24', 'Bus ب24 — Barcelone ↔ Mornag', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(50, 'BB25', 'Bus ب25 — Barcelone ↔ Mornag via RN1', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(51, 'B24a', 'Bus 24 — Montazah ↔ Hay Esaâda', 'Bus', '20 min', 1, '2026-05-15 09:12:49'),
(52, 'B24b', 'Bus /24 — Montazah ↔ Hay El Almi', 'Bus', '60 min', 1, '2026-05-15 09:12:49'),
(53, 'B24c', 'Bus 24 — Montazah ↔ Oudna', 'Bus', '60 min', 1, '2026-05-15 09:12:49'),
(54, 'B24d', 'Bus 24 — Montazah ↔ Chida', 'Bus', '30 min', 1, '2026-05-15 09:12:49'),
(55, 'B24e', 'Bus 24 — Montazah ↔ Sidi Fraj', 'Bus', '85 min', 1, '2026-05-15 09:12:49'),
(56, 'B24f', 'Bus 24 — Montazah ↔ Hay Chahid', 'Bus', '30 min', 1, '2026-05-15 09:12:49'),
(57, 'B24g', 'Bus 24 — Montazah ↔ Hay Ennasr', 'Bus', '100 min', 1, '2026-05-15 09:12:49'),
(58, 'B24h', 'Bus 24 — Montazah ↔ Hay El Amel', 'Bus', '30 min', 1, '2026-05-15 09:12:49'),
(59, 'B44', 'Bus 44 — Intilaka ↔ Kalâat El Andalous', 'Bus', '40 min', 1, '2026-05-15 09:12:49'),
(60, 'B44b', 'Bus ب44 — Intilaka ↔ Hay Mongi Slim', 'Bus', '50 min', 1, '2026-05-15 09:12:49'),
(61, 'B44t', 'Bus ت44 — Intilaka ↔ Jabbas', 'Bus', '120 min', 1, '2026-05-15 09:12:49'),
(62, 'B48i', 'Bus أ48 — Intilaka ↔ Douar Hicher', 'Bus', '60 min', 1, '2026-05-15 09:12:49'),
(63, 'B57', 'Bus أ57 — Intilaka ↔ Ennahli (Gare routière)', 'Bus', '30 min', 1, '2026-05-15 09:12:49'),
(64, 'B5', 'Bus 5 — Tunis Marine ↔ Charguia', 'Bus', '40 min', 1, '2026-05-15 09:12:49'),
(65, 'B6', 'Bus 6 — Tunis Marine ↔ El Minaa', 'Bus', '90 min', 1, '2026-05-15 09:12:49'),
(66, 'B7', 'Bus 7 — Tunis Marine ↔ Hay Ennasr', 'Bus', '40 min', 1, '2026-05-15 09:12:49'),
(67, 'B8', 'Bus 8 — Tunis Marine ↔ Jebel Ahmar', 'Bus', '60 min', 1, '2026-05-15 09:12:49'),
(68, 'B9', 'Bus 9 — Tunis Marine ↔ Lac - Kram', 'Bus', '60 min', 1, '2026-05-15 09:12:49'),
(69, 'B10', 'Bus 10 — Tunis Marine ↔ 10-décembre', 'Bus', '30 min', 1, '2026-05-15 09:12:49'),
(70, 'B11', 'Bus 11 — Tunis Marine ↔ Ministère AE', 'Bus', '80 min', 1, '2026-05-15 09:12:49'),
(71, 'B12', 'Bus 12 — Tunis Marine ↔ El Omrane', 'Bus', '30 min', 1, '2026-05-15 09:12:49'),
(72, 'B13', 'Bus 13 — Tunis Marine ↔ Jardins El Menzah', 'Bus', '60 min', 1, '2026-05-15 09:12:49'),
(73, 'B15', 'Bus 15 — Tunis Marine ↔ Intilaka', 'Bus', '60 min', 1, '2026-05-15 09:12:49'),
(74, 'B16', 'Bus 16 — Tunis Marine ↔ Hay Ennasr', 'Bus', '40 min', 1, '2026-05-15 09:12:49'),
(75, 'B17', 'Bus 17 — Tunis Marine ↔ Kalâat El Andalous', 'Bus', '30 min', 1, '2026-05-15 09:12:49'),
(76, 'B18', 'Bus 18 — Tunis Marine ↔ Karya Jaafer', 'Bus', '120 min', 1, '2026-05-15 09:12:49'),
(77, 'B19', 'Bus 19 — Tunis Marine ↔ Université Manouba', 'Bus', '40 min', 1, '2026-05-15 09:12:49'),
(78, 'B20', 'Bus 20 — Tunis Marine ↔ El Marid', 'Bus', '10 min', 1, '2026-05-15 09:12:49'),
(79, 'B21', 'Bus 21 — Tunis Marine ↔ Place Sla', 'Bus', '40 min', 1, '2026-05-15 09:12:49'),
(80, 'B22', 'Bus 22 — Tunis Marine ↔ Aéroport Tunis Carthage', 'Bus', '30 min', 1, '2026-05-15 09:12:49'),
(81, 'B23tm', 'Bus 23 — Tunis Marine ↔ Charguia', 'Bus', '20 min', 1, '2026-05-15 09:12:49'),
(82, 'B20c', 'Bus 20 — Charguia ↔ Marsa - Gammarth', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(83, 'B27c', 'Bus 27 — Charguia ↔ Riadh Plage', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(84, 'B44c', 'Bus 44 — Charguia ↔ Jamaâ Oued Ellil', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(85, 'B514a', 'Bus 514 — Charguia ↔ Sidi Thabet', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(86, 'B514b', 'Bus 514 — Charguia ↔ Hay Ettadhamen', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(87, 'B18a', 'Bus 18 — Ariana ↔ Hay Mongi Slim', 'Bus', '40 min', 1, '2026-05-15 09:12:49'),
(88, 'B18ab', 'Bus 18ب — Ariana ↔ Sidi Salah', 'Bus', '20 min', 1, '2026-05-15 09:12:49'),
(89, 'B44aa', 'Bus 44أ — Ariana ↔ Kalâat El Andalous', 'Bus', '40 min', 1, '2026-05-15 09:12:49'),
(90, 'B47a', 'Bus 47أ — Ariana ↔ Menzah 9', 'Bus', '40 min', 1, '2026-05-15 09:12:49'),
(91, 'B460', 'Bus 460 — Ariana ↔ Manouba', 'Bus', '30 min', 1, '2026-05-15 09:12:49'),
(92, 'B10cg', 'Bus 10 — Carthage ↔ Marché Central', 'Bus', '45 min', 1, '2026-05-15 09:12:49'),
(93, 'B25a', 'Bus 25 — Carthage ↔ Farch El Anabi (a)', 'Bus', '20 min', 1, '2026-05-15 09:12:49'),
(94, 'B25b', 'Bus 25 — Carthage ↔ Farch El Anabi (b)', 'Bus', '60 min', 1, '2026-05-15 09:12:49'),
(95, 'B25c', 'Bus 25 — Carthage ↔ Farch El Anabi (c)', 'Bus', '60 min', 1, '2026-05-15 09:12:49'),
(96, 'B71', 'Bus 71 — Carthage ↔ Farch El Anabi', 'Bus', '90 min', 1, '2026-05-15 09:12:49'),
(97, 'B58', 'Bus 58 — Kheireddine ↔ Hay El Warda 2', 'Bus', '30 min', 1, '2026-05-15 09:12:49'),
(98, 'B93', 'Bus 93 — Kheireddine ↔ Sijoumi', 'Bus', '20 min', 1, '2026-05-15 09:12:49'),
(99, 'B96', 'Bus 96 — Kheireddine ↔ El Kabaa', 'Bus', '30 min', 1, '2026-05-15 09:12:49'),
(100, 'B97', 'Bus 97 — Kheireddine ↔ Hay Ennassim', 'Bus', '60 min', 1, '2026-05-15 09:12:49'),
(101, 'B98', 'Bus 98 — Kheireddine ↔ Jellou', 'Bus', '100 min', 1, '2026-05-15 09:12:49'),
(102, 'B16tb', 'Bus 16ب — Tbourba ↔ Kheireddine', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(103, 'B42tt', 'Bus 42ت — Tbourba ↔ Zone industrielle Manouba', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(104, 'B46', 'Bus 46 — Tbourba ↔ Borj Etoumi', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(105, 'B66', 'Bus 66 — Tbourba ↔ Eddakhla', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(106, 'B542', 'Bus 542 — Tbourba ↔ Charguia', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(107, 'B3a', 'Bus 3 — Ali Belhouane ↔ Kassar Said 2', 'Bus', '25 min', 1, '2026-05-15 09:12:49'),
(108, 'B3b', 'Bus 3 — Ali Belhouane ↔ Institut Hay Ettadhamen', 'Bus', '25 min', 1, '2026-05-15 09:12:49'),
(109, 'B14a', 'Bus 14 — Ali Belhouane ↔ El Omrane', 'Bus', '35 min', 1, '2026-05-15 09:12:49'),
(110, 'B14b', 'Bus 14 — Ali Belhouane ↔ Hay El Bessatine', 'Bus', '30 min', 1, '2026-05-15 09:12:49'),
(111, 'B16a', 'Bus 16 — Ali Belhouane ↔ Habibiya 2', 'Bus', '60 min', 1, '2026-05-15 09:12:49'),
(112, 'B16b', 'Bus 16 — Ali Belhouane ↔ Hay El Warda 2', 'Bus', '35 min', 1, '2026-05-15 09:12:49'),
(113, 'B16c', 'Bus 16 — Ali Belhouane ↔ Jellou', 'Bus', '50 min', 1, '2026-05-15 09:12:49'),
(114, 'B30', 'Bus 30 — Ali Belhouane ↔ Hay Ettahrir', 'Bus', '35 min', 1, '2026-05-15 09:12:49'),
(115, 'B31', 'Bus 31 — Ali Belhouane ↔ Qantara Batret', 'Bus', '120 min', 1, '2026-05-15 09:12:49'),
(116, 'B42a', 'Bus 42 — Ali Belhouane ↔ Tebourba', 'Bus', '20 min', 1, '2026-05-15 09:12:49'),
(117, 'B42b', 'Bus 42 — Ali Belhouane ↔ Mansoura', 'Bus', '70 min', 1, '2026-05-15 09:12:49'),
(118, 'B42c', 'Bus 42 — Ali Belhouane ↔ Zouibina', 'Bus', '40 min', 1, '2026-05-15 09:12:49'),
(119, 'B55', 'Bus 55 — Ali Belhouane ↔ Douar Hicher', 'Bus', '40 min', 1, '2026-05-15 09:12:49'),
(120, 'B56', 'Bus 56 — Ali Belhouane ↔ Hay Khaled Ibn El Oualid', 'Bus', '25 min', 1, '2026-05-15 09:12:49'),
(121, 'B64', 'Bus 64 — Ali Belhouane ↔ Hay Ettahrir', 'Bus', '30 min', 1, '2026-05-15 09:12:49'),
(122, 'B68', 'Bus 68 — Ali Belhouane ↔ Hay 18 Janvier', 'Bus', '45 min', 1, '2026-05-15 09:12:49'),
(123, 'B6d', 'Bus 6 — 10-décembre ↔ Sidi Sefiane', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(124, 'B6db', 'Bus 6ب — 10-décembre ↔ Hay El Mallaha', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(125, 'B18td', 'Bus 18ت — 10-décembre ↔ Carthage', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(126, 'B27d', 'Bus 27 — 10-décembre ↔ Riadh Plage', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(127, 'B27da', 'Bus 27أ — 10-décembre ↔ Hay El Ghazala', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(128, 'B27dj', 'Bus 27ج — 10-décembre ↔ Sidi Omar', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(129, 'B44dj', 'Bus 44ج — 10-décembre ↔ Kalâat El Andalous', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(130, 'B47d', 'Bus 47 — 10-décembre ↔ La Goulette', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(131, 'B62d', 'Bus 62 — 10-décembre ↔ Hay El Bakri', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(132, 'B62da', 'Bus 62أ — 10-décembre ↔ Sidi Omar', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(133, 'B35', 'Bus 35 — 10-décembre ↔ Nour Jaafer', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(134, 'B16mn', 'Bus 16 — Manouba ↔ MS Manouba', 'Bus', '35 min', 1, '2026-05-15 09:12:49'),
(135, 'B32', 'Bus 32 — Sidi Hassine', 'Bus', '80 min', 1, '2026-05-15 09:12:49'),
(136, 'B36', 'Bus 36 — Ministère AE', 'Bus', '30 min', 1, '2026-05-15 09:12:49'),
(137, 'B37', 'Bus 37 — Borj Sédria', 'Bus', '60 min', 1, '2026-05-15 09:12:49'),
(138, 'B39', 'Bus 39 — Radès Forêt', 'Bus', '60 min', 1, '2026-05-15 09:12:49'),
(139, 'B40', 'Bus 40 — Institut Carthage', 'Bus', '40 min', 1, '2026-05-15 09:12:49'),
(140, 'B43', 'Bus 43 — Rabta', 'Bus', '20 min', 1, '2026-05-15 09:12:49'),
(141, 'B47mn', 'Bus 47 — Mennich Slim', 'Bus', '40 min', 1, '2026-05-15 09:12:49'),
(142, 'B49', 'Bus 49 — Hôpital Tebourba', 'Bus', '70 min', 1, '2026-05-15 09:12:49'),
(143, 'B52', 'Bus 52 — Carthage', 'Bus', '40 min', 1, '2026-05-15 09:12:49'),
(144, 'B54a', 'Bus 54 — Institut Carthage', 'Bus', '80 min', 1, '2026-05-15 09:12:49'),
(145, 'B54b', 'Bus 54 — El Mourouj 5', 'Bus', '40 min', 1, '2026-05-15 09:12:49'),
(146, 'B154a', 'Bus 154 — Hay Esaâda (a)', 'Bus', '30 min', 1, '2026-05-15 09:12:49'),
(147, 'B154b', 'Bus 154 — Hay Esaâda (b)', 'Bus', '170 min', 1, '2026-05-15 09:12:49'),
(148, 'B74a', 'Bus 74 — Tunis Marine', 'Bus', '100 min', 1, '2026-05-15 09:12:49'),
(149, 'B74b', 'Bus 74 — Bab Saadoun', 'Bus', '100 min', 1, '2026-05-15 09:12:49'),
(150, 'B81a', 'Bus 81 — El Mourouj 6+4', 'Bus', '60 min', 1, '2026-05-15 09:12:49'),
(151, 'B81b', 'Bus 81 — El Mourouj 5', 'Bus', '15 min', 1, '2026-05-15 09:12:49'),
(152, 'B84', 'Bus 84 — Mghira', 'Bus', '80 min', 1, '2026-05-15 09:12:49'),
(153, 'B85', 'Bus 85 — Mghira', 'Bus', '90 min', 1, '2026-05-15 09:12:49'),
(154, 'B86', 'Bus 86 — Mghira', 'Bus', '50 min', 1, '2026-05-15 09:12:49'),
(155, 'B147', 'Bus 147 — La Goulette ↔ La Goulette (Port)', 'Bus', '50 min', 1, '2026-05-15 09:12:49'),
(156, 'B247', 'Bus 247 — Riadh Plage', 'Bus', '40 min', 1, '2026-05-15 09:12:49'),
(157, 'B410', 'Bus 410 — Slimene Kahia', 'Bus', '60 min', 1, '2026-05-15 09:12:49'),
(158, 'B527', 'Bus 527 — Hay El Ghazala', 'Bus', '30 min', 1, '2026-05-15 09:12:49'),
(159, 'B1527', 'Bus 1527 — Karya Jaafer', 'Bus', '30 min', 1, '2026-05-15 09:12:49'),
(160, 'B574', 'Bus 574 — Charguia', 'Bus', '120 min', 1, '2026-05-15 09:12:49'),
(161, 'B3710', 'Bus 3710 — Borj Sédria', 'Bus', '30 min', 1, '2026-05-15 09:12:49'),
(162, 'B28t', 'Bus 28ت — Bellevue ↔ Centre Ville (via 5)', 'Bus', '60 min', 1, '2026-05-15 09:12:49'),
(163, 'B28s', 'Bus ص28 — Bellevue ↔ Centre Ville (via 9 Avril)', 'Bus', '60 min', 1, '2026-05-15 09:12:49'),
(164, 'B28th', 'Bus ث28 — Bellevue ↔ Salambo', 'Bus', '25 min', 1, '2026-05-15 09:12:49'),
(165, 'B21ma', 'Bus 21 — Mourouj ↔ Pétrefrise - Annabi', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(166, 'B21mb', 'Bus 21 — Mourouj ↔ Jebel Errasas', 'Bus', NULL, 1, '2026-05-15 09:12:49'),
(167, 'B21mc', 'Bus 21 — Mourouj ↔ Torha El Kadima', 'Bus', NULL, 1, '2026-05-15 09:12:49');

-- --------------------------------------------------------

--
-- Structure de la table `stations`
--

CREATE TABLE `stations` (
  `id` int(11) NOT NULL,
  `nom_station` varchar(100) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `stations`
--

INSERT INTO `stations` (`id`, `nom_station`) VALUES
(1, '10-décembre'),
(2, '20 Mars'),
(3, '20-mars'),
(4, 'Aéroport Tunis Carthage'),
(5, 'Ali Belhouane'),
(6, 'Ariana'),
(7, 'Bab Alioua'),
(8, 'Bab Saadoun'),
(9, 'Barcelone'),
(10, 'Batata'),
(11, 'Bellevue'),
(12, 'Ben Arous'),
(13, 'Borj El Amri'),
(14, 'Borj Ennour'),
(15, 'Borj Etoumi'),
(16, 'Borj Sédria'),
(17, 'Carthage'),
(18, 'Centre Ville (via 5)'),
(19, 'Centre Ville (via 9 Avril)'),
(20, 'Charguia'),
(21, 'Chida'),
(22, 'Cité Nouvelle'),
(23, 'Cité Nouvelle 1'),
(24, 'Cité Nouvelle 2'),
(25, 'Cité Nouvelle 3'),
(26, 'Douar Hicher'),
(27, 'Eddakhla'),
(28, 'El Kabaa'),
(29, 'El Marid'),
(30, 'El Minaa'),
(31, 'El Mourouj 4'),
(32, 'El Mourouj 5'),
(33, 'El Mourouj 6+4'),
(34, 'El Omrane'),
(35, 'El Omrane Supérieur'),
(36, 'Ennahli (Gare routière)'),
(37, 'Farch El Anabi'),
(38, 'Goraïa'),
(39, 'Habibiya 2'),
(40, 'Hay 18 Janvier'),
(41, 'Hay Chahid'),
(42, 'Hay Eddaâ oua Telfza'),
(43, 'Hay El Almi'),
(44, 'Hay El Amel'),
(45, 'Hay El Bakri'),
(46, 'Hay El Bessatine'),
(47, 'Hay El Bortoukal'),
(48, 'Hay El Ghazala'),
(49, 'Hay El Mallaha'),
(50, 'Hay El Mechti'),
(51, 'Hay El Warda 2'),
(52, 'Hay Ennasr'),
(53, 'Hay Ennassim'),
(54, 'Hay Esaâda'),
(55, 'Hay Ettadhamen'),
(56, 'Hay Ettahrir'),
(57, 'Hay Ezzouhour 5'),
(58, 'Hay Hassene Belkhodja'),
(59, 'Hay Khaled Ibn El Oualid'),
(60, 'Hay Mongi Slim'),
(61, 'Hay Thameur'),
(62, 'Hôpital Brûlés'),
(63, 'Hôpital Tebourba'),
(64, 'Ibn Khaldoun'),
(65, 'Institut Carthage'),
(66, 'Institut Hay Ettadhamen'),
(67, 'Intilaka'),
(68, 'Jabbas'),
(69, 'Jamaâ Oued Ellil'),
(70, 'Jardins El Menzah'),
(71, 'Jasminettes'),
(72, 'Jebel Ahmar'),
(73, 'Jebel Errasas'),
(74, 'Jellou'),
(75, 'Kalâat El Andalous'),
(76, 'Karya Jaafer'),
(77, 'Kassar Said 2'),
(78, 'Khaled Ibn El Oualid'),
(79, 'Kheireddine'),
(80, 'La Goulette'),
(81, 'La Goulette (Port)'),
(82, 'La Goulette Casino'),
(83, 'La Marsa Plage'),
(84, 'Lac - Kram'),
(85, 'Maghira'),
(86, 'Manouba'),
(87, 'Mansoura'),
(88, 'Marché Central'),
(89, 'Marsa - Gammarth'),
(90, 'Mégrine Chaker'),
(91, 'Mégrine Coteau'),
(92, 'Mennich Slim'),
(93, 'Menzah 9'),
(94, 'Mghira'),
(95, 'Ministère AE'),
(96, 'Montazah'),
(97, 'Mornag'),
(98, 'Mornag via RN1'),
(99, 'Mourouj'),
(100, 'MS Manouba'),
(101, 'Nour Jaafer'),
(102, 'Oudna'),
(103, 'Pétrefrise - Annabi'),
(104, 'Place Sla'),
(105, 'Port de Radès'),
(106, 'Prison Mornaguia'),
(107, 'Qantara Batret'),
(108, 'Rabta'),
(109, 'Radès Forêt'),
(110, 'Riadh Plage'),
(111, 'Salambo'),
(112, 'Sidi Fraj'),
(113, 'Sidi Hamida'),
(114, 'Sidi Hassine'),
(115, 'Sidi Medine'),
(116, 'Sidi Omar'),
(117, 'Sidi Salah'),
(118, 'Sidi Sefiane'),
(119, 'Sidi Thabet'),
(120, 'Sijoumi'),
(121, 'Slimene Kahia'),
(122, 'Tayeb Mehiri'),
(123, 'Tbourba'),
(124, 'Tbourba / Borj El Amri'),
(125, 'Tebourba'),
(126, 'Tilech / Ksar Jedid'),
(127, 'Torha El Kadima'),
(128, 'Tunis Marine'),
(129, 'Université Manouba'),
(130, 'Zone industrielle Manouba'),
(131, 'Zouibina'),
(132, 'Place Barcelone'),
(133, 'République'),
(134, 'Palestine'),
(135, 'Bab El Alioua'),
(136, 'Jebel Jelloud'),
(137, 'Bir El Kassaa'),
(138, 'El Ouardia'),
(139, 'El Mourouj 1'),
(140, 'Mégrine'),
(141, 'Mégrine Erriadh'),
(142, 'Ben Arous'),
(143, 'Montfleury'),
(144, 'El Manar'),
(145, 'Khereddine Pacha'),
(146, 'Cité Sportive'),
(147, 'Les Jardins'),
(148, 'Ain Zaghouan'),
(149, 'Ariana Sogoma'),
(150, 'Bab Sidi Abdessalem'),
(151, 'Hached'),
(152, 'Gorjani'),
(153, 'Bouchoucha'),
(154, 'Cité El Khadra'),
(155, 'Les Jasmins'),
(156, 'El Mellassine'),
(157, 'Sidi Bechir'),
(158, 'Manouba Métro'),
(159, 'Ibn Khaldoun Métro'),
(160, 'Monji Slim'),
(161, 'Cité Jardins'),
(162, 'Cité Ettahrir'),
(163, 'Bardo'),
(164, 'Cité El Intilaka'),
(165, 'Cité Ennasr'),
(166, 'Manouba Université'),
(167, 'Den Den'),
(168, 'Ettadhamen Nogra'),
(169, 'Cité Ettadhamen'),
(170, 'Tunis Le Bac'),
(171, 'La Goulette Vieille'),
(172, 'La Goulette Neuve'),
(173, 'Le Kram'),
(174, 'Carthage Salammbô'),
(175, 'Carthage Dermech'),
(176, 'Carthage Hannibal'),
(177, 'Carthage Présidence'),
(178, 'Carthage Byrsa'),
(179, 'Amilcar'),
(180, 'Gammarth'),
(181, 'La Marsa Corniche');

-- --------------------------------------------------------

--
-- Structure de la table `tarifs`
--

CREATE TABLE `tarifs` (
  `id` int(11) NOT NULL,
  `categorie` varchar(50) NOT NULL,
  `sous_categorie` varchar(100) NOT NULL,
  `validite` varchar(150) NOT NULL,
  `prix_mensuel` decimal(10,3) DEFAULT NULL,
  `prix_annuel` decimal(10,3) DEFAULT NULL,
  `prix_hebdo` decimal(10,3) DEFAULT NULL,
  `type_transport` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `tarifs`
--

INSERT INTO `tarifs` (`id`, `categorie`, `sous_categorie`, `validite`, `prix_mensuel`, `prix_annuel`, `prix_hebdo`, `type_transport`) VALUES
(1, 'mensuel', 'Bus', 'Ligne à 1 section', 30.000, NULL, NULL, 'Bus'),
(2, 'mensuel', 'Bus', 'Ligne à 2 sections', 40.000, NULL, NULL, 'Bus'),
(3, 'mensuel', 'Bus', 'Ligne à 3 sections', 60.000, NULL, NULL, 'Bus'),
(4, 'mensuel', 'Bus', 'Réseau à 1 ou 2 sections', 70.000, NULL, NULL, 'Bus'),
(5, 'mensuel', 'Bus', 'Réseau Général', 90.000, NULL, NULL, 'Bus'),
(6, 'mensuel', 'Metro', '1 Ligne', 30.000, NULL, NULL, 'Metro'),
(7, 'mensuel', 'Metro', 'Réseau Général', 40.000, NULL, NULL, 'Metro'),
(8, 'mensuel', 'TGM', '1ère Classe', 50.000, NULL, NULL, 'TGM'),
(9, 'mensuel', 'TGM', '2ème Classe', 30.000, NULL, NULL, 'TGM'),
(10, 'mensuel', 'Bus-Rabattement', '1 ligne Bus', 30.000, NULL, NULL, 'Bus'),
(11, 'mensuel', 'Bus-Rabattement', '2 lignes Bus', 40.000, NULL, NULL, 'Bus'),
(12, 'mensuel', 'Bus-Rabattement', '3 lignes Bus', 60.000, NULL, NULL, 'Bus'),
(13, 'mensuel', 'Bus+Metro', 'Ligne Bus 1 section + 1 ligne Métro', 45.000, NULL, NULL, 'Combine'),
(14, 'mensuel', 'Bus+Metro', 'Ligne Bus 2 sections + 1 ligne Métro', 55.000, NULL, NULL, 'Combine'),
(15, 'mensuel', 'Bus+Metro', 'Ligne Bus 3 sections + 1 ligne Métro', 75.000, NULL, NULL, 'Combine'),
(16, 'mensuel', 'Bus+Metro', 'Réseau Bus 1 ou 2 sections + 1 ligne Métro', 85.000, NULL, NULL, 'Combine'),
(17, 'mensuel', 'Bus+Metro', 'Réseau général Bus + 1 ligne Métro', 105.000, NULL, NULL, 'Combine'),
(18, 'mensuel', 'Bus+Metro', 'Ligne Bus 1 section + Réseau Métro', 50.000, NULL, NULL, 'Combine'),
(19, 'mensuel', 'Bus+Metro', 'Ligne Bus 2 sections + Réseau Métro', 60.000, NULL, NULL, 'Combine'),
(20, 'mensuel', 'Bus+Metro', 'Ligne Bus 3 sections + Réseau Métro', 80.000, NULL, NULL, 'Combine'),
(21, 'mensuel', 'Bus+Metro', 'Réseau Bus 1 ou 2 sections + Réseau Métro', 90.000, NULL, NULL, 'Combine'),
(22, 'mensuel', 'Bus+Metro', 'Réseau général Bus + Réseau Métro', 110.000, NULL, NULL, 'Combine'),
(23, 'mensuel', 'Bus+TGM', 'Ligne Bus 1 section + ligne TGM', 45.000, NULL, NULL, 'Combine'),
(24, 'mensuel', 'Bus+TGM', 'Ligne Bus 2 sections + ligne TGM', 55.000, NULL, NULL, 'Combine'),
(25, 'mensuel', 'Bus+TGM', 'Ligne Bus 3 sections + ligne TGM', 75.000, NULL, NULL, 'Combine'),
(26, 'mensuel', 'Bus+TGM', 'Réseau Bus 1 ou 2 sections + ligne TGM', 85.000, NULL, NULL, 'Combine'),
(27, 'mensuel', 'Bus+TGM', 'Réseau Général Bus + ligne TGM', 105.000, NULL, NULL, 'Combine'),
(28, 'mensuel', 'Metro+TGM', 'Ligne Métro + ligne TGM', 45.000, NULL, NULL, 'Combine'),
(29, 'mensuel', 'Metro+TGM', 'Réseau Général Métro + ligne TGM', 55.000, NULL, NULL, 'Combine'),
(30, 'mensuel', 'Bus+Metro+TGM', 'Réseau Général Bus + Réseau Général Métro + ligne TGM', 125.000, NULL, NULL, 'Combine'),
(31, 'annuel', 'Bus', 'Ligne à 1 section', NULL, 300.000, NULL, 'Bus'),
(32, 'annuel', 'Bus', 'Ligne à 2 sections', NULL, 400.000, NULL, 'Bus'),
(33, 'annuel', 'Bus', 'Ligne à 3 sections', NULL, 600.000, NULL, 'Bus'),
(34, 'annuel', 'Bus', 'Réseau à 1 ou 2 sections', NULL, 700.000, NULL, 'Bus'),
(35, 'annuel', 'Bus', 'Réseau Général', NULL, 900.000, NULL, 'Bus'),
(36, 'annuel', 'Metro', '1 Ligne', NULL, 300.000, NULL, 'Metro'),
(37, 'annuel', 'Metro', 'Réseau Général', NULL, 400.000, NULL, 'Metro'),
(38, 'annuel', 'TGM', '1ère Classe', NULL, 500.000, NULL, 'TGM'),
(39, 'annuel', 'TGM', '2ème Classe', NULL, 300.000, NULL, 'TGM'),
(40, 'annuel', 'Bus-Rabattement', '1 ligne Bus', NULL, 300.000, NULL, 'Bus'),
(41, 'annuel', 'Bus-Rabattement', '2 lignes Bus', NULL, 400.000, NULL, 'Bus'),
(42, 'annuel', 'Bus-Rabattement', '3 lignes Bus', NULL, 600.000, NULL, 'Bus'),
(43, 'annuel', 'Bus+Metro', 'Ligne Bus 1 section + 1 ligne Métro', NULL, 450.000, NULL, 'Combine'),
(44, 'annuel', 'Bus+Metro', 'Ligne Bus 2 sections + 1 ligne Métro', NULL, 550.000, NULL, 'Combine'),
(45, 'annuel', 'Bus+Metro', 'Ligne Bus 3 sections + 1 ligne Métro', NULL, 750.000, NULL, 'Combine'),
(46, 'annuel', 'Bus+Metro', 'Réseau Bus 1 ou 2 sections + 1 ligne Métro', NULL, 850.000, NULL, 'Combine'),
(47, 'annuel', 'Bus+Metro', 'Réseau général Bus + 1 ligne Métro', NULL, 1050.000, NULL, 'Combine'),
(48, 'annuel', 'Bus+Metro', 'Ligne Bus 1 section + Réseau Métro', NULL, 500.000, NULL, 'Combine'),
(49, 'annuel', 'Bus+Metro', 'Ligne Bus 2 sections + Réseau Métro', NULL, 600.000, NULL, 'Combine'),
(50, 'annuel', 'Bus+Metro', 'Ligne Bus 3 sections + Réseau Métro', NULL, 800.000, NULL, 'Combine'),
(51, 'annuel', 'Bus+Metro', 'Réseau Bus 1 ou 2 sections + Réseau Métro', NULL, 900.000, NULL, 'Combine'),
(52, 'annuel', 'Bus+Metro', 'Réseau général Bus + Réseau Métro', NULL, 1100.000, NULL, 'Combine'),
(53, 'annuel', 'Bus+TGM', 'Ligne Bus 1 section + ligne TGM', NULL, 450.000, NULL, 'Combine'),
(54, 'annuel', 'Bus+TGM', 'Ligne Bus 2 sections + ligne TGM', NULL, 550.000, NULL, 'Combine'),
(55, 'annuel', 'Bus+TGM', 'Ligne Bus 3 sections + ligne TGM', NULL, 750.000, NULL, 'Combine'),
(56, 'annuel', 'Bus+TGM', 'Réseau Bus 1 ou 2 sections + ligne TGM', NULL, 850.000, NULL, 'Combine'),
(57, 'annuel', 'Bus+TGM', 'Réseau Général Bus + ligne TGM', NULL, 1050.000, NULL, 'Combine'),
(58, 'annuel', 'Metro+TGM', 'Ligne Métro + ligne TGM', NULL, 450.000, NULL, 'Combine'),
(59, 'annuel', 'Metro+TGM', 'Réseau Général Métro + ligne TGM', NULL, 550.000, NULL, 'Combine'),
(60, 'annuel', 'Bus+Metro+TGM', 'Réseau Général Bus + Réseau Général Métro + ligne TGM', NULL, 1250.000, NULL, 'Combine'),
(61, 'hebdo', 'Bus', 'Zone 1 — 1 section', NULL, NULL, 5.000, 'Bus'),
(62, 'hebdo', 'Bus', 'Zone 2 — 2 sections', NULL, NULL, 8.000, 'Bus'),
(63, 'hebdo', 'Bus', 'Zone 3 — 3 sections', NULL, NULL, 12.000, 'Bus'),
(64, 'hebdo', 'TGM', 'Ligne TGM', NULL, NULL, 6.500, 'TGM');

-- --------------------------------------------------------

--
-- Structure de la table `tickets`
--

CREATE TABLE `tickets` (
  `id` int(11) NOT NULL,
  `code` varchar(30) NOT NULL,
  `utilisateur_id` int(11) NOT NULL,
  `ligne_id` int(11) DEFAULT NULL,
  `type` enum('unitaire','carnet10','mensuel','trimestriel','annuel') NOT NULL,
  `reseau` enum('Bus','Metro','TGM','Combine') NOT NULL,
  `prix_paye` decimal(8,3) NOT NULL,
  `tarif_type` enum('normal','etudiant','senior') DEFAULT 'normal',
  `qr_data` text DEFAULT NULL,
  `statut` enum('valide','expire','utilise') DEFAULT 'valide',
  `date_achat` datetime DEFAULT current_timestamp(),
  `date_expiration` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `tracking`
--

CREATE TABLE `tracking` (
  `id` int(11) NOT NULL,
  `vehicule_id` int(11) NOT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `vitesse` int(11) DEFAULT 0,
  `retard_min` int(11) DEFAULT 0,
  `capacite_pct` int(11) DEFAULT 0,
  `prochain_arret` varchar(100) DEFAULT NULL,
  `mis_a_jour` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `tracking`
--

INSERT INTO `tracking` (`id`, `vehicule_id`, `latitude`, `longitude`, `vitesse`, `retard_min`, `capacite_pct`, `prochain_arret`, `mis_a_jour`) VALUES
(1, 1, 36.8145000, 10.1732000, 45, 0, 65, 'Palestine', '2026-05-15 09:12:49'),
(2, 2, 36.7921000, 10.1934000, 38, 3, 78, 'El Ouardia', '2026-05-15 09:12:49'),
(3, 3, 36.8423000, 10.1756000, 52, 0, 45, 'Cité Sportive', '2026-05-15 09:12:49'),
(4, 4, 36.8195000, 10.1423000, 48, 0, 38, 'Ibn Khaldoun', '2026-05-15 09:12:49'),
(5, 5, 36.8178000, 10.1445000, 32, 5, 71, 'Les Jasmins', '2026-05-15 09:12:49'),
(6, 6, 36.7867000, 10.1890000, 44, 0, 49, 'El Mourouj 1', '2026-05-15 09:12:49'),
(7, 7, 36.8512000, 10.1234000, 75, 0, 40, 'La Goulette Casino', '2026-05-15 09:12:49'),
(8, 8, 36.8650000, 10.3200000, 80, 0, 45, 'Carthage Dermech', '2026-05-15 09:12:49'),
(9, 9, 36.8089000, 10.1367000, 30, 0, 68, 'Ben Arous', '2026-05-15 09:12:49'),
(10, 10, 36.8145000, 10.1501000, 25, 4, 85, 'Charguia', '2026-05-15 09:12:49');

-- --------------------------------------------------------

--
-- Structure de la table `utilisateurs`
--

CREATE TABLE `utilisateurs` (
  `id` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `telephone` varchar(20) DEFAULT NULL,
  `mot_de_passe` varchar(255) NOT NULL,
  `role` enum('user','admin') DEFAULT 'user',
  `statut_etudiant` enum('aucun','en_attente','valide','rejete') DEFAULT 'aucun',
  `carte_etudiant` varchar(255) DEFAULT NULL,
  `universite` varchar(150) DEFAULT NULL,
  `actif` tinyint(1) DEFAULT 1,
  `cree_le` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `utilisateurs`
--

INSERT INTO `utilisateurs` (`id`, `nom`, `email`, `telephone`, `mot_de_passe`, `role`, `statut_etudiant`, `carte_etudiant`, `universite`, `actif`, `cree_le`) VALUES
(1, 'Administrateur MYWAY', 'admin@myway.tn', '+216 71 904 894', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin', 'aucun', NULL, NULL, 1, '2026-05-15 09:12:49'),
(2, 'Mohamed Trabelsi', 'user@myway.tn', '+216 22 111 222', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'user', 'valide', NULL, 'Université de Tunis El Manar', 1, '2026-05-15 09:12:49'),
(3, 'Sana Ben Amor', 'sana@myway.tn', '+216 25 333 444', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'user', 'aucun', NULL, NULL, 1, '2026-05-15 09:12:49'),
(4, 'Amira Khedher', 'amira@myway.tn', '+216 26 555 666', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'user', 'en_attente', NULL, 'FST Tunis', 1, '2026-05-15 09:12:49'),
(5, 'azazfrazr', 'yassinhanna01@gmail.com', '87965412', '$2y$10$1SPJikO88tnYJjdq/7N0A.eqNVxHUaFYKLy0h41JpzR/D.xC/drLu', 'user', 'valide', 'carte_5_1778835631.jpg', 'UIT', 1, '2026-05-15 10:00:14');

-- --------------------------------------------------------

--
-- Structure de la table `vehicules`
--

CREATE TABLE `vehicules` (
  `id` int(11) NOT NULL,
  `numero` varchar(30) NOT NULL,
  `type` enum('Bus','Metro','TGM') NOT NULL,
  `capacite` int(11) NOT NULL,
  `ligne_id` int(11) DEFAULT NULL,
  `conducteur` varchar(100) DEFAULT NULL,
  `statut` enum('actif','en_panne','maintenance') DEFAULT 'actif',
  `cree_le` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `vehicules`
--

INSERT INTO `vehicules` (`id`, `numero`, `type`, `capacite`, `ligne_id`, `conducteur`, `statut`, `cree_le`) VALUES
(1, 'CITADIS-001', 'Metro', 266, 1, 'Ali Ben Salah', 'actif', '2026-05-15 09:12:49'),
(2, 'CITADIS-002', 'Metro', 266, 1, 'Nour Belhaj', 'actif', '2026-05-15 09:12:49'),
(3, 'CITADIS-003', 'Metro', 266, 2, 'Hedi Jouini', 'actif', '2026-05-15 09:12:49'),
(4, 'CITADIS-004', 'Metro', 266, 4, 'Rami Tlili', 'actif', '2026-05-15 09:12:49'),
(5, 'CITADIS-005', 'Metro', 266, 5, 'Kamel Bchir', 'actif', '2026-05-15 09:12:49'),
(6, 'CITADIS-006', 'Metro', 266, 6, 'Walid Mansour', 'actif', '2026-05-15 09:12:49'),
(7, 'TGM-201', 'TGM', 200, 7, 'Abdelaziz Nasr', 'actif', '2026-05-15 09:12:49'),
(8, 'TGM-202', 'TGM', 200, 8, 'Raouf Henchiri', 'actif', '2026-05-15 09:12:49'),
(9, 'BUS-A001', 'Bus', 80, 70, 'Ridha Ferchichi', 'actif', '2026-05-15 09:12:49'),
(10, 'BUS-A002', 'Bus', 80, 59, 'Slim Jerbi', 'actif', '2026-05-15 09:12:49'),
(11, 'BUS-A003', 'Bus', 80, 64, 'Aymen Dridi', 'actif', '2026-05-15 09:12:49'),
(12, 'BUS-A004', 'Bus', 80, 80, 'Tarek Baccouche', 'actif', '2026-05-15 09:12:49');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `abonnements`
--
ALTER TABLE `abonnements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `utilisateur_id` (`utilisateur_id`);

--
-- Index pour la table `abonnements_formules`
--
ALTER TABLE `abonnements_formules`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `arrets`
--
ALTER TABLE `arrets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ligne_id` (`ligne_id`);

--
-- Index pour la table `lignes`
--
ALTER TABLE `lignes`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `stations`
--
ALTER TABLE `stations`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `tarifs`
--
ALTER TABLE `tarifs`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `tickets`
--
ALTER TABLE `tickets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `utilisateur_id` (`utilisateur_id`),
  ADD KEY `ligne_id` (`ligne_id`);

--
-- Index pour la table `tracking`
--
ALTER TABLE `tracking`
  ADD PRIMARY KEY (`id`),
  ADD KEY `vehicule_id` (`vehicule_id`);

--
-- Index pour la table `utilisateurs`
--
ALTER TABLE `utilisateurs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Index pour la table `vehicules`
--
ALTER TABLE `vehicules`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `numero` (`numero`),
  ADD KEY `ligne_id` (`ligne_id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `abonnements`
--
ALTER TABLE `abonnements`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `abonnements_formules`
--
ALTER TABLE `abonnements_formules`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT pour la table `arrets`
--
ALTER TABLE `arrets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=124;

--
-- AUTO_INCREMENT pour la table `lignes`
--
ALTER TABLE `lignes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=168;

--
-- AUTO_INCREMENT pour la table `stations`
--
ALTER TABLE `stations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=182;

--
-- AUTO_INCREMENT pour la table `tarifs`
--
ALTER TABLE `tarifs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT pour la table `tickets`
--
ALTER TABLE `tickets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `tracking`
--
ALTER TABLE `tracking`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT pour la table `utilisateurs`
--
ALTER TABLE `utilisateurs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT pour la table `vehicules`
--
ALTER TABLE `vehicules`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `abonnements`
--
ALTER TABLE `abonnements`
  ADD CONSTRAINT `abonnements_ibfk_1` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateurs` (`id`);

--
-- Contraintes pour la table `arrets`
--
ALTER TABLE `arrets`
  ADD CONSTRAINT `arrets_ibfk_1` FOREIGN KEY (`ligne_id`) REFERENCES `lignes` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `tickets`
--
ALTER TABLE `tickets`
  ADD CONSTRAINT `tickets_ibfk_1` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateurs` (`id`),
  ADD CONSTRAINT `tickets_ibfk_2` FOREIGN KEY (`ligne_id`) REFERENCES `lignes` (`id`) ON DELETE SET NULL;

--
-- Contraintes pour la table `tracking`
--
ALTER TABLE `tracking`
  ADD CONSTRAINT `tracking_ibfk_1` FOREIGN KEY (`vehicule_id`) REFERENCES `vehicules` (`id`);

--
-- Contraintes pour la table `vehicules`
--
ALTER TABLE `vehicules`
  ADD CONSTRAINT `vehicules_ibfk_1` FOREIGN KEY (`ligne_id`) REFERENCES `lignes` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
