-- MySQL dump 10.13  Distrib 8.0.36, for Win64 (x86_64)
--
-- Host: localhost    Database: pizzasflask
-- ------------------------------------------------------
-- Server version	8.0.36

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
-- Table structure for table `clientes`
--

DROP TABLE IF EXISTS `clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombreCompleto` varchar(100) DEFAULT NULL,
  `direccion` varchar(120) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `fecha_registro` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientes`
--

LOCK TABLES `clientes` WRITE;
/*!40000 ALTER TABLE `clientes` DISABLE KEYS */;
INSERT INTO `clientes` VALUES (1,'Carlos Lopez','Calle Reforma 123','555-1111','2026-03-12 21:23:07'),(2,'Maria Fernandez','Avenida Insurgentes 456','555-2222','2026-03-12 21:23:07'),(3,'None','None','None','2026-03-12 21:32:57'),(4,'sxcsx','cdxcdx','4771281210','2026-03-12 21:37:47'),(5,'None','None','None','2026-03-12 22:11:17'),(6,'','','','2026-03-12 22:14:43'),(7,'','','','2026-03-12 22:15:09'),(8,'','','','2026-03-12 22:15:59'),(9,'','','','2026-03-12 22:19:14'),(10,'Andrea Godinez','honorio lll','4772003710','2026-03-12 22:42:27'),(11,'aranzazu','honorio lll','4771794963','2026-03-12 22:42:57'),(13,'naomi aranzazu esquivel teran','tercera orden','4792220836','2026-03-12 23:04:02'),(14,'Carlos Lopez','Calle Reforma 123','555-1111','2026-03-13 08:30:43'),(15,'Maria Fernandez','Avenida Insurgentes 456','555-2222','2026-03-13 08:30:43'),(18,'yair teran','tercera orden','4792220836','2026-03-13 09:33:42'),(23,'enrique','tercera orden','4776721668','2026-03-13 09:40:53'),(24,'Cesar Rodolfo ','San Cayetano #1004','4773939272','2026-03-13 10:48:35'),(25,'Cesar Rodolfo','San Cayetano #1004','4773636272','2026-03-13 10:59:26'),(26,'Omar Hernandezzz','Brazilia #1006','47925625832','2026-03-13 11:19:12'),(27,'Omar Hernandezzze','Brazilia #1006','47925625832','2026-03-13 11:57:58'),(28,'Omar Hernandezzze','Brazilia #1006','47925625832','2026-03-13 11:58:20'),(29,'Omar Hernandezzze','Brazilia #1006','47925625832','2026-03-13 11:59:32'),(30,'Omar Hernandezzze','Brazilia #1006','47925625832','2026-03-13 12:02:26'),(31,'ernersto godinez','tercera orden','4771794963','2026-03-13 12:08:53'),(32,'ernersto godinez','tercera orden','4771794963','2026-03-13 12:09:34');
/*!40000 ALTER TABLE `clientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_pedido`
--

DROP TABLE IF EXISTS `detalle_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_pedido` (
  `id` int NOT NULL AUTO_INCREMENT,
  `cantidad` int NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `pedido_id` int NOT NULL,
  `pizza_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_pedido_pizza` (`pedido_id`,`pizza_id`),
  KEY `pizza_id` (`pizza_id`),
  CONSTRAINT `detalle_pedido_ibfk_1` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`),
  CONSTRAINT `detalle_pedido_ibfk_2` FOREIGN KEY (`pizza_id`) REFERENCES `pizzas` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=63 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_pedido`
--

LOCK TABLES `detalle_pedido` WRITE;
/*!40000 ALTER TABLE `detalle_pedido` DISABLE KEYS */;
INSERT INTO `detalle_pedido` VALUES (1,2,90.00,1,1),(2,1,95.00,2,2),(3,6,900.00,3,3),(4,8,800.00,3,4),(5,2,100.00,4,5),(6,5,550.00,5,6),(7,8,400.00,6,7),(8,2,200.00,7,8),(9,8,800.00,8,9),(10,1,50.00,8,10),(11,7,350.00,9,11),(12,3,450.00,10,12),(13,7,630.00,10,13),(14,2,100.00,11,14),(16,40,6000.00,13,16),(22,1,100.00,18,22),(27,5,500.00,22,27),(28,9,630.00,22,28),(29,7,980.00,23,29),(30,3,210.00,23,30),(31,7,630.00,24,31),(32,3,180.00,24,32),(33,5,650.00,25,33),(34,7,350.00,25,34),(35,5,650.00,26,35),(36,1,50.00,26,36),(37,10,1100.00,26,37),(38,1,130.00,27,38),(39,1,90.00,27,39),(40,4,520.00,28,40),(41,3,300.00,28,41),(42,8,1120.00,29,42),(43,2,180.00,29,43),(44,1,50.00,29,44),(45,1,50.00,30,45),(46,3,300.00,31,46),(47,1,50.00,31,47),(48,8,1200.00,31,48),(49,1,130.00,32,49),(50,1,90.00,32,50),(51,6,420.00,32,51),(52,5,650.00,33,52),(53,1,90.00,33,53),(54,1,140.00,34,54),(55,1,90.00,35,55),(56,1,130.00,36,56),(57,1,90.00,36,57),(58,1,90.00,37,58),(59,1,100.00,37,59),(60,1,100.00,38,60),(61,12,1080.00,39,61),(62,15,1950.00,40,62);
/*!40000 ALTER TABLE `detalle_pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedidos`
--

DROP TABLE IF EXISTS `pedidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedidos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `fecha` date DEFAULT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  `cliente_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `cliente_id` (`cliente_id`),
  CONSTRAINT `pedidos_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedidos`
--

LOCK TABLES `pedidos` WRITE;
/*!40000 ALTER TABLE `pedidos` DISABLE KEYS */;
INSERT INTO `pedidos` VALUES (1,'2026-03-12',180.00,1),(2,'2026-03-12',140.00,2),(3,'2026-03-12',1700.00,3),(4,'2026-03-12',100.00,4),(5,'2026-03-12',550.00,5),(6,'2026-03-12',400.00,6),(7,'2026-03-12',200.00,7),(8,'2026-03-12',850.00,8),(9,'2026-03-12',350.00,9),(10,'2026-03-12',1080.00,10),(11,'2026-03-12',100.00,11),(13,'2026-03-12',6000.00,13),(14,'2026-03-13',180.00,1),(15,'2026-03-13',140.00,2),(18,'2026-03-13',100.00,18),(22,'2026-03-13',1130.00,23),(23,'2026-03-13',1190.00,13),(24,'2026-03-13',810.00,23),(25,'2026-03-13',1000.00,23),(26,'2026-03-13',1800.00,11),(27,'2026-03-13',220.00,11),(28,'2026-03-13',820.00,10),(29,'2026-03-13',1350.00,24),(30,'2026-03-13',50.00,25),(31,'2026-03-13',1550.00,26),(32,'2026-03-13',640.00,26),(33,'2026-03-13',740.00,26),(34,'2026-03-13',140.00,26),(35,'2026-03-13',90.00,27),(36,'2026-03-13',220.00,28),(37,'2026-03-13',190.00,29),(38,'2026-03-13',100.00,30),(39,'2026-03-13',1080.00,31),(40,'2026-03-13',1950.00,32);
/*!40000 ALTER TABLE `pedidos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pizzas`
--

DROP TABLE IF EXISTS `pizzas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pizzas` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tamanio` varchar(20) DEFAULT NULL,
  `ingredientes` varchar(200) DEFAULT NULL,
  `precio` decimal(8,2) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=63 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pizzas`
--

LOCK TABLES `pizzas` WRITE;
/*!40000 ALTER TABLE `pizzas` DISABLE KEYS */;
INSERT INTO `pizzas` VALUES (1,'Chica','Pepperoni',45.00),(2,'Mediana','Hawaiana',95.00),(3,'Grande','Jamon, Piña, Champiñones',150.00),(4,'Mediana','Piña, Champiñones',100.00),(5,'Chica','Jamon',50.00),(6,'Mediana','Jamon, Piña, Champiñones',110.00),(7,'Chica','Champiñones',50.00),(8,'Mediana','Jamon, Piña',100.00),(9,'Mediana','Piña, Champiñones',100.00),(10,'Chica','Jamon',50.00),(11,'Chica','Jamon',50.00),(12,'Grande','Jamon, Piña, Champiñones',150.00),(13,'Mediana','Piña',90.00),(14,'Chica','Champiñones',50.00),(15,'Mediana','Piña, Champiñones',100.00),(16,'Grande','Jamon, Piña, Champiñones',150.00),(17,'Chica','Pepperoni',45.00),(18,'Mediana','Hawaiana',95.00),(19,'Mediana','Piña',90.00),(20,'Mediana','Jamon',90.00),(21,'Mediana','Piña, Champiñones',100.00),(22,'Mediana','Jamon, Piña',100.00),(23,'Mediana','Jamon, Piña, Champiñones',110.00),(24,'Chica','Piña',50.00),(25,'Mediana','Piña',90.00),(26,'Grande','Jamon',130.00),(27,'Mediana','Piña, Champiñones',100.00),(28,'Chica','Jamon, Piña, Champiñones',70.00),(29,'Grande','Jamon, Piña',140.00),(30,'Chica','Jamon, Piña, Champiñones',70.00),(31,'Mediana','Piña',90.00),(32,'Chica','Jamon, Champiñones',60.00),(33,'Grande','Champiñones',130.00),(34,'Chica','Piña',50.00),(35,'Grande','Piña',130.00),(36,'Chica','Champiñones',50.00),(37,'Mediana','Jamon, Piña, Champiñones',110.00),(38,'Grande','Jamon',130.00),(39,'Mediana','Piña',90.00),(40,'Grande','Piña',130.00),(41,'Mediana','Jamon, Piña',100.00),(42,'Grande','Piña, Champiñones',140.00),(43,'Mediana','Jamon',90.00),(44,'Chica','Jamon',50.00),(45,'Chica','Piña',50.00),(46,'Mediana','Jamon, Piña',100.00),(47,'Chica','Champiñones',50.00),(48,'Grande','Jamon, Piña, Champiñones',150.00),(49,'Grande','Jamon',130.00),(50,'Mediana','Piña',90.00),(51,'Chica','Jamon, Piña, Champiñones',70.00),(52,'Grande','Jamon',130.00),(53,'Mediana','Jamon',90.00),(54,'Grande','Jamon, Champiñones',140.00),(55,'Mediana','Champiñones',90.00),(56,'Grande','Jamon',130.00),(57,'Mediana','Jamon',90.00),(58,'Mediana','Piña',90.00),(59,'Mediana','Jamon, Champiñones',100.00),(60,'Mediana','Jamon, Champiñones',100.00),(61,'Mediana','Champiñones',90.00),(62,'Grande','Piña',130.00);
/*!40000 ALTER TABLE `pizzas` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-13 12:21:51
