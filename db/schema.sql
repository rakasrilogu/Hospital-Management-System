-- MySQL Administrator dump 1.4
--
-- ------------------------------------------------------
-- Server version	5.5.34


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;


--
-- Create schema hospital_management
--

CREATE DATABASE IF NOT EXISTS hospital_management;
USE hospital_management;

--
-- Definition of table `add_bed`
--

DROP TABLE IF EXISTS `add_bed`;
CREATE TABLE `add_bed` (
  `Bed_Id` int(11) NOT NULL AUTO_INCREMENT,
  `Hospital_Name` varchar(100) NOT NULL,
  `Ward_Number` varchar(50) NOT NULL,
  `Bed_Number` varchar(50) NOT NULL,
  `Bed_Type` varchar(50) NOT NULL,
  `Availability_Status` varchar(50) NOT NULL,
  `Price_Per_Day` decimal(10,2) NOT NULL,
  `Floor_Number` varchar(20) DEFAULT NULL,
  `Room_Number` varchar(20) DEFAULT NULL,
  `Description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Bed_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `add_bed`
--

/*!40000 ALTER TABLE `add_bed` DISABLE KEYS */;
/*!40000 ALTER TABLE `add_bed` ENABLE KEYS */;


--
-- Definition of table `add_doctor`
--

DROP TABLE IF EXISTS `add_doctor`;
CREATE TABLE `add_doctor` (
  `Doctor_Id` int(11) NOT NULL AUTO_INCREMENT,
  `Hospital_Name` varchar(100) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Mobile` varchar(20) DEFAULT NULL,
  `Gender` varchar(10) DEFAULT NULL,
  `Specialization` varchar(50) DEFAULT NULL,
  `Experience` int(11) DEFAULT NULL,
  `Qualifications` varchar(255) DEFAULT NULL,
  `Available_From` time DEFAULT NULL,
  `Available_To` time DEFAULT NULL,
  `availability_days` varchar(50) DEFAULT NULL,
  `State` varchar(50) DEFAULT NULL,
  `City` varchar(50) DEFAULT NULL,
  `Address` varchar(255) DEFAULT NULL,
  `Image` longblob,
  PRIMARY KEY (`Doctor_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `add_doctor`
--

/*!40000 ALTER TABLE `add_doctor` DISABLE KEYS */;
/*!40000 ALTER TABLE `add_doctor` ENABLE KEYS */;


--
-- Definition of table `bed_booking`
--

DROP TABLE IF EXISTS `bed_booking`;
CREATE TABLE `bed_booking` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `appointment_date` date DEFAULT NULL,
  `appointment_time` time DEFAULT NULL,
  `availability_status` varchar(255) DEFAULT NULL,
  `bed_id` int(11) NOT NULL,
  `bed_number` varchar(255) DEFAULT NULL,
  `bed_type` varchar(255) DEFAULT NULL,
  `hospital_name` varchar(255) DEFAULT NULL,
  `user_email` varchar(255) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  `user_mobile` varchar(255) DEFAULT NULL,
  `user_name` varchar(255) DEFAULT NULL,
  `ward_number` varchar(255) DEFAULT NULL,
  `room_number` varchar(255) DEFAULT NULL,
  `floor_number` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `bed_booking`
--

/*!40000 ALTER TABLE `bed_booking` DISABLE KEYS */;
/*!40000 ALTER TABLE `bed_booking` ENABLE KEYS */;


--
-- Definition of table `doctor_appointment`
--

DROP TABLE IF EXISTS `doctor_appointment`;
CREATE TABLE `doctor_appointment` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `appointment_date` date DEFAULT NULL,
  `appointment_time` time DEFAULT NULL,
  `doctor_availability` varchar(255) DEFAULT NULL,
  `doctor_hospital` varchar(255) DEFAULT NULL,
  `doctor_id` int(11) NOT NULL,
  `doctor_name` varchar(255) DEFAULT NULL,
  `doctor_specialization` varchar(255) DEFAULT NULL,
  `user_email` varchar(255) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  `user_mobile` varchar(255) DEFAULT NULL,
  `user_name` varchar(255) DEFAULT NULL,
  `status` varchar(45) NOT NULL DEFAULT 'Pending',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `doctor_appointment`
--

/*!40000 ALTER TABLE `doctor_appointment` DISABLE KEYS */;
/*!40000 ALTER TABLE `doctor_appointment` ENABLE KEYS */;


--
-- Definition of table `user_registration`
--

DROP TABLE IF EXISTS `user_registration`;
CREATE TABLE `user_registration` (
  `U_Id` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Password` varchar(100) NOT NULL,
  `Mobile` varchar(20) DEFAULT NULL,
  `Gender` varchar(10) DEFAULT NULL,
  `Blood_Group` varchar(5) DEFAULT NULL,
  `Age` int(11) DEFAULT NULL,
  `DOB` date DEFAULT NULL,
  `State` varchar(100) DEFAULT NULL,
  `City` varchar(100) DEFAULT NULL,
  `Latitude` double DEFAULT NULL,
  `Longitude` double DEFAULT NULL,
  `Location` varchar(255) DEFAULT NULL,
  `Image` longblob,
  PRIMARY KEY (`U_Id`),
  UNIQUE KEY `Email` (`Email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `user_registration`
--

/*!40000 ALTER TABLE `user_registration` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_registration` ENABLE KEYS */;




/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
