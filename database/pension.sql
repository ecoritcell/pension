CREATE DATABASE  IF NOT EXISTS `pension` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `pension`;
-- MySQL dump 10.13  Distrib 8.0.33, for Win64 (x86_64)
--
-- Host: localhost    Database: pension
-- ------------------------------------------------------
-- Server version	8.0.33

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `bankmaster`
--

DROP TABLE IF EXISTS `bankmaster`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bankmaster` (
  `bankid` int NOT NULL AUTO_INCREMENT,
  `bankcode` varchar(45) DEFAULT NULL,
  `bankname` varchar(45) DEFAULT NULL,
  `creationdate` datetime DEFAULT CURRENT_TIMESTAMP,
  `lastupdated` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`bankid`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pensionmaster`
--

DROP TABLE IF EXISTS `pensionmaster`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pensionmaster` (
  `RECORDID` int NOT NULL AUTO_INCREMENT,
  `PPOZONECODE` varchar(45) DEFAULT NULL,
  `UNITID` varchar(45) DEFAULT NULL,
  `UNITNAME` varchar(45) DEFAULT NULL,
  `PENSIONERID` varchar(45) DEFAULT NULL,
  `PENSIONTYPECODE` varchar(45) DEFAULT NULL,
  `OLDPPONUMBER` varchar(100) DEFAULT NULL,
  `PPONUMBER` varchar(45) DEFAULT NULL,
  `DEBITZONECODE` varchar(45) DEFAULT NULL,
  `EMPNAME` varchar(100) DEFAULT NULL,
  `GENDER` varchar(45) DEFAULT NULL,
  `SCREASONCODE` varchar(45) DEFAULT NULL,
  `DATEOFBIRTH` date DEFAULT NULL,
  `DATEOFAPPOINTMENT` date DEFAULT NULL,
  `CESSATIONDATE` date DEFAULT NULL,
  `DEATHDATE` date DEFAULT NULL,
  `NETQUALIFYINGSERVICE` decimal(10,0) DEFAULT NULL,
  `DEPARTMENTCODE` varchar(45) DEFAULT NULL,
  `DEPARTMENTNAME` varchar(45) DEFAULT NULL,
  `DESIGNATIONCODE` varchar(45) DEFAULT NULL,
  `DESIGNATIONNAME` varchar(100) DEFAULT NULL,
  `STAFFCATEGORYCODE` varchar(45) DEFAULT NULL,
  `PENSIONSTARTDATE` date DEFAULT NULL,
  `MARITALSTATUSCODE` varchar(45) DEFAULT NULL,
  `BANKID` int DEFAULT NULL,
  `IFSCCODE` varchar(45) DEFAULT NULL,
  `PPBACCOUNTNUMBER` varchar(45) DEFAULT NULL,
  `BRANCHNAME` varchar(100) DEFAULT NULL,
  `PDLASTBASICPAY` int DEFAULT NULL,
  `PENSIONAMOUNT` int DEFAULT NULL,
  `EFPAMOUNT` int DEFAULT NULL,
  `EFPDATE` date DEFAULT NULL,
  `NFPAMOUNT` int DEFAULT NULL,
  `RELHSNUMBER` varchar(45) DEFAULT NULL,
  `AADHARNO` varchar(45) DEFAULT NULL,
  `COMMUTEDPENSION` int DEFAULT NULL,
  `DEPENDENTNAME` varchar(100) DEFAULT NULL,
  `DEPENDENTDOB` date DEFAULT NULL,
  `DEPENDENTRELATION` varchar(45) DEFAULT NULL,
  `LASTUPDATED` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `CREATIONDATE` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`RECORDID`),
  KEY `idx_pm_oldpponumber` (`OLDPPONUMBER`),
  KEY `idx_pm_pponumber` (`PPONUMBER`),
  KEY `idx_pm_ppbaccount` (`PPBACCOUNTNUMBER`)
) ENGINE=InnoDB AUTO_INCREMENT=78923 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pensionmasterupdates`
--

DROP TABLE IF EXISTS `pensionmasterupdates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pensionmasterupdates` (
  `HISTORYID` int NOT NULL AUTO_INCREMENT,
  `RECORDID` int NOT NULL,
  `PPOZONECODE` varchar(45) DEFAULT NULL,
  `UNITID` varchar(45) DEFAULT NULL,
  `UNITNAME` varchar(45) DEFAULT NULL,
  `PENSIONERID` varchar(45) DEFAULT NULL,
  `PENSIONTYPECODE` varchar(45) DEFAULT NULL,
  `OLDPPONUMBER` varchar(100) DEFAULT NULL,
  `PPONUMBER` varchar(45) DEFAULT NULL,
  `DEBITZONECODE` varchar(45) DEFAULT NULL,
  `EMPNAME` varchar(100) DEFAULT NULL,
  `GENDER` varchar(45) DEFAULT NULL,
  `SCREASONCODE` varchar(45) DEFAULT NULL,
  `DATEOFBIRTH` date DEFAULT NULL,
  `DATEOFAPPOINTMENT` date DEFAULT NULL,
  `CESSATIONDATE` date DEFAULT NULL,
  `DEATHDATE` date DEFAULT NULL,
  `NETQUALIFYINGSERVICE` decimal(10,0) DEFAULT NULL,
  `DEPARTMENTCODE` varchar(45) DEFAULT NULL,
  `DEPARTMENTNAME` varchar(45) DEFAULT NULL,
  `DESIGNATIONCODE` varchar(45) DEFAULT NULL,
  `DESIGNATIONNAME` varchar(100) DEFAULT NULL,
  `STAFFCATEGORYCODE` varchar(45) DEFAULT NULL,
  `PENSIONSTARTDATE` date DEFAULT NULL,
  `MARITALSTATUSCODE` varchar(45) DEFAULT NULL,
  `BANKID` int DEFAULT NULL,
  `IFSCCODE` varchar(45) DEFAULT NULL,
  `PPBACCOUNTNUMBER` varchar(45) DEFAULT NULL,
  `BRANCHNAME` varchar(100) DEFAULT NULL,
  `PDLASTBASICPAY` int DEFAULT NULL,
  `PENSIONAMOUNT` int DEFAULT NULL,
  `EFPAMOUNT` int DEFAULT NULL,
  `EFPDATE` date DEFAULT NULL,
  `NFPAMOUNT` int DEFAULT NULL,
  `RELHSNUMBER` varchar(45) DEFAULT NULL,
  `AADHARNO` varchar(45) DEFAULT NULL,
  `COMMUTEDPENSION` int DEFAULT NULL,
  `DEPENDENTNAME` varchar(100) DEFAULT NULL,
  `DEPENDENTDOB` date DEFAULT NULL,
  `DEPENDENTRELATION` varchar(45) DEFAULT NULL,
  `LASTUPDATED` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `CREATIONDATE` datetime DEFAULT CURRENT_TIMESTAMP,
  `UPDATEDBY` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`HISTORYID`),
  KEY `idx_pm_oldpponumber` (`OLDPPONUMBER`),
  KEY `idx_pm_pponumber` (`PPONUMBER`),
  KEY `idx_pm_ppbaccount` (`PPBACCOUNTNUMBER`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `rbidma`
--

DROP TABLE IF EXISTS `rbidma`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rbidma` (
  `recordid` int NOT NULL AUTO_INCREMENT,
  `bankid` int NOT NULL,
  `rbidmaperiod` varchar(45) NOT NULL,
  `transdate` varchar(45) NOT NULL,
  `settlementdate` varchar(45) NOT NULL,
  `receiptamt` int NOT NULL DEFAULT '0',
  `paymentamt` int NOT NULL DEFAULT '0',
  `netpaidamt` int NOT NULL DEFAULT '0',
  `isconfirmed` int NOT NULL DEFAULT '0',
  `creationdate` datetime DEFAULT CURRENT_TIMESTAMP,
  `lastupdate` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`recordid`)
) ENGINE=InnoDB AUTO_INCREMENT=90 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `scroll`
--

DROP TABLE IF EXISTS `scroll`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `scroll` (
  `recordid` bigint unsigned NOT NULL AUTO_INCREMENT,
  `scrollyearmonth` varchar(45) NOT NULL,
  `bankid` int NOT NULL,
  `cppcbranchcode` varchar(45) DEFAULT NULL,
  `cppcbranchname` varchar(45) DEFAULT NULL,
  `paybranchcode` varchar(45) DEFAULT NULL,
  `paybranchname` varchar(45) DEFAULT NULL,
  `accountnumber` varchar(45) NOT NULL,
  `ifsccode` varchar(45) NOT NULL,
  `pensionersname` varchar(100) DEFAULT NULL,
  `employeename` varchar(50) DEFAULT NULL,
  `pponumber` varchar(50) NOT NULL,
  `newpponumber` varchar(50) DEFAULT NULL,
  `nameofrailway` varchar(45) DEFAULT NULL,
  `pensiontype` varchar(45) DEFAULT NULL,
  `basicpension` int DEFAULT '0',
  `dearnesspension` int DEFAULT '0',
  `commutation` int DEFAULT '0',
  `residualpension` int DEFAULT '0',
  `additionalpension` int DEFAULT '0',
  `dearnessrelief` int DEFAULT '0',
  `personalpension` int DEFAULT '0',
  `medicalallowance` int DEFAULT '0',
  `otherpayment` int DEFAULT '0',
  `totalpension` int DEFAULT '0',
  `recovery` int DEFAULT '0',
  `incometax` int DEFAULT '0',
  `netpension` int DEFAULT '0',
  `payperiod` varchar(45) DEFAULT NULL,
  `banktransactionnumber` varchar(45) DEFAULT NULL,
  `banktransactiondate` varchar(45) DEFAULT NULL,
  `creationdate` datetime DEFAULT CURRENT_TIMESTAMP,
  `lastupdated` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`recordid`),
  KEY `idx_scroll_pponumber` (`pponumber`),
  KEY `idx_scroll_accountnumber` (`accountnumber`)
) ENGINE=InnoDB AUTO_INCREMENT=209814 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `scroll_stage`
--

DROP TABLE IF EXISTS `scroll_stage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `scroll_stage` (
  `recordid` bigint unsigned NOT NULL AUTO_INCREMENT,
  `scrollyearmonth` varchar(45) NOT NULL,
  `bankid` int NOT NULL,
  `cppcbranchcode` varchar(45) DEFAULT NULL,
  `cppcbranchname` varchar(45) DEFAULT NULL,
  `paybranchcode` varchar(45) DEFAULT NULL,
  `paybranchname` varchar(45) DEFAULT NULL,
  `accountnumber` varchar(45) NOT NULL,
  `ifsccode` varchar(45) NOT NULL,
  `pensionersname` varchar(100) DEFAULT NULL,
  `employeename` varchar(50) DEFAULT NULL,
  `pponumber` varchar(50) NOT NULL,
  `newpponumber` varchar(50) DEFAULT NULL,
  `nameofrailway` varchar(45) DEFAULT NULL,
  `pensiontype` varchar(45) DEFAULT NULL,
  `basicpension` int DEFAULT '0',
  `dearnesspension` int DEFAULT '0',
  `commutation` int DEFAULT '0',
  `residualpension` int DEFAULT '0',
  `additionalpension` int DEFAULT '0',
  `dearnessrelief` int DEFAULT '0',
  `personalpension` int DEFAULT '0',
  `medicalallowance` int DEFAULT '0',
  `otherpayment` int DEFAULT '0',
  `totalpension` int DEFAULT '0',
  `recovery` int DEFAULT '0',
  `incometax` int DEFAULT '0',
  `netpension` int DEFAULT '0',
  `payperiod` varchar(45) DEFAULT NULL,
  `banktransactionnumber` varchar(45) DEFAULT NULL,
  `banktransactiondate` varchar(45) DEFAULT NULL,
  `creationdate` datetime DEFAULT CURRENT_TIMESTAMP,
  `lastupdated` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`recordid`)
) ENGINE=InnoDB AUTO_INCREMENT=383475 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `uploadpensionmst`
--

DROP TABLE IF EXISTS `uploadpensionmst`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `uploadpensionmst` (
  `PPO_ZONE_CODE` text,
  `UNIT_ID` text,
  `UNIT_NAME` text,
  `PENSIONER_ID` text,
  `PENSION_TYPE_CODE` text,
  `OLD_PPO_NUMBER` text,
  `PPO_NUMBER` text,
  `DEBIT_ZONE_CODE` text,
  `EMP_NAME` text,
  `GENDER` text,
  `SC_REASON_CODE` text,
  `DATE_OF_BIRTH` text,
  `DATE_OF_APPOINTMENT` text,
  `CESSATION_DATE` text,
  `DEATH_DATE` text,
  `NET_QUALIFYING_SERVICE` text,
  `DEPARTMENT_CODE` text,
  `DEPARTMENT_NAME` text,
  `DESIGNATION_CODE` text,
  `DESIGNATION_NAME` text,
  `STAFF_CATEGORY_CODE` text,
  `PENSION_START_DATE` text,
  `MARITAL_STATUS_CODE` text,
  `IFSC_CODE` text,
  `PPB_ACCOUNT_NUMBER` text,
  `BRANCH_NAME` text,
  `PD_LAST_BASIC_PAY` text,
  `PENSION_AMOUNT` text,
  `EFP_AMOUNT` text,
  `EFP_DATE` text,
  `NFP_AMOUNT` text,
  `RELHS_NUMBER` text,
  `AADHAR_NO` text,
  `COMMUTED_PENSION` text,
  `DEPENDENT_NAME` text,
  `DEPENDENT_DOB` text,
  `DEPENDENT_RELATION` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `userid` int NOT NULL AUTO_INCREMENT,
  `username` varchar(45) NOT NULL,
  `userpassword` varchar(45) NOT NULL,
  `mobile` varchar(45) DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `active` int DEFAULT '1',
  `level` int DEFAULT '1',
  `creationdate` datetime DEFAULT CURRENT_TIMESTAMP,
  `lastupdated` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`userid`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping events for database 'pension'
--

--
-- Dumping routines for database 'pension'
--
/*!50003 DROP PROCEDURE IF EXISTS `allBankBasicReconciliation` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `allBankBasicReconciliation`(in period varchar(45))
BEGIN

WITH common_banks AS (
    SELECT DISTINCT bankid
    FROM  scroll sc
        where sc.scrollyearmonth = period
		AND sc.payperiod = period
)

SELECT
	final.bankid,
    bm.bankname,
    SUM(CASE 
            WHEN pm_basic IS NOT NULL AND sc_basic IS NOT NULL 
                 AND pm_basic = sc_basic 
            THEN 1 ELSE 0 END) AS matchedcount,

    SUM(CASE 
            WHEN pm_basic IS NOT NULL AND sc_basic IS NOT NULL 
                 AND pm_basic <> sc_basic 
            THEN 1 ELSE 0 END) AS notmatchedcount,

    SUM(CASE 
            WHEN pm_basic IS NOT NULL AND sc_basic IS NULL 
            THEN 1 ELSE 0 END) AS onlyinpensionmaster,

    SUM(CASE 
            WHEN pm_basic IS NULL AND sc_basic IS NOT NULL 
            THEN 1 ELSE 0 END) AS onlyinscroll
FROM (
 SELECT 
		bankid,
        ppono,
        MAX(pm_basic) AS pm_basic,
        MAX(sc_basic) AS sc_basic
    FROM (
   SELECT 
		pm.bankid,
        OLDPPONUMBER as ppono,
        coalesce(max(PENSIONAMOUNT),0) AS pm_basic,
        NULL AS sc_basic
    FROM pensionmaster pm
    where pm.bankid IN (SELECT bankid FROM common_banks)
    GROUP BY pm.bankid,OLDPPONUMBER

    UNION ALL
	
    SELECT 
		sc.bankid,
		pponumber as ppono,
        NULL AS pm_basic,
        coalesce(max(basicpension),0) AS sc_basic
    FROM scroll sc     
    WHERE sc.bankid IN (SELECT bankid FROM common_banks) and scrollyearmonth = period and payperiod = period GROUP BY sc.bankid,pponumber	    
) x GROUP BY bankid,ppono ) final, bankmaster bm where final.bankid=bm.bankid group by final.bankid order by final.bankid;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `bankwiseBasicReconcilationForPeriod` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `bankwiseBasicReconcilationForPeriod`(in bank_id int,in period varchar(45))
BEGIN	
SELECT
	final.bankid,
    bm.bankname,
    SUM(CASE 
            WHEN pm_basic IS NOT NULL AND sc_basic IS NOT NULL 
                 AND pm_basic = sc_basic 
            THEN 1 ELSE 0 END) AS matchedcount,

    SUM(CASE 
            WHEN pm_basic IS NOT NULL AND sc_basic IS NOT NULL 
                 AND pm_basic <> sc_basic 
            THEN 1 ELSE 0 END) AS notmatchedcount,

    SUM(CASE 
            WHEN pm_basic IS NOT NULL AND sc_basic IS NULL 
            THEN 1 ELSE 0 END) AS onlyinpensionmaster,

    SUM(CASE 
            WHEN pm_basic IS NULL AND sc_basic IS NOT NULL 
            THEN 1 ELSE 0 END) AS onlyinscroll
FROM (
 SELECT 
		bankid,
        ppono,
        MAX(pm_basic) AS pm_basic,
        MAX(sc_basic) AS sc_basic
    FROM (
   SELECT 
		bankid,
        OLDPPONUMBER as ppono,
        coalesce(max(PENSIONAMOUNT),0) AS pm_basic,
        NULL AS sc_basic
    FROM pensionmaster
    WHERE bankid = bank_id GROUP BY bankid,OLDPPONUMBER

    UNION ALL
	
    SELECT 
		bankid,
		pponumber as ppono,
        NULL AS pm_basic,
        coalesce(max(basicpension),0) AS sc_basic
    FROM scroll
    WHERE bankid = bank_id and scrollyearmonth = period and payperiod = period GROUP BY bankid,pponumber	    
) x GROUP BY ppono ) final, bankmaster bm where final.bankid = bm.bankid;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `bankWiseBasicReconciliation` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `bankWiseBasicReconciliation`(in bank_id int, in period varchar(45))
BEGIN
WITH sc AS (
    SELECT bankid, pponumber, accountnumber, basicpension, pensiontype
    FROM scroll
    WHERE bankid = bank_id
      AND scrollyearmonth = period
      AND payperiod = period
    GROUP BY bankid, pponumber, accountnumber
),

pm AS (
    SELECT bankid, OLDPPONUMBER, PPONUMBER, PPBACCOUNTNUMBER,
           PENSIONAMOUNT, NFPAMOUNT
    FROM pensionmaster
    WHERE bankid = bank_id
    GROUP BY bankid, OLDPPONUMBER, PPONUMBER, PPBACCOUNTNUMBER
),
ac_match AS (
    SELECT sc.*
    FROM sc
    JOIN pm 
      ON sc.accountnumber = pm.PPBACCOUNTNUMBER
     AND (
            (sc.pensiontype = 'F' AND sc.basicpension = pm.NFPAMOUNT)
         OR (sc.basicpension = pm.PENSIONAMOUNT)
         )
),
old_ppo_match AS (
    SELECT sc.*
    FROM sc
    JOIN pm
      ON sc.pponumber = pm.OLDPPONUMBER
     AND (
            (sc.pensiontype = 'F' AND sc.basicpension = pm.NFPAMOUNT)
         OR (sc.basicpension = pm.PENSIONAMOUNT)
         )
),
new_ppo_match AS (
    SELECT sc.*
    FROM sc
    JOIN pm
      ON sc.pponumber = pm.PPONUMBER
     AND (
            (sc.pensiontype = 'F' AND sc.basicpension = pm.NFPAMOUNT)
         OR (sc.basicpension = pm.PENSIONAMOUNT)
         )
),

matched AS (
    SELECT * FROM ac_match
    UNION
    SELECT * FROM old_ppo_match
    UNION
    SELECT * FROM new_ppo_match
),

basic_not_matched AS (

    SELECT DISTINCT sc.*
    FROM sc
    JOIN pm ON sc.accountnumber = pm.PPBACCOUNTNUMBER
    WHERE NOT (
         (sc.pensiontype = 'F' AND sc.basicpension = pm.NFPAMOUNT)
      OR (sc.basicpension = pm.PENSIONAMOUNT)
    )

    UNION

    SELECT DISTINCT sc.*
    FROM sc
    JOIN pm ON sc.pponumber = pm.OLDPPONUMBER
    WHERE NOT (
         (sc.pensiontype = 'F' AND sc.basicpension = pm.NFPAMOUNT)
      OR (sc.basicpension = pm.PENSIONAMOUNT)
    )

    UNION

    SELECT DISTINCT sc.*
    FROM sc
    JOIN pm ON sc.pponumber = pm.PPONUMBER
    WHERE NOT (
         (sc.pensiontype = 'F' AND sc.basicpension = pm.NFPAMOUNT)
      OR (sc.basicpension = pm.PENSIONAMOUNT)
    )
),

not_in_pm AS (

    SELECT sc.*
    FROM sc
    LEFT JOIN pm ON sc.accountnumber = pm.PPBACCOUNTNUMBER
    WHERE pm.PPBACCOUNTNUMBER IS NULL

    AND NOT EXISTS (
        SELECT 1 FROM pm WHERE sc.pponumber = pm.OLDPPONUMBER
    )
    AND NOT EXISTS (
        SELECT 1 FROM pm WHERE sc.pponumber = pm.PPONUMBER
    )
)

Select 
	bank_id as bankid,
	(select bankname from bankmaster where bankid = bank_id),
	(SELECT COUNT(*) from matched) as matched, 
    (SELECT COUNT(*) from basic_not_matched) as not_matched, 
    (SELECT COUNT(*) from not_in_pm) as not_in_master;  

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `basicReconciliationNew1` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `basicReconciliationNew1`(in bank_id int, in period varchar(45))
BEGIN

	DECLARE matched_count INT DEFAULT 0;
    DECLARE matched_by_oldppo INT DEFAULT 0;
    DECLARE matched_by_newppo INT DEFAULT 0;

	SELECT COUNT(pponumber) into matched_count
FROM (

    -- Match by account number
    SELECT sc.pponumber
    FROM (
        SELECT bankid, payperiod, basicpension, pensiontype, pponumber, accountnumber
        FROM scroll
        WHERE bankid = 8 AND scrollyearmonth = '202506' AND payperiod = '202506'
        GROUP BY bankid, pponumber, accountnumber
    ) sc
    left JOIN (
        SELECT bankid, OLDPPONUMBER, PPONUMBER, PPBACCOUNTNUMBER, PENSIONAMOUNT, EFPAMOUNT, NFPAMOUNT
        FROM pensionmaster
        WHERE bankid = 8
        GROUP BY bankid, OLDPPONUMBER, PPONUMBER, PPBACCOUNTNUMBER
    ) pm
    ON sc.accountnumber = pm.PPBACCOUNTNUMBER  
    WHERE (sc.pensiontype = 'F' AND sc.basicpension = pm.NFPAMOUNT)
       OR (sc.basicpension = pm.PENSIONAMOUNT)

    UNION

    -- Match by PPO number
    SELECT sc.pponumber
    FROM (
        SELECT bankid, payperiod, basicpension, pensiontype, pponumber, accountnumber
        FROM scroll
        WHERE bankid = 8 AND scrollyearmonth = '202506' AND payperiod = '202506'
        GROUP BY bankid, pponumber, accountnumber
    ) sc
    left JOIN (
        SELECT bankid, OLDPPONUMBER, PPONUMBER, PPBACCOUNTNUMBER, PENSIONAMOUNT, EFPAMOUNT, NFPAMOUNT
        FROM pensionmaster
        WHERE bankid = 8
        GROUP BY bankid, OLDPPONUMBER, PPONUMBER, PPBACCOUNTNUMBER
    ) pm
    ON sc.pponumber = pm.OLDPPONUMBER 
    WHERE (sc.pensiontype = 'F' AND sc.basicpension = pm.NFPAMOUNT)
       OR (sc.basicpension = pm.PENSIONAMOUNT)
       
	union
    
    
     -- Match by PPO number
    SELECT sc.pponumber
    FROM (
        SELECT bankid, payperiod, basicpension, pensiontype, pponumber, accountnumber
        FROM scroll
        WHERE bankid = 8 AND scrollyearmonth = '202506' AND payperiod = '202506'
        GROUP BY bankid, pponumber, accountnumber
    ) sc
    left JOIN (
        SELECT bankid, OLDPPONUMBER, PPONUMBER, PPBACCOUNTNUMBER, PENSIONAMOUNT, EFPAMOUNT, NFPAMOUNT
        FROM pensionmaster
        WHERE bankid = 8
        GROUP BY bankid, OLDPPONUMBER, PPONUMBER, PPBACCOUNTNUMBER
    ) pm
    ON sc.pponumber = pm.PPONUMBER
    WHERE (sc.pensiontype = 'F' AND sc.basicpension = pm.NFPAMOUNT)
       OR (sc.basicpension = pm.PENSIONAMOUNT)

) x;
    
    			

	-- Matched by old ppo no
	SELECT count(sc.pponumber) into matched_by_oldppo
    FROM (
        SELECT bankid, payperiod, basicpension, pensiontype, pponumber, accountnumber
        FROM scroll
        WHERE bankid = 8 AND scrollyearmonth = '202506' AND payperiod = '202506'
        GROUP BY bankid, pponumber, accountnumber
    ) sc
    left JOIN (
        SELECT bankid, OLDPPONUMBER, PPONUMBER, PPBACCOUNTNUMBER, PENSIONAMOUNT, EFPAMOUNT, NFPAMOUNT
        FROM pensionmaster
        WHERE bankid = 8
        GROUP BY bankid, OLDPPONUMBER, PPONUMBER, PPBACCOUNTNUMBER
    ) pm
    ON sc.accountnumber  != pm.PPBACCOUNTNUMBER and sc.pponumber !=pm.PPONUMBER and sc.pponumber = pm.OLDPPONUMBER
    WHERE (sc.pensiontype = 'F' AND sc.basicpension = pm.NFPAMOUNT)
       OR (sc.basicpension = pm.PENSIONAMOUNT);
       
       
	-- Matched by new ppo no
	SELECT count(sc.pponumber) into matched_by_newppo
    FROM (
        SELECT bankid, payperiod, basicpension, pensiontype, pponumber, accountnumber
        FROM scroll
        WHERE bankid = 8 AND scrollyearmonth = '202506' AND payperiod = '202506'
        GROUP BY bankid, pponumber, accountnumber
    ) sc
    left JOIN (
        SELECT bankid, OLDPPONUMBER, PPONUMBER, PPBACCOUNTNUMBER, PENSIONAMOUNT, EFPAMOUNT, NFPAMOUNT
        FROM pensionmaster
        WHERE bankid = 8
        GROUP BY bankid, OLDPPONUMBER, PPONUMBER, PPBACCOUNTNUMBER
    ) pm
    ON sc.accountnumber  != pm.PPBACCOUNTNUMBER and sc.pponumber !=pm.OLDPPONUMBER and sc.pponumber = pm.PPONUMBER
    WHERE (sc.pensiontype = 'F' AND sc.basicpension = pm.NFPAMOUNT)
       OR (sc.basicpension = pm.PENSIONAMOUNT);
       
	
    select matched_count,matched_by_oldppo,matched_by_newppo;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `basicReconciliationNew2` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `basicReconciliationNew2`()
BEGIN
WITH sc AS (
    SELECT bankid, pponumber, accountnumber, basicpension, pensiontype
    FROM scroll
    WHERE bankid = 8
      AND scrollyearmonth = '202506'
      AND payperiod = '202506'
    GROUP BY bankid, pponumber, accountnumber
),

pm AS (
    SELECT bankid, OLDPPONUMBER, PPONUMBER, PPBACCOUNTNUMBER,
           PENSIONAMOUNT, NFPAMOUNT
    FROM pensionmaster
    WHERE bankid = 8
    GROUP BY bankid, OLDPPONUMBER, PPONUMBER, PPBACCOUNTNUMBER
),
ac_match AS (
    SELECT sc.*
    FROM sc
    JOIN pm 
      ON sc.accountnumber = pm.PPBACCOUNTNUMBER
     AND (
            (sc.pensiontype = 'F' AND sc.basicpension = pm.NFPAMOUNT)
         OR (sc.basicpension = pm.PENSIONAMOUNT)
         )
),
-- Match by PPO number
old_ppo_match AS (
    SELECT sc.*
    FROM sc
    JOIN pm
      ON sc.pponumber = pm.OLDPPONUMBER
     AND (
            (sc.pensiontype = 'F' AND sc.basicpension = pm.NFPAMOUNT)
         OR (sc.basicpension = pm.PENSIONAMOUNT)
         )
),
new_ppo_match AS (
    SELECT sc.*
    FROM sc
    JOIN pm
      ON sc.pponumber = pm.PPONUMBER
     AND (
            (sc.pensiontype = 'F' AND sc.basicpension = pm.NFPAMOUNT)
         OR (sc.basicpension = pm.PENSIONAMOUNT)
         )
),

matched AS (
    SELECT * FROM ac_match
    UNION
    SELECT * FROM old_ppo_match
    UNION
    SELECT * FROM new_ppo_match
),
unmatched AS (
    SELECT sc.*
    FROM sc
    LEFT JOIN matched m ON sc.pponumber = m.pponumber 
                       AND sc.accountnumber = m.accountnumber
    WHERE m.pponumber IS NULL
)

SELECT 
    (SELECT COUNT(*) FROM matched)         AS matched_count,
    (SELECT COUNT(*) FROM unmatched)       AS unmatched_count;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `checkRbiRecordExistOrNot` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `checkRbiRecordExistOrNot`(in bank_id int, in rbi_period varchar(45), in trans_date varchar(45), out isexist int)
BEGIN
	if exists(SELECT 1 FROM rbidma where bankid=bank_id and rbidmaperiod=rbi_period and transdate=trans_date ) THEN
		SET isexist = 1;
	ELSE 
		SET isexist = 0;
	END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `confirmRbiDatByBankAndPeriod` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `confirmRbiDatByBankAndPeriod`(in bank_id int, in rbi_period varchar(45), out affected_rows int)
BEGIN
	update rbidma set isconfirmed = 1 where bankid = bank_id and rbidmaperiod = rbi_period and isconfirmed = 0;
	SELECT ROW_COUNT() INTO affected_rows;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `confirmScrollDataByBankidAndSYM` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `confirmScrollDataByBankidAndSYM`(in bank_id int,in scroll_year_month varchar(45), out msg varchar(255))
BEGIN

DECLARE exit handler for sqlexception
BEGIN
	GET DIAGNOSTICS CONDITION 1 @err_no = MYSQL_ERRNO, @err_msg = MESSAGE_TEXT;
	SET msg = CONCAT('SQL Error ', @err_no, ': ', @err_msg);
    rollback;
END;

START transaction;
IF EXISTS (SELECT 1 from scroll where bankid=bank_id and scrollyearmonth = scroll_year_month)THEN
	SET msg = "Data already exist";
elseif EXISTS (SELECT 1 from scroll_stage where bankid =bank_id and scrollyearmonth = scroll_year_month) THEN
	INSERT INTO scroll (`scrollyearmonth`,`bankid`,`cppcbranchcode`,`cppcbranchname`,`paybranchcode`,`paybranchname`,`accountnumber`,
						`ifsccode`,`pensionersname`,`employeename`,`pponumber`,`newpponumber`,`nameofrailway`,`pensiontype`,`basicpension`,
						`dearnesspension`,`commutation`,`residualpension`,`additionalpension`,`dearnessrelief`,`personalpension`,`medicalallowance`,                        
						`otherpayment`,`totalpension`,`recovery`,`incometax`,`netpension`,`payperiod`,`banktransactionnumber`,`banktransactiondate`)  
						select `scrollyearmonth`,`bankid`,`cppcbranchcode`,`cppcbranchname`,`paybranchcode`,`paybranchname`,`accountnumber`,
						`ifsccode`,`pensionersname`,`employeename`,`pponumber`,`newpponumber`,`nameofrailway`,`pensiontype`,`basicpension`,
						`dearnesspension`,`commutation`,`residualpension`,`additionalpension`,`dearnessrelief`,`personalpension`,`medicalallowance`,                        
						`otherpayment`,`totalpension`,`recovery`,`incometax`,`netpension`,`payperiod`,`banktransactionnumber`,`banktransactiondate` from scroll_stage where bankid =bank_id and scrollyearmonth = scroll_year_month;
    
    DELETE FROM scroll_stage where bankid =bank_id and scrollyearmonth = scroll_year_month;
    set msg = "Data inserted successfully.";
else
	set msg = "No data in scroll_stage table.";
END IF;
COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `deleteStageScrollDataByBankAndSYM` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `deleteStageScrollDataByBankAndSYM`(in bank_id int, in scroll_year_month varchar(45),out msg varchar(255))
BEGIN

declare exit handler for sqlexception
begin
	SET msg = "Error occured while deleting srcoll stage data";
    rollback;
end;

START transaction;
DELETE FROM scroll_stage where bankid = bank_id and scrollyearmonth = scroll_year_month;
SET msg = "Data deleted successfully.";
commit;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getAllBankRbiDataByPeriod` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `getAllBankRbiDataByPeriod`(in rbi_period varchar(45))
BEGIN
	select a.bankid,b.bankname,rbidmaperiod,transdate,settlementdate,receiptamt,paymentamt,netpaidamt  
    from rbidma a, bankmaster b where rbidmaperiod = rbi_period and isconfirmed = 1 and a.bankid = b.bankid order by a.bankid;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getAllPensioners` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `getAllPensioners`(in p_limit int, in p_offset int)
BEGIN
SELECT RECORDID, PPOZONECODE, UNITID, UNITNAME, PENSIONERID, PENSIONTYPECODE, OLDPPONUMBER, PPONUMBER, DEBITZONECODE, EMPNAME, GENDER, SCREASONCODE, DATEOFBIRTH, 
DATEOFAPPOINTMENT, CESSATIONDATE, DEATHDATE, COALESCE (NETQUALIFYINGSERVICE,0)  NETQUALIFYINGSERVICE, DEPARTMENTCODE, DEPARTMENTNAME, DESIGNATIONCODE, DESIGNATIONNAME, STAFFCATEGORYCODE, 
PENSIONSTARTDATE, MARITALSTATUSCODE, COALESCE (BANKID,0) BANKID, IFSCCODE, PPBACCOUNTNUMBER, BRANCHNAME, COALESCE (PDLASTBASICPAY,0) PDLASTBASICPAY, 
COALESCE (PENSIONAMOUNT,0) PENSIONAMOUNT, COALESCE (EFPAMOUNT,0) EFPAMOUNT, EFPDATE, COALESCE (NFPAMOUNT,0) NFPAMOUNT, RELHSNUMBER, 
AADHARNO, COALESCE (COMMUTEDPENSION,0) COMMUTEDPENSION, DEPENDENTNAME, DEPENDENTDOB, DEPENDENTRELATION, LASTUPDATED, CREATIONDATE FROM pensionmaster limit p_limit offset p_offset;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getAllUsers` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `getAllUsers`()
BEGIN
SELECT * FROM users;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getBankListWithNoDataForPeriod` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `getBankListWithNoDataForPeriod`(in rbi_period varchar(45))
BEGIN
	select bankid,bankname from bankmaster  where bankid not in (select distinct bankid from rbidma where rbidmaperiod = 'rbi_period') order by bankid; 
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getBankWiseAdditionalPension` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `getBankWiseAdditionalPension`(in bank_id int,in yearmonth varchar(45),in P_limit int, in p_offset int)
BEGIN
	SELECT paybranchcode,pponumber,ifsccode, accountnumber, pensionersname,employeename,basicpension,additionalpension,pensiontype
	FROM pension.scroll where bankid = bank_id and scrollyearmonth=yearmonth and additionalpension >0 limit p_limit offset p_offset;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getBankWiseAdditionalPensionCount` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `getBankWiseAdditionalPensionCount`(in bank_id int,in yearmonth varchar(45),out tot_rec int)
BEGIN
	select count(*) into tot_rec  from scroll where bankid=bank_id and scrollyearmonth = yearmonth and additionalpension > 0;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getBankWiseNewPensioners` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `getBankWiseNewPensioners`(in bank_id int, in prev_yearmonth varchar(45),
in curr_yearmonth varchar(45),in P_limit int, in p_offset int)
BEGIN

select * from scroll where bankid= bank_id and scrollyearmonth = curr_yearmonth and pponumber in( 
SELECT DISTINCT s2.pponumber
    FROM scroll s2
    LEFT JOIN scroll s1 
           ON s1.pponumber = s2.pponumber
          AND s1.bankid = s2.bankid
          AND s1.scrollyearmonth = prev_yearmonth
    WHERE s2.scrollyearmonth = curr_yearmonth and s2.bankid = bank_id
      AND s1.pponumber IS NULL)  ORDER BY pponumber, payperiod limit p_limit offset p_offset;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getBankWiseNewPensionersCount` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `getBankWiseNewPensionersCount`(in bank_id int, in prev_yearmonth varchar(45),in curr_yearmonth varchar(45),out tot_rec int)
BEGIN
	SELECT  count( s2.pponumber) into tot_rec
    FROM scroll s2
    LEFT JOIN scroll s1 
           ON s1.pponumber = s2.pponumber
          AND s1.bankid = s2.bankid
          AND s1.scrollyearmonth = prev_yearmonth
    WHERE s2.scrollyearmonth = curr_yearmonth and s2.bankid = bank_id
      AND s1.pponumber IS NULL;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getBankWiseReportByPrevAndCurrMonth` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `getBankWiseReportByPrevAndCurrMonth`(in prev_scroll_yearmonth varchar(45),in curr_scroll_yearmonth varchar(45))
BEGIN
SELECT 
    a.bankid,
    b.bankname,
    COUNT(CASE WHEN a.scrollyearmonth = prev_scroll_yearmonth THEN 1 END) AS prev_mon_tot_record,
    COUNT(distinct CASE WHEN a.scrollyearmonth = prev_scroll_yearmonth THEN pponumber END) AS prev_mon_tot_ppo,
    COUNT(distinct CASE WHEN a.scrollyearmonth = prev_scroll_yearmonth THEN accountnumber END) AS prev_mon_tot_accountno,
    COUNT(CASE WHEN a.scrollyearmonth = prev_scroll_yearmonth and additionalpension >0 THEN additionalpension END) AS prev_mon_noof_over_pay,
    IFNULL(SUM(CASE WHEN a.scrollyearmonth = prev_scroll_yearmonth THEN additionalpension END), 0) AS prev_mon_over_pay_amt,
    IFNULL(SUM(CASE WHEN a.scrollyearmonth = prev_scroll_yearmonth THEN netpension END), 0) AS per_month_tot_netpension,
    
    COUNT(CASE WHEN a.scrollyearmonth = curr_scroll_yearmonth THEN 1 END) AS curr_mon_tot_record,
    COUNT(distinct CASE WHEN a.scrollyearmonth = curr_scroll_yearmonth THEN pponumber END) AS curr_mon_tot_ppo,
    COUNT(distinct CASE WHEN a.scrollyearmonth = curr_scroll_yearmonth THEN accountnumber END) AS curr_mon_tot_accountno,
    COUNT(CASE WHEN a.scrollyearmonth = curr_scroll_yearmonth and additionalpension >0 THEN additionalpension END) AS curr_mon_noof_over_pay,
    IFNULL(SUM(CASE WHEN a.scrollyearmonth = curr_scroll_yearmonth THEN additionalpension END), 0) AS curr_mon_over_pay_amt,
    IFNULL(SUM(CASE WHEN a.scrollyearmonth = curr_scroll_yearmonth THEN netpension END), 0) AS curr_month_tot_netpension,
    (COUNT(CASE WHEN a.scrollyearmonth = curr_scroll_yearmonth THEN 1 END) - COUNT(CASE WHEN a.scrollyearmonth = prev_scroll_yearmonth THEN 1 END)) as new_pensionsers
    
	FROM scroll a
	JOIN bankmaster b 
	  ON a.bankid = b.bankid
	WHERE a.scrollyearmonth IN (prev_scroll_yearmonth,curr_scroll_yearmonth)
	GROUP BY a.bankid, b.bankname;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getBankWiseStoppedPensioners` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `getBankWiseStoppedPensioners`(in bank_id int, in prev_yearmonth varchar(45),
 in curr_yearmonth varchar(45),in P_limit int, in p_offset int)
BEGIN

 select * from scroll where bankid=bank_id and scrollyearmonth = prev_yearmonth and pponumber in (
 SELECT DISTINCT s1.pponumber 
    FROM scroll s1
    LEFT JOIN scroll s2 
           ON s1.pponumber = s2.pponumber
          AND s1.bankid = s2.bankid
          AND s2.scrollyearmonth = curr_yearmonth
    WHERE s1.scrollyearmonth = prev_yearmonth
      AND s2.pponumber IS NULL) limit p_limit offset p_offset;      
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getBankWiseStoppedPensionersCount` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `getBankWiseStoppedPensionersCount`(in bank_id int, in prev_yearmonth varchar(45),in curr_yearmonth varchar(45),out tot_rec int)
BEGIN
 SELECT count(s1.pponumber) into tot_rec
    FROM scroll s1
    LEFT JOIN scroll s2 
           ON s1.pponumber = s2.pponumber
          AND s1.bankid = s2.bankid
          AND s2.scrollyearmonth = curr_yearmonth
    WHERE s1.scrollyearmonth = prev_yearmonth
      AND s2.pponumber IS NULL;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getConsolidatedNewAndClosedPensioners` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `getConsolidatedNewAndClosedPensioners`(in prev_yearmonth varchar(45),in curr_yearmonth varchar(45))
BEGIN

	SELECT 
    b.bankid, c.bankname,
    SUM(CASE WHEN b.status = 'Stopped' THEN b.cnt ELSE 0 END) AS stopped_count,
    SUM(CASE WHEN b.status = 'New' THEN b.cnt ELSE 0 END) AS new_count
FROM (
    -- Stopped
    SELECT s1.bankid, COUNT(DISTINCT s1.pponumber) AS cnt, 'Stopped' AS status
    FROM scroll s1
    LEFT JOIN scroll s2 
           ON s1.pponumber = s2.pponumber
          AND s1.bankid = s2.bankid
          AND s2.scrollyearmonth = curr_yearmonth
    WHERE s1.scrollyearmonth = prev_yearmonth
      AND s2.pponumber IS NULL
    GROUP BY s1.bankid
    
    UNION ALL
    
    -- New
    SELECT s2.bankid, COUNT(DISTINCT s2.pponumber) AS cnt, 'New' AS status
    FROM scroll s2
    LEFT JOIN scroll s1 
           ON s1.pponumber = s2.pponumber
          AND s1.bankid = s2.bankid
          AND s1.scrollyearmonth = prev_yearmonth
    WHERE s2.scrollyearmonth = curr_yearmonth
      AND s1.pponumber IS NULL
    GROUP BY s2.bankid
) b, bankmaster c where b.bankid = c.bankid
GROUP BY b.bankid;
    
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getEmployeeEarningsByFromAndToYearmonth` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `getEmployeeEarningsByFromAndToYearmonth`(in ppo_number varchar(45), in fromto_yearmonth varchar(255))
BEGIN
	    
    SELECT * FROM scroll WHERE pponumber=ppo_number and find_in_set(scrollyearmonth,fromto_yearmonth) order by scrollyearmonth,payperiod;
    
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getExistingRbiDmaPeriod` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `getExistingRbiDmaPeriod`(in period_list  varchar(255))
BEGIN
SELECT DISTINCT rbidmaperiod FROM rbidma  WHERE FIND_IN_SET(rbidmaperiod, period_list) and isconfirmed =1;	
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getExistingRbiDmaPeriodByBankidAndYear` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `getExistingRbiDmaPeriodByBankidAndYear`(in bank_id int, in cal_year  varchar(45))
BEGIN
SELECT distinct substr(rbidmaperiod,5,2) cal_month FROM rbidma where bankid = bank_id AND substr(rbidmaperiod,1,4) = cal_year and isconfirmed = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getMasterDataForReconciliation` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `getMasterDataForReconciliation`(in bank_id int)
BEGIN
	SELECT OLDPPONUMBER,PPONUMBER,PPBACCOUNTNUMBER,PENSIONAMOUNT,EFPAMOUNT,NFPAMOUNT  from pensionmaster where bankid =bank_id ;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getMonthsForBankAndYear` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `getMonthsForBankAndYear`(in bank_id int, in cal_year varchar(45))
BEGIN
SELECT distinct substr(scrollyearmonth,5,2) cal_month FROM scroll where bankid = bank_id AND substr(scrollyearmonth,1,4) = cal_year;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getPensionerCount` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `getPensionerCount`(out tot_pensioners int)
BEGIN
select count(*) from pensionmaster;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getPensionerDetails` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `getPensionerDetails`(in ppono varchar(45))
BEGIN
SELECT RECORDID, PPOZONECODE, UNITID, UNITNAME, PENSIONERID, PENSIONTYPECODE, OLDPPONUMBER, PPONUMBER, DEBITZONECODE, EMPNAME, GENDER, SCREASONCODE, DATEOFBIRTH, 
DATEOFAPPOINTMENT, CESSATIONDATE, DEATHDATE, COALESCE (NETQUALIFYINGSERVICE,0)  NETQUALIFYINGSERVICE, DEPARTMENTCODE, DEPARTMENTNAME, DESIGNATIONCODE, DESIGNATIONNAME, STAFFCATEGORYCODE, 
PENSIONSTARTDATE, MARITALSTATUSCODE, BANKID, IFSCCODE, PPBACCOUNTNUMBER, BRANCHNAME, PDLASTBASICPAY, PENSIONAMOUNT, EFPAMOUNT, EFPDATE, NFPAMOUNT, RELHSNUMBER, 
AADHARNO, COALESCE (COMMUTEDPENSION,0) COMMUTEDPENSION, DEPENDENTNAME, DEPENDENTDOB, DEPENDENTRELATION, LASTUPDATED, CREATIONDATE FROM pensionmaster where OLDPPONUMBER = ppono or PPBACCOUNTNUMBER = ppono;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getRbiDmaDataByBankidAndPeriod` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `getRbiDmaDataByBankidAndPeriod`(in bank_id int, in rbiperiod varchar(45), in is_confirm int)
BEGIN
	select *  from rbidma where bankid = bank_id and rbidmaperiod = rbiperiod and isconfirmed =is_confirm;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getScrollDataByBankidAndPeriod` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `getScrollDataByBankidAndPeriod`(in bank_id int,in scroll_year_month varchar(45),in P_limit int, in p_offset int)
BEGIN
SELECT * FROM scroll where bankid = bank_id and scrollyearmonth = scroll_year_month limit p_limit offset p_offset;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getScrollDataCountByBankidAndPeriod` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `getScrollDataCountByBankidAndPeriod`(in bank_id int, in scroll_ym varchar(45), out tot_rec int)
BEGIN
if(bank_id = 0) then
	SELECT COUNT(distinct bank_id)  into tot_rec FROM scroll where scrollyearmonth = scroll_ym;
else
	SELECT COUNT(*) into tot_rec FROM scroll where bankid = bank_id and scrollyearmonth = scroll_ym;
end if;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getScrollDataForReconciliation` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `getScrollDataForReconciliation`(in bank_id int,in period varchar(45))
BEGIN
SELECT pponumber,newpponumber,accountnumber,pensiontype,basicpension FROM scroll WHERE bankid = bank_id and  scrollyearmonth =period and  payperiod = period; 
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getScrollStageDataCountByBankAndSYM` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `getScrollStageDataCountByBankAndSYM`(in bank_id int, in scroll_ym varchar(45), out tot_rec int)
BEGIN
	SELECT COUNT(*) into tot_rec FROM scroll_stage where bankid = bank_id and scrollyearmonth = scroll_ym;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getStageScrollDataByBankidAndSYM` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `getStageScrollDataByBankidAndSYM`(in bank_id int,in scroll_year_month varchar(45),in P_limit int, in p_offset int)
BEGIN
	SELECT * FROM scroll_stage where bankid = bank_id and scrollyearmonth = scroll_year_month limit p_limit offset p_offset;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getUserByUsernameAndPassword` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `getUserByUsernameAndPassword`(in uname varchar(45), in pass varchar(45))
BEGIN
	SELECT * from users WHERE username = uname and userpassword = pass;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `matchedBasicDetail` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `matchedBasicDetail`(in bank_id int, in period varchar(45),in P_limit int, in p_offset int)
BEGIN

SELECT 
    f.ppono,
    pm.EMPNAME AS pmname,
    f.pm_basic AS pmbasic,    
    sc.employeename AS scname,
    sc.pensionersname AS scpname,
    f.sc_basic as scbasic   

FROM (
    -- Build summary ppono with pm_basic and sc_basic
    SELECT 
        ppono,
        MAX(pm_basic) AS pm_basic,
        MAX(sc_basic) AS sc_basic
    FROM (
        SELECT 
            OLDPPONUMBER AS ppono,
            COALESCE(MAX(PENSIONAMOUNT),0) AS pm_basic,
            NULL AS sc_basic
        FROM pensionmaster
        WHERE bankid = bank_id
        GROUP BY OLDPPONUMBER

        UNION ALL

        SELECT 
            pponumber AS ppono,
            NULL AS pm_basic,
            COALESCE(MAX(basicpension),0) AS sc_basic
        FROM scroll
        WHERE bankid = bank_id
          AND scrollyearmonth = period
          AND payperiod = period
        GROUP BY pponumber
    ) x
    GROUP BY ppono
) f

LEFT JOIN pensionmaster pm 
    ON pm.OLDPPONUMBER = f.ppono
    AND pm.bankid = bank_id

LEFT JOIN scroll sc 
    ON sc.pponumber = f.ppono
    AND sc.bankid = bank_id
    AND sc.scrollyearmonth = period
    AND sc.payperiod = period

WHERE f.pm_basic IS NOT NULL
  AND f.sc_basic IS NOT NULL
  AND f.pm_basic = f.sc_basic limit p_limit offset p_offset;
  
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `matchedBasicDetailCount` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `matchedBasicDetailCount`(in bank_id int, in period varchar(45), out recordcount int)
BEGIN

SELECT 
   count(f.ppono)  into recordcount
FROM (
    -- Build summary ppono with pm_basic and sc_basic
    SELECT 
        ppono,
        MAX(pm_basic) AS pm_basic,
        MAX(sc_basic) AS sc_basic
    FROM (
        SELECT 
            OLDPPONUMBER AS ppono,
            COALESCE(MAX(PENSIONAMOUNT),0) AS pm_basic,
            NULL AS sc_basic
        FROM pensionmaster
        WHERE bankid = bank_id
        GROUP BY OLDPPONUMBER

        UNION ALL

        SELECT 
            pponumber AS ppono,
            NULL AS pm_basic,
            COALESCE(MAX(basicpension),0) AS sc_basic
        FROM scroll
        WHERE bankid = bank_id
          AND scrollyearmonth = period
          AND payperiod = period
        GROUP BY pponumber
    ) x
    GROUP BY ppono
) f

LEFT JOIN pensionmaster pm 
    ON pm.OLDPPONUMBER = f.ppono
    AND pm.bankid = bank_id

LEFT JOIN scroll sc 
    ON sc.pponumber = f.ppono
    AND sc.bankid = bank_id
    AND sc.scrollyearmonth = period
    AND sc.payperiod = period

WHERE f.pm_basic IS NOT NULL
  AND f.sc_basic IS NOT NULL
  AND f.pm_basic = f.sc_basic;
  
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `matchedBasicDetailNew` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `matchedBasicDetailNew`(in bank_id int, in period varchar(45), in p_limit int, in p_offset int)
BEGIN
WITH sc AS (
    SELECT  bankid, employeename,pensionersname,pponumber, accountnumber, basicpension, pensiontype
    FROM scroll
    WHERE bankid = bank_id
      AND scrollyearmonth = period
      AND payperiod = period
     -- GROUP BY bankid, pponumber, accountnumber
     -- GROUP BY bankid, employeename,pensionersname,pponumber, accountnumber, basicpension, pensiontype
),

pm AS (
    SELECT bankid,EMPNAME, OLDPPONUMBER, PPONUMBER, PPBACCOUNTNUMBER, PENSIONAMOUNT, NFPAMOUNT
    FROM pensionmaster
    WHERE bankid = bank_id
    -- GROUP BY bankid, OLDPPONUMBER, PPONUMBER, PPBACCOUNTNUMBER
    -- GROUP BY bankid,EMPNAME, OLDPPONUMBER, PPONUMBER, PPBACCOUNTNUMBER, PENSIONAMOUNT, NFPAMOUNT
),
basic_matched AS (

    -- ✅ Account Number Match but Amount Mismatch
    SELECT   
        sc.bankid,
        employeename,
        pensionersname,
        sc.pponumber,
        sc.accountnumber,
        sc.basicpension,
        sc.pensiontype,

		pm.EMPNAME,
        pm.OLDPPONUMBER,        
        pm.PPONUMBER as newpponumber,
        pm.PPBACCOUNTNUMBER,
        pm.PENSIONAMOUNT,
        pm.NFPAMOUNT

    FROM sc
    JOIN pm 
        ON sc.accountnumber = pm.PPBACCOUNTNUMBER
		AND (
            (sc.pensiontype = 'F' AND sc.basicpension = pm.NFPAMOUNT)
         OR (sc.basicpension = pm.PENSIONAMOUNT)
         )

    UNION

    -- ✅ OLD PPO Match but Amount Mismatch
    SELECT  
        sc.bankid,
        employeename,
        pensionersname,
        sc.pponumber,
        sc.accountnumber,
        sc.basicpension,
        sc.pensiontype,

		pm.EMPNAME,
        pm.OLDPPONUMBER,
        pm.PPONUMBER as newpponumber,
        pm.PPBACCOUNTNUMBER,
        pm.PENSIONAMOUNT,
        pm.NFPAMOUNT


    FROM sc
    JOIN pm 
        ON sc.pponumber = pm.OLDPPONUMBER
		AND (
            (sc.pensiontype = 'F' AND sc.basicpension = pm.NFPAMOUNT)
         OR (sc.basicpension = pm.PENSIONAMOUNT)
         )
         
    UNION


    SELECT  
        sc.bankid,
        employeename,
        pensionersname,
        sc.pponumber,
        sc.accountnumber,
        sc.basicpension,
        sc.pensiontype,

		pm.EMPNAME,
        pm.OLDPPONUMBER,
        pm.PPONUMBER as newpponumber,
        pm.PPBACCOUNTNUMBER,
        pm.PENSIONAMOUNT,
        pm.NFPAMOUNT


    FROM sc
    JOIN pm 
        ON sc.pponumber = pm.PPONUMBER
		AND (
            (sc.pensiontype = 'F' AND sc.basicpension = pm.NFPAMOUNT)
         OR (sc.basicpension = pm.PENSIONAMOUNT)
         )
    )
    
    select count(*) over() as totrec, bm.* from basic_matched bm order by pponumber,accountnumber limit p_limit offset p_offset;
    

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `multiplePaymentInScroll` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `multiplePaymentInScroll`(in bank_id int, in period varchar(45),in p_limit int, in p_offset int)
BEGIN
	select * from scroll where bankid = bank_id and scrollyearmonth =period and pponumber in (
	select distinct pponumber from  scroll where bankid = bank_id and scrollyearmonth =period group by(pponumber) having count(pponumber) >1) order by pponumber limit p_limit offset p_offset;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `multiplePaymentInScrollCount` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `multiplePaymentInScrollCount`(in bank_id int, in period varchar(45),out record_count int)
BEGIN
	select count(*) into record_count  from scroll where bankid = bank_id and scrollyearmonth =period and pponumber in (
	select distinct pponumber from  scroll where bankid = bank_id and scrollyearmonth =period group by(pponumber) having count(pponumber) >1) ;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `multiplePaymentInScrollSamePayperiod` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `multiplePaymentInScrollSamePayperiod`(in bank_id int, in period varchar(45),in p_limit int, in p_offset int)
BEGIN
	select * from scroll where bankid = bank_id and scrollyearmonth =period and payperiod =period  and pponumber in (
	select distinct pponumber from  scroll where bankid = bank_id and scrollyearmonth =period and payperiod =period  group by(pponumber) having count(pponumber) >1) order by pponumber limit p_limit offset p_offset;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `multiplePaymentInScrollSamePayperiodCount` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `multiplePaymentInScrollSamePayperiodCount`(in bank_id int, in period varchar(45),out record_count int)
BEGIN
	select count(*) into record_count from scroll where bankid = bank_id and scrollyearmonth =period and payperiod =period  and pponumber in (
	select distinct pponumber from  scroll where bankid = bank_id and scrollyearmonth =period and payperiod =period  group by(pponumber) having count(pponumber) >1) ;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `notinmaster` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `notinmaster`()
BEGIN
WITH sc AS (
    SELECT 
        bankid, pponumber, accountnumber
    FROM scroll
    WHERE bankid = 8 
      AND scrollyearmonth = '202506'
      AND payperiod = '202506'
    GROUP BY bankid, pponumber, accountnumber
)


select pm.OLDPPONUMBER from pensionmaster pm where pm.PPBACCOUNTNUMBER in (

SELECT sc.accountnumber
FROM sc
LEFT JOIN pensionmaster pm1 
    ON sc.accountnumber = pm1.PPBACCOUNTNUMBER AND pm1.bankid = 8
LEFT JOIN pensionmaster pm2
    ON sc.pponumber = pm2.OLDPPONUMBER AND pm2.bankid = 8
LEFT JOIN pensionmaster pm3
    ON sc.pponumber = pm3.PPONUMBER AND pm3.bankid = 8
WHERE pm1.PPBACCOUNTNUMBER IS NULL 
  AND pm2.OLDPPONUMBER IS NULL
  AND pm3.PPONUMBER IS NULL
  
  );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `ppoInScrollNotInMaster` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `ppoInScrollNotInMaster`(in bank_id int, in period varchar(45), in p_limit int, in p_offset int)
BEGIN
WITH sc AS (
    SELECT bankid,employeename,pensionersname, pponumber, accountnumber, basicpension, pensiontype
    FROM scroll
    WHERE bankid = 8
      AND scrollyearmonth = '202506'
      AND payperiod = '202506'
    GROUP BY bankid, pponumber, accountnumber
),

pm AS (
    SELECT bankid, OLDPPONUMBER, PPONUMBER, PPBACCOUNTNUMBER,
           PENSIONAMOUNT, NFPAMOUNT
    FROM pensionmaster
    WHERE bankid = 8
    GROUP BY bankid, OLDPPONUMBER, PPONUMBER, PPBACCOUNTNUMBER
),
not_in_pm AS (

    SELECT sc.*
    FROM sc
    LEFT JOIN pm ON sc.accountnumber = pm.PPBACCOUNTNUMBER
    WHERE pm.PPBACCOUNTNUMBER IS NULL

    AND NOT EXISTS (
        SELECT 1 FROM pm WHERE sc.pponumber = pm.OLDPPONUMBER
    )
    AND NOT EXISTS (
        SELECT 1 FROM pm WHERE sc.pponumber = pm.PPONUMBER
    )
)

select (select count(*) from not_in_pm), a.* from not_in_pm a order by pponumber limit p_limit offset p_offset;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `pposInMasterNotinScroll` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `pposInMasterNotinScroll`(in bank_id int, in period varchar(45),in P_limit int, in p_offset int)
BEGIN
select OLDPPONUMBER as oldpponumber,PPONUMBER as newpponumber,EMPNAME as empname,'' as pname, PENSIONAMOUNT as basic from pensionmaster where OLDPPONUMBER not in (
select distinct( a.OLDPPONUMBER ) from pensionmaster a,scroll b where a.OLDPPONUMBER = b.pponumber and a.BANKID=b.bankid and b.scrollyearmonth = period and b.payperiod =period 
and b.bankid = bank_id) 
and BANKID = bank_id limit p_limit offset p_offset;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `pposInMasterNotinScrollCount` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `pposInMasterNotinScrollCount`(in bank_id int, in period varchar(45),out recordcount int)
BEGIN

select count(*) into recordcount  from pensionmaster where OLDPPONUMBER not in (
select distinct( a.OLDPPONUMBER ) from pensionmaster a,scroll b where a.OLDPPONUMBER = b.pponumber and a.BANKID=b.bankid and b.scrollyearmonth = period and b.payperiod =period 
and b.bankid = bank_id) 
and BANKID = bank_id;
  
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `pposInScrollNotInMaster` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `pposInScrollNotInMaster`(in bank_id int, in period varchar(45),in P_limit int, in p_offset int)
BEGIN

select pponumber as oldpponumber,newpponumber as newpponumber,employeename as empname,pensionersname AS pname, basicpension  as basic from scroll where pponumber not in (
select distinct( a.OLDPPONUMBER ) from pensionmaster a,scroll b where a.OLDPPONUMBER = b.pponumber and a.BANKID=b.bankid and
 b.scrollyearmonth = period and b.payperiod =period and b.bankid = bank_id) 
and scrollyearmonth = period and payperiod =period and bankid = bank_id limit p_limit offset p_offset;
  
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `pposInScrollNotInMasterCount` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `pposInScrollNotInMasterCount`(in bank_id int, in period varchar(45),out recordcount int)
BEGIN

select count(*) into recordcount from scroll where pponumber not in (
select distinct( a.OLDPPONUMBER ) from pensionmaster a,scroll b where a.OLDPPONUMBER = b.pponumber and a.BANKID=b.bankid and
 b.scrollyearmonth = period and b.payperiod =period and b.bankid = bank_id) 
and scrollyearmonth = period and payperiod =period and bankid = bank_id ;
  
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `pposInScrollNotInMasterNew` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `pposInScrollNotInMasterNew`(in bank_id int, in period varchar(45), in p_limit int, in p_offset int)
BEGIN
WITH sc AS (
    SELECT bankid,employeename,pensionersname, pponumber, newpponumber,accountnumber, basicpension, pensiontype,nameofrailway
    FROM scroll
    WHERE bankid = bank_id
      AND scrollyearmonth = period
      AND payperiod = period
    -- GROUP BY bankid, pponumber, accountnumber
),

pm AS (
    SELECT bankid, OLDPPONUMBER, PPONUMBER, PPBACCOUNTNUMBER,
           PENSIONAMOUNT, NFPAMOUNT
    FROM pensionmaster
    WHERE bankid = bank_id
    -- GROUP BY bankid, OLDPPONUMBER, PPONUMBER, PPBACCOUNTNUMBER
),
not_in_pm AS (

    SELECT sc.*
    FROM sc
    LEFT JOIN pm ON sc.accountnumber = pm.PPBACCOUNTNUMBER
    WHERE pm.PPBACCOUNTNUMBER IS NULL

    AND NOT EXISTS (
        SELECT 1 FROM pm WHERE sc.pponumber = pm.OLDPPONUMBER
    )
    AND NOT EXISTS (
        SELECT 1 FROM pm WHERE sc.pponumber = pm.PPONUMBER
    )
)

select count(*) over() as totrec, a.* from not_in_pm a order by pponumber,accountnumber limit p_limit offset p_offset;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `reconcilationReportForPeriod` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `reconcilationReportForPeriod`(in period varchar(45))
BEGIN
SELECT 
    bm.bankid,
    bm.bankname,
    COALESCE(k.scrollyearmonth,"") AS scrollyearmonth,
    COALESCE(k.banktransactiondate,"") AS banktransactiondate,
    COALESCE(k.rbidmaperiod,"") AS rbidmaperiod,
    COALESCE(k.transdate,"") AS transdate,
    COALESCE(s.total_bank_recovery, 0) AS totalbankrecovery,
    COALESCE(s.total_bank_net, 0) AS totalbanknet,
    COALESCE(r.total_rbi_recovery, 0) AS totalrbirecovery,
    COALESCE(r.total_rbi_net, 0) AS totalrbinet
FROM bankmaster bm
LEFT JOIN (
   SELECT DISTINCT a.bankid,
       a.scrollyearmonth,
       a.banktransactiondate,
       b.rbidmaperiod,
       b.transdate
FROM scroll a
LEFT JOIN rbidma b 
   ON a.bankid = b.bankid
  AND a.scrollyearmonth = b.rbidmaperiod
  AND a.banktransactiondate = b.transdate
WHERE a.scrollyearmonth = period
UNION
SELECT DISTINCT b.bankid,
       b.rbidmaperiod,
       a.banktransactiondate,
       b.rbidmaperiod,
       b.transdate
FROM scroll a
RIGHT JOIN rbidma b 
   ON a.bankid = b.bankid
  AND a.scrollyearmonth = b.rbidmaperiod
  AND a.banktransactiondate = b.transdate
WHERE b.rbidmaperiod = period
) k ON bm.bankid = k.bankid
LEFT JOIN (
    -- scroll aggregated
    SELECT bankid, scrollyearmonth, banktransactiondate,
           SUM(recovery) AS total_bank_recovery,
           SUM(totalpension) AS total_bank_net
    FROM scroll
    WHERE scrollyearmonth = period
    GROUP BY bankid, scrollyearmonth, banktransactiondate
) s ON bm.bankid = s.bankid
   AND k.scrollyearmonth = s.scrollyearmonth
   AND k.banktransactiondate = s.banktransactiondate
LEFT JOIN (
    -- rbidma aggregated
    SELECT bankid, rbidmaperiod, transdate,
           SUM(receiptamt) AS total_rbi_recovery,
           SUM(paymentamt) AS total_rbi_net
    FROM rbidma
    WHERE rbidmaperiod = period
    GROUP BY bankid, rbidmaperiod, transdate
) r ON bm.bankid = r.bankid
   AND k.rbidmaperiod = r.rbidmaperiod
   AND k.transdate = r.transdate
ORDER BY bm.bankid, COALESCE(k.banktransactiondate, k.transdate);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `unmatchedBasicDetail` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `unmatchedBasicDetail`(in bank_id int, in period varchar(45),in P_limit int, in p_offset int)
BEGIN

SELECT 
    f.ppono,
    pm.EMPNAME AS pmname,
    f.pm_basic AS pmbasic,    
    sc.employeename AS scname,
    sc.pensionersname AS scpname,
    f.sc_basic as scbasic   

FROM (
    -- Build summary ppono with pm_basic and sc_basic
    SELECT 
        ppono,
        MAX(pm_basic) AS pm_basic,
        MAX(sc_basic) AS sc_basic
    FROM (
        SELECT 
            OLDPPONUMBER AS ppono,
            COALESCE(MAX(PENSIONAMOUNT),0) AS pm_basic,
            NULL AS sc_basic
        FROM pensionmaster
        WHERE bankid = bank_id
        GROUP BY OLDPPONUMBER

        UNION ALL

        SELECT 
            pponumber AS ppono,
            NULL AS pm_basic,
            COALESCE(MAX(basicpension),0) AS sc_basic
        FROM scroll
        WHERE bankid = bank_id
          AND scrollyearmonth = period
          AND payperiod = period
        GROUP BY pponumber
    ) x
    GROUP BY ppono
) f

LEFT JOIN pensionmaster pm 
    ON pm.OLDPPONUMBER = f.ppono
    AND pm.bankid = bank_id

LEFT JOIN scroll sc 
    ON sc.pponumber = f.ppono
    AND sc.bankid = bank_id
    AND sc.scrollyearmonth = period
    AND sc.payperiod = period

WHERE f.pm_basic IS NOT NULL
  AND f.sc_basic IS NOT NULL
  AND f.pm_basic != f.sc_basic limit p_limit offset p_offset;
  
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `unmatchedBasicDetailCount` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `unmatchedBasicDetailCount`(in bank_id int, in period varchar(45), out recordcount int)
BEGIN

SELECT 
   count(f.ppono)  into recordcount
FROM (
    -- Build summary ppono with pm_basic and sc_basic
    SELECT 
        ppono,
        MAX(pm_basic) AS pm_basic,
        MAX(sc_basic) AS sc_basic
    FROM (
        SELECT 
            OLDPPONUMBER AS ppono,
            COALESCE(MAX(PENSIONAMOUNT),0) AS pm_basic,
            NULL AS sc_basic
        FROM pensionmaster
        WHERE bankid = bank_id
        GROUP BY OLDPPONUMBER

        UNION ALL

        SELECT 
            pponumber AS ppono,
            NULL AS pm_basic,
            COALESCE(MAX(basicpension),0) AS sc_basic
        FROM scroll
        WHERE bankid = bank_id
          AND scrollyearmonth = period
          AND payperiod = period
        GROUP BY pponumber
    ) x
    GROUP BY ppono
) f

LEFT JOIN pensionmaster pm 
    ON pm.OLDPPONUMBER = f.ppono
    AND pm.bankid = bank_id

LEFT JOIN scroll sc 
    ON sc.pponumber = f.ppono
    AND sc.bankid = bank_id
    AND sc.scrollyearmonth = period
    AND sc.payperiod = period

WHERE f.pm_basic IS NOT NULL
  AND f.sc_basic IS NOT NULL
  AND f.pm_basic != f.sc_basic;
  
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `unmatchedBasicDetailNew` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `unmatchedBasicDetailNew`(in bank_id int, period varchar(45),in p_limit int, in p_offset int)
BEGIN
WITH sc AS (
    SELECT bankid, employeename,pensionersname,pponumber, accountnumber, basicpension, pensiontype
    FROM scroll
    WHERE bankid = bank_id
      AND scrollyearmonth = period
      AND payperiod = period
    GROUP BY bankid, pponumber, accountnumber
),

pm AS (
    SELECT bankid,EMPNAME, OLDPPONUMBER, PPONUMBER, PPBACCOUNTNUMBER,
           PENSIONAMOUNT, NFPAMOUNT
    FROM pensionmaster
    WHERE bankid = bank_id
    GROUP BY bankid, OLDPPONUMBER, PPONUMBER, PPBACCOUNTNUMBER
),
basic_not_matched AS (

    -- ✅ Account Number Match but Amount Mismatch
    SELECT   
        sc.bankid,
        employeename,
        pensionersname,
        sc.pponumber,
        sc.accountnumber,
        sc.basicpension,
        sc.pensiontype,

		pm.EMPNAME,
        pm.OLDPPONUMBER,        
        pm.PPONUMBER as newpponumber,
        pm.PPBACCOUNTNUMBER,
        pm.PENSIONAMOUNT,
        pm.NFPAMOUNT

      

    FROM sc
    JOIN pm 
        ON sc.accountnumber = pm.PPBACCOUNTNUMBER
    WHERE NOT (
            (sc.pensiontype = 'F' AND sc.basicpension = pm.NFPAMOUNT)
         OR (sc.basicpension = pm.PENSIONAMOUNT)
    )

    UNION

    -- ✅ OLD PPO Match but Amount Mismatch
    SELECT  
        sc.bankid,
        employeename,
        pensionersname,
        sc.pponumber,
        sc.accountnumber,
        sc.basicpension,
        sc.pensiontype,

		pm.EMPNAME,
        pm.OLDPPONUMBER,
        pm.PPONUMBER as newpponumber,
        pm.PPBACCOUNTNUMBER,
        pm.PENSIONAMOUNT,
        pm.NFPAMOUNT


    FROM sc
    JOIN pm 
        ON sc.pponumber = pm.OLDPPONUMBER
    WHERE NOT (
            (sc.pensiontype = 'F' AND sc.basicpension = pm.NFPAMOUNT)
         OR (sc.basicpension = pm.PENSIONAMOUNT)
    )

    UNION

    -- ✅ NEW PPO Match but Amount Mismatch
    SELECT  DISTINCT
        sc.bankid,
        employeename,
        pensionersname,
        sc.pponumber,
        sc.accountnumber,
        sc.basicpension,
        sc.pensiontype,

		pm.EMPNAME,
        pm.OLDPPONUMBER,
        pm.PPONUMBER as newpponumber,
        pm.PPBACCOUNTNUMBER,
        pm.PENSIONAMOUNT,
        pm.NFPAMOUNT


    FROM sc
    JOIN pm 
        ON sc.pponumber = pm.PPONUMBER
    WHERE NOT (
            (sc.pensiontype = 'F' AND sc.basicpension = pm.NFPAMOUNT)
         OR (sc.basicpension = pm.PENSIONAMOUNT)
    ))
    
    select count(*) over() as totrec, bum.* from basic_not_matched bum  order by pponumber,accountnumber limit p_limit offset p_offset;
    
   -- select * from scroll where bankid = 8 and scrollyearmonth = '202506' and payperiod = '202506' and pponumber = '20207310100054';
   -- select * from pensionmaster where bankid = 8 and pponumber = '20207310100054';


END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-20 13:07:25
