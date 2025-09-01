-- Adminer 5.3.0 MariaDB 10.6.22-MariaDB-0ubuntu0.22.04.1 dump

SET NAMES utf8;
SET time_zone = '+00:00';
SET foreign_key_checks = 0;
SET sql_mode = 'NO_AUTO_VALUE_ON_ZERO';

DROP TABLE IF EXISTS `badges`;
CREATE TABLE `badges` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `badge` varchar(155) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;


DROP TABLE IF EXISTS `cities`;
CREATE TABLE `cities` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `city` varchar(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;


DROP TABLE IF EXISTS `missions`;
CREATE TABLE `missions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `idcity` int(11) DEFAULT NULL,
  `idtype` int(11) NOT NULL DEFAULT 1,
  `importance` int(11) NOT NULL DEFAULT 100,
  `title` varchar(155) NOT NULL,
  `description` text NOT NULL,
  `idbadge` int(11) DEFAULT NULL,
  `points` int(11) NOT NULL,
  `showmap` int(1) NOT NULL DEFAULT 1,
  `location` varchar(155) NOT NULL,
  `qrcode` varchar(100) NOT NULL,
  `idquiz` int(11) DEFAULT NULL,
  `idsurvey` int(11) DEFAULT NULL,
  `specialcase` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idtype` (`idtype`),
  KEY `idcity` (`idcity`),
  KEY `idquiz` (`idquiz`),
  KEY `idbadge` (`idbadge`),
  KEY `idsurvey` (`idsurvey`),
  CONSTRAINT `missions_ibfk_1` FOREIGN KEY (`idcity`) REFERENCES `cities` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `missions_ibfk_2` FOREIGN KEY (`idquiz`) REFERENCES `quiz` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `missions_ibfk_3` FOREIGN KEY (`idbadge`) REFERENCES `badges` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `missions_ibfk_4` FOREIGN KEY (`idsurvey`) REFERENCES `surveys` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;


DROP TABLE IF EXISTS `quiz`;
CREATE TABLE `quiz` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `questions` text NOT NULL,
  `answers` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;


DROP TABLE IF EXISTS `surveys`;
CREATE TABLE `surveys` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `questions` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;


DROP TABLE IF EXISTS `usersbadges`;
CREATE TABLE `usersbadges` (
  `iduser` int(11) NOT NULL,
  `idbadge` int(11) NOT NULL,
  `n` int(11) NOT NULL DEFAULT 1,
  UNIQUE KEY `iduser_2` (`iduser`,`idbadge`),
  KEY `iduser` (`iduser`,`idbadge`),
  KEY `idbadge` (`idbadge`),
  CONSTRAINT `usersbadges_ibfk_1` FOREIGN KEY (`iduser`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `usersbadges_ibfk_2` FOREIGN KEY (`idbadge`) REFERENCES `badges` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;


SET NAMES utf8mb4;

DROP TABLE IF EXISTS `usersmissions`;
CREATE TABLE `usersmissions` (
  `iduser` int(11) NOT NULL,
  `idmission` int(11) NOT NULL,
  `info` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '\'\'',
  `confirmed` int(1) NOT NULL DEFAULT 1,
  UNIQUE KEY `iduser_2` (`iduser`,`idmission`),
  KEY `iduser` (`iduser`,`idmission`),
  KEY `idmission` (`idmission`),
  CONSTRAINT `usersmissions_ibfk_1` FOREIGN KEY (`idmission`) REFERENCES `missions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `usersmissions_ibfk_2` FOREIGN KEY (`iduser`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;


DROP TABLE IF EXISTS `userssurveys`;
CREATE TABLE `userssurveys` (
  `iduser` int(11) NOT NULL,
  `idsurvey` int(11) NOT NULL,
  `answers` text NOT NULL,
  `time` int(11) NOT NULL,
  UNIQUE KEY `iduser_2` (`iduser`,`idsurvey`),
  KEY `iduser` (`iduser`),
  KEY `idsurvey` (`idsurvey`),
  CONSTRAINT `userssurveys_ibfk_1` FOREIGN KEY (`iduser`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `userssurveys_ibfk_2` FOREIGN KEY (`idsurvey`) REFERENCES `surveys` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;


-- 2025-09-01 14:10:28 UTC
