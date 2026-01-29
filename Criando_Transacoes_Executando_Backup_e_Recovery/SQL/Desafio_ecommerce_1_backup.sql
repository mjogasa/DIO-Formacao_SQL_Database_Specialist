-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: Desafio_ecommerce_1
-- ------------------------------------------------------
-- Server version	8.0.43

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `Desafio_ecommerce_1`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `Desafio_ecommerce_1` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `Desafio_ecommerce_1`;

--
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `id_cliente` int NOT NULL AUTO_INCREMENT,
  `tipo_cliente` enum('PF','PJ') DEFAULT NULL,
  `endereco` varchar(200) DEFAULT NULL,
  `telefone` varchar(45) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  PRIMARY KEY (`id_cliente`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
INSERT INTO `cliente` VALUES (1,'PF','Rua A, 10','11911111111','pf1@email.com'),(2,'PF','Rua B, 20','11911111112','pf2@email.com'),(3,'PF','Rua X, 33','11911111113','pf3@email.com'),(4,'PF','Rua D, 40','11911111114','pf4@email.com'),(5,'PF','Rua E, 50','11911111115','pf5@email.com'),(6,'PF','Rua F, 60','11911111116','pf6@email.com'),(7,'PF','Rua G, 70','11911111117','pf7@email.com'),(8,'PF','Rua H, 80','11911111118','pf8@email.com'),(9,'PF','Rua I, 90','11911111119','pf9@email.com'),(10,'PF','Rua J, 100','11911111120','pf10@email.com'),(11,'PJ','Av Empresa 1','1133333331','pj1@email.com'),(12,'PJ','Av Empresa 2','1133333332','pj2@email.com'),(13,'PJ','Av Empresa 3','1133333333','pj3@email.com'),(14,'PJ','Av Empresa 4','1133333334','pj4@email.com'),(15,'PJ','Av Empresa 5','1133333335','pj5@email.com');
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `cliente_pedido_pagamento`
--

DROP TABLE IF EXISTS `cliente_pedido_pagamento`;
/*!50001 DROP VIEW IF EXISTS `cliente_pedido_pagamento`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `cliente_pedido_pagamento` AS SELECT 
 1 AS `id_cliente`,
 1 AS `tipo_cliente`,
 1 AS `id_pedido`,
 1 AS `status_pagamento`,
 1 AS `data_pagamento`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `cliente_pedido_status`
--

DROP TABLE IF EXISTS `cliente_pedido_status`;
/*!50001 DROP VIEW IF EXISTS `cliente_pedido_status`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `cliente_pedido_status` AS SELECT 
 1 AS `Nome do Cliente`,
 1 AS `id_pedido`,
 1 AS `valor_pedido`,
 1 AS `data_pedido`,
 1 AS `status_envio`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `clientepf`
--

DROP TABLE IF EXISTS `clientepf`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientepf` (
  `id_cliente` int NOT NULL,
  `fname` varchar(10) DEFAULT NULL,
  `minit` char(3) DEFAULT NULL,
  `lname` varchar(20) DEFAULT NULL,
  `CPF` char(11) DEFAULT NULL,
  PRIMARY KEY (`id_cliente`),
  CONSTRAINT `clientepf_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientepf`
--

LOCK TABLES `clientepf` WRITE;
/*!40000 ALTER TABLE `clientepf` DISABLE KEYS */;
INSERT INTO `clientepf` VALUES (1,'Joao','A','Silva','11111111111'),(2,'Maria','B','Souza','22222222222'),(3,'Pedro','C','Oliveira','33333333333'),(4,'Ana','D','Costa','44444444444'),(5,'Carlos','E','Pereira','55555555555'),(6,'Lucas','F','Santos','66666666666'),(7,'Julia','G','Ramos','77777777777'),(8,'Marcos','H','Lima','88888888888'),(9,'Paula','I','Rocha','99999999999'),(10,'Rafael','J','Teixeira','10101010101');
/*!40000 ALTER TABLE `clientepf` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clientepj`
--

DROP TABLE IF EXISTS `clientepj`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientepj` (
  `id_cliente` int NOT NULL,
  `nome` varchar(100) NOT NULL,
  `CNPJ` char(14) DEFAULT NULL,
  PRIMARY KEY (`id_cliente`),
  CONSTRAINT `clientepj_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientepj`
--

LOCK TABLES `clientepj` WRITE;
/*!40000 ALTER TABLE `clientepj` DISABLE KEYS */;
INSERT INTO `clientepj` VALUES (11,'Empresa Alpha','11111111111111'),(12,'Empresa Beta','22222222222222'),(13,'Empresa Gama','33333333333333'),(14,'Empresa Delta','44444444444444'),(15,'Empresa Omega','55555555555555');
/*!40000 ALTER TABLE `clientepj` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `estoque`
--

DROP TABLE IF EXISTS `estoque`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `estoque` (
  `id_estoque` int NOT NULL AUTO_INCREMENT,
  `local` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id_estoque`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estoque`
--

LOCK TABLES `estoque` WRITE;
/*!40000 ALTER TABLE `estoque` DISABLE KEYS */;
INSERT INTO `estoque` VALUES (1,'SP'),(2,'RJ'),(3,'MG');
/*!40000 ALTER TABLE `estoque` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `estoque_produto`
--

DROP TABLE IF EXISTS `estoque_produto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `estoque_produto` (
  `id_estoque` int NOT NULL,
  `id_produto` int NOT NULL,
  `quantidade` int NOT NULL,
  PRIMARY KEY (`id_estoque`,`id_produto`),
  KEY `idx_estoque_produto_prod_qtd` (`id_produto`,`quantidade`),
  CONSTRAINT `estoque_produto_ibfk_1` FOREIGN KEY (`id_estoque`) REFERENCES `estoque` (`id_estoque`),
  CONSTRAINT `estoque_produto_ibfk_2` FOREIGN KEY (`id_produto`) REFERENCES `produto` (`id_produto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estoque_produto`
--

LOCK TABLES `estoque_produto` WRITE;
/*!40000 ALTER TABLE `estoque_produto` DISABLE KEYS */;
INSERT INTO `estoque_produto` VALUES (1,1,50),(1,2,200),(1,3,148),(2,4,100),(2,5,79),(3,6,64),(3,7,70),(1,8,300),(2,9,10),(3,10,15);
/*!40000 ALTER TABLE `estoque_produto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fornecedor`
--

DROP TABLE IF EXISTS `fornecedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fornecedor` (
  `id_fornecedor` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `CNPJ` char(14) NOT NULL,
  `email` varchar(100) NOT NULL,
  `Telefone` varchar(100) DEFAULT NULL,
  `endereco` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_fornecedor`),
  UNIQUE KEY `CNPJ` (`CNPJ`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fornecedor`
--

LOCK TABLES `fornecedor` WRITE;
/*!40000 ALTER TABLE `fornecedor` DISABLE KEYS */;
/*!40000 ALTER TABLE `fornecedor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fornecedor_produto`
--

DROP TABLE IF EXISTS `fornecedor_produto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fornecedor_produto` (
  `id_fornecedor` int NOT NULL,
  `id_produto` int NOT NULL,
  PRIMARY KEY (`id_fornecedor`,`id_produto`),
  KEY `id_produto` (`id_produto`),
  CONSTRAINT `fornecedor_produto_ibfk_1` FOREIGN KEY (`id_fornecedor`) REFERENCES `fornecedor` (`id_fornecedor`),
  CONSTRAINT `fornecedor_produto_ibfk_2` FOREIGN KEY (`id_produto`) REFERENCES `produto` (`id_produto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fornecedor_produto`
--

LOCK TABLES `fornecedor_produto` WRITE;
/*!40000 ALTER TABLE `fornecedor_produto` DISABLE KEYS */;
/*!40000 ALTER TABLE `fornecedor_produto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_pedido`
--

DROP TABLE IF EXISTS `item_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_pedido` (
  `id_pedido` int NOT NULL,
  `id_produto` int NOT NULL,
  `quantidade` int NOT NULL,
  `valor_produto` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_pedido`,`id_produto`),
  KEY `id_produto` (`id_produto`),
  CONSTRAINT `fk_item_pedido` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`) ON DELETE CASCADE,
  CONSTRAINT `fk_item_pedido_pedido` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`) ON DELETE CASCADE,
  CONSTRAINT `item_pedido_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`),
  CONSTRAINT `item_pedido_ibfk_2` FOREIGN KEY (`id_produto`) REFERENCES `produto` (`id_produto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_pedido`
--

LOCK TABLES `item_pedido` WRITE;
/*!40000 ALTER TABLE `item_pedido` DISABLE KEYS */;
INSERT INTO `item_pedido` VALUES (1,1,1,376.00),(2,8,1,2616.00),(3,2,1,676.00),(4,6,2,2847.00),(5,3,3,1645.00),(6,5,2,939.00),(7,6,1,894.00),(8,2,5,530.00),(9,5,1,1538.00),(11,4,1,639.00),(12,7,2,2923.00),(13,3,4,2995.00),(14,7,5,1138.00),(15,10,3,2534.00),(16,7,2,811.00),(17,7,3,1403.00),(18,6,3,1637.00),(19,7,3,744.00),(20,5,1,1469.00),(21,6,4,669.00),(22,8,1,1589.00),(23,6,1,1302.00),(24,1,4,987.00),(25,10,2,2948.00),(26,10,1,1300.00),(27,9,3,655.00),(28,8,1,1233.00),(29,8,2,406.00),(30,4,3,2774.00),(31,1,4,2927.00),(32,8,2,677.00),(33,10,1,906.00),(34,6,4,2114.00),(35,6,2,2229.00),(36,2,4,2863.00),(37,4,5,985.00),(38,1,5,1485.00),(39,7,1,2684.00),(40,8,3,302.00),(41,4,1,2771.00),(42,5,3,1894.00),(43,4,3,1392.00),(44,8,3,721.00),(46,10,5,737.00),(47,9,4,1882.00),(48,10,5,381.00),(49,6,1,2459.00),(50,7,5,2802.00),(66,3,2,120.00),(66,5,1,110.00);
/*!40000 ALTER TABLE `item_pedido` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_after_update_item_pedido` AFTER UPDATE ON `item_pedido` FOR EACH ROW begin
    declare v_valor_total decimal(10,2);

    -- recalcula o total do pedido
    select sum(quantidade * valor_produto)
    into v_valor_total
    from item_pedido
    where id_pedido = new.id_pedido;

    -- atualiza o pedido
    update pedido
    set valor_pedido = ifnull(v_valor_total, 0)
    where id_pedido = new.id_pedido;
end */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `metodo_pagamento`
--

DROP TABLE IF EXISTS `metodo_pagamento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `metodo_pagamento` (
  `id_metodo_pagamento` int NOT NULL AUTO_INCREMENT,
  `metodo_pagamento` enum('Pix','Cartão de Crédito','Cartão de Débito') NOT NULL,
  PRIMARY KEY (`id_metodo_pagamento`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `metodo_pagamento`
--

LOCK TABLES `metodo_pagamento` WRITE;
/*!40000 ALTER TABLE `metodo_pagamento` DISABLE KEYS */;
INSERT INTO `metodo_pagamento` VALUES (1,'Pix'),(2,'Cartão de Crédito'),(3,'Cartão de Débito');
/*!40000 ALTER TABLE `metodo_pagamento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pagamento`
--

DROP TABLE IF EXISTS `pagamento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pagamento` (
  `id_pagamento` int NOT NULL AUTO_INCREMENT,
  `id_pedido` int NOT NULL,
  `id_metodo_pagamento` int NOT NULL,
  `id_status_pagamento` int NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `data_pagamento` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_pagamento`),
  KEY `id_metodo_pagamento` (`id_metodo_pagamento`),
  KEY `id_status_pagamento` (`id_status_pagamento`),
  KEY `idx_pagamento_pedido_status_valor` (`id_pedido`,`id_status_pagamento`,`valor`),
  CONSTRAINT `fk_pagamento_pedido` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`) ON DELETE CASCADE,
  CONSTRAINT `pagamento_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`),
  CONSTRAINT `pagamento_ibfk_2` FOREIGN KEY (`id_metodo_pagamento`) REFERENCES `metodo_pagamento` (`id_metodo_pagamento`),
  CONSTRAINT `pagamento_ibfk_3` FOREIGN KEY (`id_status_pagamento`) REFERENCES `status_pagamento` (`id_status_pagamento`)
) ENGINE=InnoDB AUTO_INCREMENT=66 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pagamento`
--

LOCK TABLES `pagamento` WRITE;
/*!40000 ALTER TABLE `pagamento` DISABLE KEYS */;
INSERT INTO `pagamento` VALUES (1,1,3,2,376.00,'2026-01-21 11:33:34'),(2,2,1,2,2616.00,'2026-01-21 11:33:34'),(3,3,3,2,676.00,'2026-01-21 11:33:34'),(4,4,1,2,5694.00,'2026-01-21 11:33:34'),(5,5,3,2,4935.00,'2026-01-21 11:33:34'),(6,6,3,2,1878.00,'2026-01-21 11:33:34'),(7,7,2,2,894.00,'2026-01-21 11:33:34'),(8,8,2,2,2650.00,'2026-01-21 11:33:34'),(9,9,3,2,1538.00,'2026-01-21 11:33:34'),(11,11,1,2,639.00,'2026-01-21 11:33:34'),(12,12,2,2,5846.00,'2026-01-21 11:33:34'),(13,13,1,2,11980.00,'2026-01-21 11:33:34'),(14,14,3,2,5690.00,'2026-01-21 11:33:34'),(15,15,2,2,7602.00,'2026-01-21 11:33:34'),(16,16,1,2,1622.00,'2026-01-21 11:33:34'),(17,17,3,2,4209.00,'2026-01-21 11:33:34'),(18,18,3,2,4911.00,'2026-01-21 11:33:34'),(19,19,2,2,2232.00,'2026-01-21 11:33:34'),(20,20,3,2,1469.00,'2026-01-21 11:33:34'),(21,21,1,2,2676.00,'2026-01-21 11:33:34'),(22,22,1,2,1589.00,'2026-01-21 11:33:34'),(23,23,3,2,1302.00,'2026-01-21 11:33:34'),(24,24,3,2,3948.00,'2026-01-21 11:33:34'),(25,25,1,2,5896.00,'2026-01-21 11:33:34'),(26,26,3,2,1300.00,'2026-01-21 11:33:34'),(27,27,3,2,1965.00,'2026-01-21 11:33:34'),(28,28,1,2,1233.00,'2026-01-21 11:33:34'),(29,29,3,2,812.00,'2026-01-21 11:33:34'),(30,30,3,2,2774.00,'2026-01-21 11:33:34'),(31,31,3,2,11708.00,'2026-01-21 11:33:34'),(32,32,2,2,1354.00,'2026-01-21 11:33:34'),(33,33,2,2,906.00,'2026-01-21 11:33:34'),(34,34,3,2,8456.00,'2026-01-21 11:33:34'),(35,35,2,2,4458.00,'2026-01-21 11:33:34'),(36,36,2,2,11452.00,'2026-01-21 11:33:34'),(37,37,2,2,4925.00,'2026-01-21 11:33:34'),(38,38,2,2,7425.00,'2026-01-21 11:33:34'),(39,39,2,2,2684.00,'2026-01-21 11:33:34'),(40,40,3,2,906.00,'2026-01-21 11:33:34'),(41,41,1,2,2771.00,'2026-01-21 11:33:34'),(42,42,2,2,5682.00,'2026-01-21 11:33:34'),(43,43,2,2,4176.00,'2026-01-21 11:33:34'),(44,44,2,2,2163.00,'2026-01-21 11:33:34'),(46,46,2,2,3685.00,'2026-01-21 11:33:34'),(47,47,1,2,7528.00,'2026-01-21 11:33:34'),(48,48,3,2,1905.00,'2026-01-21 11:33:34'),(49,49,2,2,2459.00,'2026-01-21 11:33:34'),(50,50,2,2,14010.00,'2026-01-21 11:33:34'),(65,66,1,1,350.00,'2026-01-28 16:14:46');
/*!40000 ALTER TABLE `pagamento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido`
--

DROP TABLE IF EXISTS `pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido` (
  `id_pedido` int NOT NULL AUTO_INCREMENT,
  `id_cliente` int NOT NULL,
  `id_rastreio` int DEFAULT NULL,
  `data_pedido` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `valor_pedido` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_pedido`),
  KEY `id_cliente` (`id_cliente`),
  KEY `id_rastreio` (`id_rastreio`),
  CONSTRAINT `pedido_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`),
  CONSTRAINT `pedido_ibfk_2` FOREIGN KEY (`id_rastreio`) REFERENCES `rastreio` (`id_rastreio`)
) ENGINE=InnoDB AUTO_INCREMENT=68 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido`
--

LOCK TABLES `pedido` WRITE;
/*!40000 ALTER TABLE `pedido` DISABLE KEYS */;
INSERT INTO `pedido` VALUES (1,5,64,'2026-01-21 14:32:23',376.00),(2,6,2,'2026-01-21 14:32:23',2616.00),(3,3,3,'2026-01-21 14:32:23',676.00),(4,3,4,'2026-01-21 14:32:23',5694.00),(5,2,5,'2026-01-21 14:32:23',4935.00),(6,12,6,'2026-01-21 14:32:23',1878.00),(7,1,7,'2026-01-21 14:32:23',894.00),(8,11,8,'2026-01-21 14:32:23',2650.00),(9,14,9,'2026-01-21 14:32:23',1538.00),(11,1,11,'2026-01-21 14:32:23',639.00),(12,3,12,'2026-01-21 14:32:23',5846.00),(13,9,13,'2026-01-21 14:32:23',11980.00),(14,6,14,'2026-01-21 14:32:23',5690.00),(15,8,15,'2026-01-21 14:32:23',7602.00),(16,9,16,'2026-01-21 14:32:23',1622.00),(17,3,17,'2026-01-21 14:32:23',4209.00),(18,8,18,'2026-01-21 14:32:23',4911.00),(19,7,19,'2026-01-21 14:32:23',2232.00),(20,15,20,'2026-01-21 14:32:23',1469.00),(21,12,21,'2026-01-21 14:32:23',2676.00),(22,12,22,'2026-01-21 14:32:23',1589.00),(23,13,23,'2026-01-21 14:32:23',1302.00),(24,11,24,'2026-01-21 14:32:23',3948.00),(25,15,27,'2026-01-21 14:32:23',5896.00),(26,14,26,'2026-01-21 14:32:23',1300.00),(27,7,27,'2026-01-21 14:32:23',1965.00),(28,10,28,'2026-01-21 14:32:23',1233.00),(29,1,29,'2026-01-21 14:32:23',812.00),(30,2,30,'2026-01-21 14:32:23',8322.00),(31,14,31,'2026-01-21 14:32:23',11708.00),(32,1,32,'2026-01-21 14:32:23',1354.00),(33,2,33,'2026-01-21 14:32:23',906.00),(34,11,34,'2026-01-21 14:32:23',8456.00),(35,4,35,'2026-01-21 14:32:23',4458.00),(36,6,36,'2026-01-21 14:32:23',11452.00),(37,2,37,'2026-01-21 14:32:23',4925.00),(38,12,38,'2026-01-21 14:32:23',7425.00),(39,10,39,'2026-01-21 14:32:23',2684.00),(40,4,40,'2026-01-21 14:32:23',906.00),(41,7,41,'2026-01-21 14:32:23',2771.00),(42,11,42,'2026-01-21 14:32:23',5682.00),(43,5,43,'2026-01-21 14:32:23',4176.00),(44,3,44,'2026-01-21 14:32:23',2163.00),(46,2,46,'2026-01-21 14:32:23',3685.00),(47,10,47,'2026-01-21 14:32:23',7528.00),(48,7,48,'2026-01-21 14:32:23',1905.00),(49,9,49,'2026-01-21 14:32:23',2459.00),(50,2,50,'2026-01-21 14:32:23',14010.00),(66,1,66,'2026-01-28 19:14:28',350.00);
/*!40000 ALTER TABLE `pedido` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_before_insert_pedido` BEFORE INSERT ON `pedido` FOR EACH ROW begin
    -- Validação do valor do pedido
    if new.valor_pedido <= 0 then
        signal sqlstate '45000'
        set message_text = 'Valor do pedido deve ser maior que zero';
    end if;

    -- Cria rastreio automaticamente
    insert into rastreio (codigo_rastreio, data_atualizacao)
    values (
        concat('BR', lpad(floor(rand() * 100000000), 9, '0')),
        curdate()
    );

    -- Associa o rastreio criado ao pedido
    set new.id_rastreio = last_insert_id();
end */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_after_update_pedido` AFTER UPDATE ON `pedido` FOR EACH ROW begin
    declare v_ultimo_status int;
    declare v_novo_status int;
    -- executa só se o rastreio mudou
    if ifnull(old.id_rastreio, 0) <> ifnull(new.id_rastreio, 0) then
        -- status que queremos inserir
        select id_status
        into v_novo_status
        from status_envio
        where status_envio = 'Saiu para entrega'
        limit 1;
        -- último status registrado do pedido
        select id_status
        into v_ultimo_status
        from pedido_historico
        where id_pedido = new.id_pedido
        order by data_status desc
        limit 1;
        -- só insere se for diferente
        if v_ultimo_status is null or v_ultimo_status <> v_novo_status then
            insert into pedido_historico (
                id_pedido, id_status, data_status
            )
            values (
                new.id_pedido, v_novo_status,
                now()
            );
        end if;
    end if;
end */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_before_delete_pedido` BEFORE DELETE ON `pedido` FOR EACH ROW begin
	-- Guarda histórico
    insert into pedido_excluido (
		id_pedido, id_cliente, data_pedido, valor_pedido, data_exclusao)
	values (
		old.id_pedido, old.id_cliente, old.data_pedido, old.valor_pedido,
        now()
	);
    -- Remove dependências
    -- delete from item_pedido where id_pedido = old.id_pedido;
    -- delete from pedido_historico where id_pedido = old.id_pedido;
    -- delete from pagamento where id_pedido = old.id_pedido;
end */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `pedido_excluido`
--

DROP TABLE IF EXISTS `pedido_excluido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido_excluido` (
  `id_pedido` int DEFAULT NULL,
  `id_cliente` int DEFAULT NULL,
  `data_pedido` datetime DEFAULT NULL,
  `valor_pedido` decimal(10,2) DEFAULT NULL,
  `data_exclusao` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido_excluido`
--

LOCK TABLES `pedido_excluido` WRITE;
/*!40000 ALTER TABLE `pedido_excluido` DISABLE KEYS */;
INSERT INTO `pedido_excluido` VALUES (45,11,'2026-01-21 11:32:23',3766.00,'2026-01-23 14:55:44'),(64,1,'2026-01-23 15:12:06',350.00,'2026-01-28 15:51:23'),(10,8,'2026-01-21 11:32:23',4520.00,'2026-01-28 16:41:06');
/*!40000 ALTER TABLE `pedido_excluido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido_historico`
--

DROP TABLE IF EXISTS `pedido_historico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido_historico` (
  `id_historico` int NOT NULL AUTO_INCREMENT,
  `id_pedido` int DEFAULT NULL,
  `id_status` int DEFAULT NULL,
  `data_status` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_historico`),
  KEY `id_status` (`id_status`),
  KEY `fk_pedido_historico` (`id_pedido`),
  CONSTRAINT `fk_pedido_historico` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`) ON DELETE CASCADE,
  CONSTRAINT `pedido_historico_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`),
  CONSTRAINT `pedido_historico_ibfk_2` FOREIGN KEY (`id_status`) REFERENCES `status_envio` (`id_status`)
) ENGINE=InnoDB AUTO_INCREMENT=66 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido_historico`
--

LOCK TABLES `pedido_historico` WRITE;
/*!40000 ALTER TABLE `pedido_historico` DISABLE KEYS */;
INSERT INTO `pedido_historico` VALUES (1,7,3,'2026-01-21 11:33:32'),(2,11,3,'2026-01-21 11:33:32'),(3,29,3,'2026-01-21 11:33:32'),(4,32,2,'2026-01-21 11:33:32'),(5,5,2,'2026-01-21 11:33:32'),(6,30,2,'2026-01-21 11:33:32'),(7,33,2,'2026-01-21 11:33:32'),(8,37,4,'2026-01-21 11:33:32'),(9,46,2,'2026-01-21 11:33:32'),(10,50,4,'2026-01-21 11:33:32'),(11,3,4,'2026-01-21 11:33:32'),(12,4,1,'2026-01-21 11:33:32'),(13,12,1,'2026-01-21 11:33:32'),(14,17,3,'2026-01-21 11:33:32'),(15,44,4,'2026-01-21 11:33:32'),(16,35,3,'2026-01-21 11:33:32'),(17,40,1,'2026-01-21 11:33:32'),(18,1,1,'2026-01-21 11:33:32'),(19,43,1,'2026-01-21 11:33:32'),(20,2,3,'2026-01-21 11:33:32'),(21,14,3,'2026-01-21 11:33:32'),(22,36,1,'2026-01-21 11:33:32'),(23,19,1,'2026-01-21 11:33:32'),(24,27,1,'2026-01-21 11:33:32'),(25,41,3,'2026-01-21 11:33:32'),(26,48,1,'2026-01-21 11:33:32'),(28,15,2,'2026-01-21 11:33:32'),(29,18,3,'2026-01-21 11:33:32'),(30,13,2,'2026-01-21 11:33:32'),(31,16,3,'2026-01-21 11:33:32'),(32,49,3,'2026-01-21 11:33:32'),(33,28,4,'2026-01-21 11:33:32'),(34,39,1,'2026-01-21 11:33:32'),(35,47,3,'2026-01-21 11:33:32'),(36,8,2,'2026-01-21 11:33:32'),(37,24,1,'2026-01-21 11:33:32'),(38,34,2,'2026-01-21 11:33:32'),(39,42,4,'2026-01-21 11:33:32'),(41,6,1,'2026-01-21 11:33:32'),(42,21,1,'2026-01-21 11:33:32'),(43,22,1,'2026-01-21 11:33:32'),(44,38,1,'2026-01-21 11:33:32'),(45,23,4,'2026-01-21 11:33:32'),(46,9,1,'2026-01-21 11:33:32'),(47,26,1,'2026-01-21 11:33:32'),(48,31,2,'2026-01-21 11:33:32'),(49,20,3,'2026-01-21 11:33:32'),(50,25,2,'2026-01-21 11:33:32'),(64,1,2,'2026-01-23 15:49:40'),(65,1,2,'2026-01-23 15:51:08');
/*!40000 ALTER TABLE `pedido_historico` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produto`
--

DROP TABLE IF EXISTS `produto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produto` (
  `id_produto` int NOT NULL AUTO_INCREMENT,
  `descricao` varchar(100) NOT NULL,
  `categoria` enum('Eletrônico','Vestimenta','Brinquedo','Alimentos','Móveis') NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_produto`),
  KEY `idx_produto_categoria_id` (`categoria`,`id_produto`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produto`
--

LOCK TABLES `produto` WRITE;
/*!40000 ALTER TABLE `produto` DISABLE KEYS */;
INSERT INTO `produto` VALUES (1,'Notebook','Eletrônico',3780.00),(2,'Mouse','Eletrônico',86.40),(3,'Teclado','Eletrônico',162.00),(4,'Camisa','Vestimenta',126.00),(5,'Calça','Vestimenta',210.00),(6,'Boneca','Brinquedo',96.30),(7,'Carrinho','Brinquedo',117.70),(8,'Arroz','Alimentos',36.05),(9,'Sofa','Móveis',2800.00),(10,'Mesa','Móveis',1344.00);
/*!40000 ALTER TABLE `produto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `produto_quantidade_faturamento`
--

DROP TABLE IF EXISTS `produto_quantidade_faturamento`;
/*!50001 DROP VIEW IF EXISTS `produto_quantidade_faturamento`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `produto_quantidade_faturamento` AS SELECT 
 1 AS `descricao`,
 1 AS `total_vendido`,
 1 AS `faturamento_total`,
 1 AS `status_pagamento`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `rastreio`
--

DROP TABLE IF EXISTS `rastreio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rastreio` (
  `id_rastreio` int NOT NULL AUTO_INCREMENT,
  `codigo_rastreio` char(13) DEFAULT NULL,
  `data_atualizacao` date DEFAULT NULL,
  PRIMARY KEY (`id_rastreio`)
) ENGINE=InnoDB AUTO_INCREMENT=68 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rastreio`
--

LOCK TABLES `rastreio` WRITE;
/*!40000 ALTER TABLE `rastreio` DISABLE KEYS */;
INSERT INTO `rastreio` VALUES (1,'BR00000000001','2026-01-21'),(2,'BR00000000002','2026-01-21'),(3,'BR00000000003','2026-01-21'),(4,'BR00000000004','2026-01-21'),(5,'BR00000000005','2026-01-21'),(6,'BR00000000006','2026-01-21'),(7,'BR00000000007','2026-01-21'),(8,'BR00000000008','2026-01-21'),(9,'BR00000000009','2026-01-21'),(10,'BR00000000010','2026-01-21'),(11,'BR00000000011','2026-01-21'),(12,'BR00000000012','2026-01-21'),(13,'BR00000000013','2026-01-21'),(14,'BR00000000014','2026-01-21'),(15,'BR00000000015','2026-01-21'),(16,'BR00000000016','2026-01-21'),(17,'BR00000000017','2026-01-21'),(18,'BR00000000018','2026-01-21'),(19,'BR00000000019','2026-01-21'),(20,'BR00000000020','2026-01-21'),(21,'BR00000000021','2026-01-21'),(22,'BR00000000022','2026-01-21'),(23,'BR00000000023','2026-01-21'),(24,'BR00000000024','2026-01-21'),(25,'BR00000000025','2026-01-21'),(26,'BR00000000026','2026-01-21'),(27,'BR00000000027','2026-01-21'),(28,'BR00000000028','2026-01-21'),(29,'BR00000000029','2026-01-21'),(30,'BR00000000030','2026-01-21'),(31,'BR00000000031','2026-01-21'),(32,'BR00000000032','2026-01-21'),(33,'BR00000000033','2026-01-21'),(34,'BR00000000034','2026-01-21'),(35,'BR00000000035','2026-01-21'),(36,'BR00000000036','2026-01-21'),(37,'BR00000000037','2026-01-21'),(38,'BR00000000038','2026-01-21'),(39,'BR00000000039','2026-01-21'),(40,'BR00000000040','2026-01-21'),(41,'BR00000000041','2026-01-21'),(42,'BR00000000042','2026-01-21'),(43,'BR00000000043','2026-01-21'),(44,'BR00000000044','2026-01-21'),(45,'BR00000000045','2026-01-21'),(46,'BR00000000046','2026-01-21'),(47,'BR00000000047','2026-01-21'),(48,'BR00000000048','2026-01-21'),(49,'BR00000000049','2026-01-21'),(50,'BR00000000050','2026-01-21'),(64,'BR085235261','2026-01-23'),(66,'BR001407562','2026-01-28');
/*!40000 ALTER TABLE `rastreio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `status_envio`
--

DROP TABLE IF EXISTS `status_envio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `status_envio` (
  `id_status` int NOT NULL AUTO_INCREMENT,
  `status_envio` enum('Objeto postado','Saiu para entrega','Tentativa de entrega não efetuada','Entregue') DEFAULT NULL,
  PRIMARY KEY (`id_status`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `status_envio`
--

LOCK TABLES `status_envio` WRITE;
/*!40000 ALTER TABLE `status_envio` DISABLE KEYS */;
INSERT INTO `status_envio` VALUES (1,'Objeto postado'),(2,'Saiu para entrega'),(3,'Tentativa de entrega não efetuada'),(4,'Entregue');
/*!40000 ALTER TABLE `status_envio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `status_pagamento`
--

DROP TABLE IF EXISTS `status_pagamento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `status_pagamento` (
  `id_status_pagamento` int NOT NULL AUTO_INCREMENT,
  `status_pagamento` enum('Aguardando pagamento','Autorizado','Recusado','Cancelado','Estornado') DEFAULT NULL,
  PRIMARY KEY (`id_status_pagamento`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `status_pagamento`
--

LOCK TABLES `status_pagamento` WRITE;
/*!40000 ALTER TABLE `status_pagamento` DISABLE KEYS */;
INSERT INTO `status_pagamento` VALUES (1,'Aguardando pagamento'),(2,'Autorizado'),(3,'Recusado'),(4,'Cancelado'),(5,'Estornado');
/*!40000 ALTER TABLE `status_pagamento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `terceiro_vendedor`
--

DROP TABLE IF EXISTS `terceiro_vendedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `terceiro_vendedor` (
  `id_terceiro` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `CNPJ` char(14) NOT NULL,
  `email` varchar(100) NOT NULL,
  `Telefone` varchar(100) DEFAULT NULL,
  `endereco` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_terceiro`),
  UNIQUE KEY `CNPJ` (`CNPJ`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `terceiro_vendedor`
--

LOCK TABLES `terceiro_vendedor` WRITE;
/*!40000 ALTER TABLE `terceiro_vendedor` DISABLE KEYS */;
/*!40000 ALTER TABLE `terceiro_vendedor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendedor_terceiro_produto`
--

DROP TABLE IF EXISTS `vendedor_terceiro_produto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendedor_terceiro_produto` (
  `id_terceiro` int NOT NULL,
  `id_produto` int NOT NULL,
  PRIMARY KEY (`id_terceiro`,`id_produto`),
  KEY `id_produto` (`id_produto`),
  CONSTRAINT `vendedor_terceiro_produto_ibfk_1` FOREIGN KEY (`id_terceiro`) REFERENCES `terceiro_vendedor` (`id_terceiro`),
  CONSTRAINT `vendedor_terceiro_produto_ibfk_2` FOREIGN KEY (`id_produto`) REFERENCES `produto` (`id_produto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendedor_terceiro_produto`
--

LOCK TABLES `vendedor_terceiro_produto` WRITE;
/*!40000 ALTER TABLE `vendedor_terceiro_produto` DISABLE KEYS */;
/*!40000 ALTER TABLE `vendedor_terceiro_produto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Current Database: `Desafio_ecommerce_1`
--

USE `Desafio_ecommerce_1`;

--
-- Final view structure for view `cliente_pedido_pagamento`
--

/*!50001 DROP VIEW IF EXISTS `cliente_pedido_pagamento`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `cliente_pedido_pagamento` AS select `c`.`id_cliente` AS `id_cliente`,`c`.`tipo_cliente` AS `tipo_cliente`,`p`.`id_pedido` AS `id_pedido`,`sp`.`status_pagamento` AS `status_pagamento`,`pg`.`data_pagamento` AS `data_pagamento` from (((`cliente` `c` join `pedido` `p` on((`p`.`id_cliente` = `c`.`id_cliente`))) join `pagamento` `pg` on((`pg`.`id_pedido` = `p`.`id_pedido`))) join `status_pagamento` `sp` on((`sp`.`id_status_pagamento` = `pg`.`id_status_pagamento`))) where (`pg`.`data_pagamento` = (select max(`pg2`.`data_pagamento`) from `pagamento` `pg2` where (`pg2`.`id_pagamento` = `p`.`id_pedido`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `cliente_pedido_status`
--

/*!50001 DROP VIEW IF EXISTS `cliente_pedido_status`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `cliente_pedido_status` AS select coalesce(concat(`c_pf`.`fname`,' ',`c_pf`.`minit`,' ',`c_pf`.`lname`),`c_pj`.`nome`) AS `Nome do Cliente`,`p`.`id_pedido` AS `id_pedido`,`p`.`valor_pedido` AS `valor_pedido`,`p`.`data_pedido` AS `data_pedido`,`s`.`status_envio` AS `status_envio` from (((((`pedido` `p` join `cliente` `c` on((`c`.`id_cliente` = `p`.`id_cliente`))) left join `clientepf` `c_pf` on((`c_pf`.`id_cliente` = `c`.`id_cliente`))) left join `clientepj` `c_pj` on((`c_pj`.`id_cliente` = `c`.`id_cliente`))) join `pedido_historico` `ph` on((`ph`.`id_pedido` = `p`.`id_pedido`))) join `status_envio` `s` on((`s`.`id_status` = `ph`.`id_status`))) where (`ph`.`data_status` = (select max(`ph2`.`data_status`) from `pedido_historico` `ph2` where (`ph2`.`id_pedido` = `p`.`id_pedido`))) order by `p`.`id_cliente` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `produto_quantidade_faturamento`
--

/*!50001 DROP VIEW IF EXISTS `produto_quantidade_faturamento`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `produto_quantidade_faturamento` AS select `pr`.`descricao` AS `descricao`,sum(`i`.`quantidade`) AS `total_vendido`,sum((`i`.`quantidade` * `i`.`valor_produto`)) AS `faturamento_total`,`sp`.`status_pagamento` AS `status_pagamento` from (((`item_pedido` `i` join `produto` `pr` on((`pr`.`id_produto` = `i`.`id_produto`))) join `pagamento` `pg` on((`pg`.`id_pedido` = `i`.`id_pedido`))) join `status_pagamento` `sp` on((`sp`.`id_status_pagamento` = `pg`.`id_status_pagamento`))) group by `pr`.`id_produto`,`pr`.`descricao`,`sp`.`status_pagamento` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-29 14:17:27
