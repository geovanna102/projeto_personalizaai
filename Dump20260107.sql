CREATE DATABASE  IF NOT EXISTS `bd_personalizaai` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `bd_personalizaai`;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: bd_personalizaai
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `tb_contrato`
--

DROP TABLE IF EXISTS `tb_contrato`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_contrato` (
  `ID_contrato` int NOT NULL AUTO_INCREMENT,
  `tipoCont` char(3) DEFAULT NULL,
  `numCont` varchar(100) DEFAULT NULL,
  `dataCont` char(8) DEFAULT NULL,
  `prazo` char(8) DEFAULT NULL,
  `pagamento` char(6) DEFAULT NULL,
  `valor` varchar(100) DEFAULT NULL,
  `parcelas` char(2) DEFAULT NULL,
  `statusCont` char(5) DEFAULT NULL,
  `responsavel` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`ID_contrato`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_contrato`
--

LOCK TABLES `tb_contrato` WRITE;
/*!40000 ALTER TABLE `tb_contrato` DISABLE KEYS */;
/*!40000 ALTER TABLE `tb_contrato` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_dadoscliente`
--

DROP TABLE IF EXISTS `tb_dadoscliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_dadoscliente` (
  `ID_cliente` int NOT NULL AUTO_INCREMENT,
  `nome_razao` varchar(200) DEFAULT NULL,
  `cpf_cnpj` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `telefone` varchar(13) DEFAULT NULL,
  `tipo_cliente` char(2) DEFAULT NULL,
  PRIMARY KEY (`ID_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_dadoscliente`
--

LOCK TABLES `tb_dadoscliente` WRITE;
/*!40000 ALTER TABLE `tb_dadoscliente` DISABLE KEYS */;
INSERT INTO `tb_dadoscliente` VALUES (1,'Geovanna Alicia','134.835.544-16','geovannalicia01@gmail.com','5581987310812','PF'),(2,'Deyvid Wellington','152.269.864-75','deyvidwellington@gmail.com','5581981763956','PF');
/*!40000 ALTER TABLE `tb_dadoscliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_entrega`
--

DROP TABLE IF EXISTS `tb_entrega`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_entrega` (
  `ID_entrega` int NOT NULL AUTO_INCREMENT,
  `envio` char(4) DEFAULT NULL,
  `endereco` varchar(200) DEFAULT NULL,
  `valorfrete` decimal(6,2) DEFAULT NULL,
  `rastreio` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`ID_entrega`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_entrega`
--

LOCK TABLES `tb_entrega` WRITE;
/*!40000 ALTER TABLE `tb_entrega` DISABLE KEYS */;
/*!40000 ALTER TABLE `tb_entrega` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_materiais`
--

DROP TABLE IF EXISTS `tb_materiais`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_materiais` (
  `ID_material` int NOT NULL AUTO_INCREMENT,
  `pvc` decimal(6,2) DEFAULT NULL,
  `abs` decimal(6,2) DEFAULT NULL,
  `papel` decimal(6,2) DEFAULT NULL,
  `vinil` decimal(6,2) DEFAULT NULL,
  PRIMARY KEY (`ID_material`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_materiais`
--

LOCK TABLES `tb_materiais` WRITE;
/*!40000 ALTER TABLE `tb_materiais` DISABLE KEYS */;
/*!40000 ALTER TABLE `tb_materiais` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_operacionais`
--

DROP TABLE IF EXISTS `tb_operacionais`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_operacionais` (
  `ID_dadoOp` int NOT NULL AUTO_INCREMENT,
  `inicioProd` date DEFAULT NULL,
  `dataFinal` date DEFAULT NULL,
  `statusProd` char(4) DEFAULT NULL,
  `aprovLayout` varchar(100) DEFAULT NULL,
  `observacoes` text,
  PRIMARY KEY (`ID_dadoOp`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_operacionais`
--

LOCK TABLES `tb_operacionais` WRITE;
/*!40000 ALTER TABLE `tb_operacionais` DISABLE KEYS */;
/*!40000 ALTER TABLE `tb_operacionais` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_pedidos`
--

DROP TABLE IF EXISTS `tb_pedidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_pedidos` (
  `id_pedido` int NOT NULL AUTO_INCREMENT,
  `id_cliente` int DEFAULT NULL,
  `qnt_cracha` int DEFAULT NULL,
  `tp_cracha` char(3) DEFAULT NULL,
  `cracha_cor` char(2) DEFAULT NULL,
  `preco_cl` decimal(6,2) GENERATED ALWAYS AS ((case when (`tp_cracha` = _utf8mb4'NOR') then 5.00 when (`tp_cracha` = _utf8mb4'QRC') then 10.00 when (`tp_cracha` = _utf8mb4'RFD') then 20.00 when (`tp_cracha` = _utf8mb4'MAG') then 25.00 end)) VIRTUAL,
  `preco_pb` decimal(6,2) GENERATED ALWAYS AS ((`preco_cl` * 0.8)) VIRTUAL,
  `total` decimal(65,2) GENERATED ALWAYS AS ((`qnt_cracha` * (case when (`cracha_cor` = _utf8mb4'CL') then `preco_cl` when (`cracha_cor` = _utf8mb4'PB') then `preco_pb` end))) VIRTUAL,
  PRIMARY KEY (`id_pedido`),
  KEY `fk_cliente_pedido` (`id_cliente`),
  CONSTRAINT `fk_cliente_pedido` FOREIGN KEY (`id_cliente`) REFERENCES `tb_dadoscliente` (`ID_cliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_pedidos`
--

LOCK TABLES `tb_pedidos` WRITE;
/*!40000 ALTER TABLE `tb_pedidos` DISABLE KEYS */;
/*!40000 ALTER TABLE `tb_pedidos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_personalizacao`
--

DROP TABLE IF EXISTS `tb_personalizacao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_personalizacao` (
  `ID_tipoPers` int NOT NULL AUTO_INCREMENT,
  `foto` tinyint(1) NOT NULL DEFAULT '0',
  `nome_cargo` tinyint(1) NOT NULL DEFAULT '0',
  `departamento` tinyint(1) NOT NULL DEFAULT '0',
  `codigo` tinyint(1) NOT NULL DEFAULT '0',
  `layout` tinyint(1) NOT NULL DEFAULT '0',
  `impressaoFR_VER` tinyint(1) NOT NULL DEFAULT '0',
  `corte_especial` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`ID_tipoPers`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_personalizacao`
--

LOCK TABLES `tb_personalizacao` WRITE;
/*!40000 ALTER TABLE `tb_personalizacao` DISABLE KEYS */;
/*!40000 ALTER TABLE `tb_personalizacao` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-07 17:58:25
