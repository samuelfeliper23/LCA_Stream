CREATE DATABASE IF NOT EXISTS lca_streaming
CHARACTER SET utf8mb4
COLLATE utf8mb4_general_ci;

USE lca_streaming;

-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: lca_streaming
-- ------------------------------------------------------
-- Server version	5.5.5-10.11.16-MariaDB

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
-- Table structure for table `avaliacoes`
--

DROP TABLE IF EXISTS `avaliacoes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `avaliacoes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `usuario_id` int(11) NOT NULL,
  `conteudo_id` int(11) NOT NULL,
  `nota` decimal(3,1) NOT NULL,
  `comentario` text DEFAULT NULL,
  `data_avaliacao` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_avaliacoes_usuario_conteudo` (`usuario_id`,`conteudo_id`),
  KEY `fk_avaliacoes_conteudos` (`conteudo_id`),
  CONSTRAINT `fk_avaliacoes_conteudos` FOREIGN KEY (`conteudo_id`) REFERENCES `conteudos` (`id`),
  CONSTRAINT `fk_avaliacoes_usuarios` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `chk_avaliacoes_nota` CHECK (`nota` >= 0 and `nota` <= 10)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `avaliacoes`
--

LOCK TABLES `avaliacoes` WRITE;
/*!40000 ALTER TABLE `avaliacoes` DISABLE KEYS */;
INSERT INTO `avaliacoes` VALUES (1,1,1,9.0,'Avalia��o de teste da conta 1.','2026-11-06 12:47:15');
/*!40000 ALTER TABLE `avaliacoes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `avaliacoes_externas`
--

DROP TABLE IF EXISTS `avaliacoes_externas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `avaliacoes_externas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `conteudo_id` int(11) NOT NULL,
  `fonte` varchar(50) NOT NULL,
  `nota` decimal(5,2) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_avaliacoes_externas_conteudo_fonte` (`conteudo_id`,`fonte`),
  CONSTRAINT `fk_avaliacoes_externas_conteudos` FOREIGN KEY (`conteudo_id`) REFERENCES `conteudos` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `avaliacoes_externas`
--

LOCK TABLES `avaliacoes_externas` WRITE;
/*!40000 ALTER TABLE `avaliacoes_externas` DISABLE KEYS */;
/*!40000 ALTER TABLE `avaliacoes_externas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categorias_eventos`
--

DROP TABLE IF EXISTS `categorias_eventos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categorias_eventos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(50) NOT NULL,
  `descricao` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_categorias_eventos_nome` (`nome`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorias_eventos`
--

LOCK TABLES `categorias_eventos` WRITE;
/*!40000 ALTER TABLE `categorias_eventos` DISABLE KEYS */;
INSERT INTO `categorias_eventos` VALUES (2,'Competi��es Esportivas','Categoria tempor�ria para testar o cadastro de eventos.');
/*!40000 ALTER TABLE `categorias_eventos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `conteudo_diretores`
--

DROP TABLE IF EXISTS `conteudo_diretores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `conteudo_diretores` (
  `conteudo_id` int(11) NOT NULL,
  `diretor_id` int(11) NOT NULL,
  PRIMARY KEY (`conteudo_id`,`diretor_id`),
  KEY `fk_conteudo_diretores_diretores` (`diretor_id`),
  CONSTRAINT `fk_conteudo_diretores_conteudos` FOREIGN KEY (`conteudo_id`) REFERENCES `conteudos` (`id`),
  CONSTRAINT `fk_conteudo_diretores_diretores` FOREIGN KEY (`diretor_id`) REFERENCES `diretores` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `conteudo_diretores`
--

LOCK TABLES `conteudo_diretores` WRITE;
/*!40000 ALTER TABLE `conteudo_diretores` DISABLE KEYS */;
INSERT INTO `conteudo_diretores` VALUES (2,1),(2,2);
/*!40000 ALTER TABLE `conteudo_diretores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `conteudo_generos`
--

DROP TABLE IF EXISTS `conteudo_generos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `conteudo_generos` (
  `conteudo_id` int(11) NOT NULL,
  `genero_id` int(11) NOT NULL,
  PRIMARY KEY (`conteudo_id`,`genero_id`),
  KEY `fk_conteudo_generos_generos` (`genero_id`),
  CONSTRAINT `fk_conteudo_generos_conteudos` FOREIGN KEY (`conteudo_id`) REFERENCES `conteudos` (`id`),
  CONSTRAINT `fk_conteudo_generos_generos` FOREIGN KEY (`genero_id`) REFERENCES `generos` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `conteudo_generos`
--

LOCK TABLES `conteudo_generos` WRITE;
/*!40000 ALTER TABLE `conteudo_generos` DISABLE KEYS */;
INSERT INTO `conteudo_generos` VALUES (2,1),(2,2);
/*!40000 ALTER TABLE `conteudo_generos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `conteudos`
--

DROP TABLE IF EXISTS `conteudos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `conteudos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `titulo` varchar(150) NOT NULL,
  `sinopse` text DEFAULT NULL,
  `tipo` varchar(10) NOT NULL,
  `ano_lancamento` year(4) DEFAULT NULL,
  `classificacao` varchar(10) DEFAULT NULL,
  `poster` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `chk_conteudos_tipo` CHECK (`tipo` in ('Filme','Serie'))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `conteudos`
--

LOCK TABLES `conteudos` WRITE;
/*!40000 ALTER TABLE `conteudos` DISABLE KEYS */;
INSERT INTO `conteudos` VALUES (1,'Conteúdo de Teste',NULL,'filme',NULL,NULL,NULL),(2,'Filme de Teste do LCA','Sinopse atualizada parcialmente com sucesso.','Filme',2025,'12 anos','poster-teste.jpg');
/*!40000 ALTER TABLE `conteudos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `curiosidades`
--

DROP TABLE IF EXISTS `curiosidades`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `curiosidades` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `conteudo_id` int(11) NOT NULL,
  `titulo` varchar(150) NOT NULL,
  `descricao` text NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_curiosidades_conteudos` (`conteudo_id`),
  CONSTRAINT `fk_curiosidades_conteudos` FOREIGN KEY (`conteudo_id`) REFERENCES `conteudos` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `curiosidades`
--

LOCK TABLES `curiosidades` WRITE;
/*!40000 ALTER TABLE `curiosidades` DISABLE KEYS */;
/*!40000 ALTER TABLE `curiosidades` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `diretores`
--

DROP TABLE IF EXISTS `diretores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `diretores` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(150) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `diretores`
--

LOCK TABLES `diretores` WRITE;
/*!40000 ALTER TABLE `diretores` DISABLE KEYS */;
INSERT INTO `diretores` VALUES (1,'Diretor de Teste A'),(2,'Diretor de Teste B');
/*!40000 ALTER TABLE `diretores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eventos`
--

DROP TABLE IF EXISTS `eventos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eventos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(150) NOT NULL,
  `categoria_id` int(11) NOT NULL,
  `descricao` text DEFAULT NULL,
  `data_evento` datetime DEFAULT NULL,
  `local_evento` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_eventos_categorias` (`categoria_id`),
  CONSTRAINT `fk_eventos_categorias` FOREIGN KEY (`categoria_id`) REFERENCES `categorias_eventos` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eventos`
--

LOCK TABLES `eventos` WRITE;
/*!40000 ALTER TABLE `eventos` DISABLE KEYS */;
/*!40000 ALTER TABLE `eventos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `favoritos`
--

DROP TABLE IF EXISTS `favoritos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `favoritos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `usuario_id` int(11) NOT NULL,
  `conteudo_id` int(11) NOT NULL,
  `data_adicao` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_favoritos_usuario_conteudo` (`usuario_id`,`conteudo_id`),
  KEY `fk_favoritos_conteudos` (`conteudo_id`),
  CONSTRAINT `fk_favoritos_conteudos` FOREIGN KEY (`conteudo_id`) REFERENCES `conteudos` (`id`),
  CONSTRAINT `fk_favoritos_usuarios` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `favoritos`
--

LOCK TABLES `favoritos` WRITE;
/*!40000 ALTER TABLE `favoritos` DISABLE KEYS */;
INSERT INTO `favoritos` VALUES (2,2,1,'2026-11-06 11:34:52');
/*!40000 ALTER TABLE `favoritos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `generos`
--

DROP TABLE IF EXISTS `generos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `generos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_generos_nome` (`nome`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `generos`
--

LOCK TABLES `generos` WRITE;
/*!40000 ALTER TABLE `generos` DISABLE KEYS */;
INSERT INTO `generos` VALUES (1,'Ação'),(6,'Aventura'),(2,'Comédia'),(3,'Drama'),(4,'Ficção Científica'),(7,'Romance'),(8,'Suspense'),(5,'Terror');
/*!40000 ALTER TABLE `generos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `historico`
--

DROP TABLE IF EXISTS `historico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `historico` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `usuario_id` int(11) NOT NULL,
  `conteudo_id` int(11) NOT NULL,
  `data_assistido` datetime NOT NULL DEFAULT current_timestamp(),
  `progresso` decimal(5,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_historico_usuarios` (`usuario_id`),
  KEY `fk_historico_conteudos` (`conteudo_id`),
  CONSTRAINT `fk_historico_conteudos` FOREIGN KEY (`conteudo_id`) REFERENCES `conteudos` (`id`),
  CONSTRAINT `fk_historico_usuarios` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `chk_historico_progresso` CHECK (`progresso` is null or `progresso` >= 0 and `progresso` <= 100)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `historico`
--

LOCK TABLES `historico` WRITE;
/*!40000 ALTER TABLE `historico` DISABLE KEYS */;
INSERT INTO `historico` VALUES (1,1,1,'2026-11-06 14:53:05',NULL);
/*!40000 ALTER TABLE `historico` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `interacoes_ia`
--

DROP TABLE IF EXISTS `interacoes_ia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `interacoes_ia` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `usuario_id` int(11) NOT NULL,
  `conteudo_id` int(11) DEFAULT NULL,
  `mensagem_usuario` text NOT NULL,
  `resposta_ia` text NOT NULL,
  `data_interacao` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_interacoes_ia_usuarios` (`usuario_id`),
  KEY `fk_interacoes_ia_conteudos` (`conteudo_id`),
  CONSTRAINT `fk_interacoes_ia_conteudos` FOREIGN KEY (`conteudo_id`) REFERENCES `conteudos` (`id`),
  CONSTRAINT `fk_interacoes_ia_usuarios` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `interacoes_ia`
--

LOCK TABLES `interacoes_ia` WRITE;
/*!40000 ALTER TABLE `interacoes_ia` DISABLE KEYS */;
INSERT INTO `interacoes_ia` VALUES (2,1,1,'Quais filmes de ação você recomenda?','Recomendo começar por filmes de ação clássicos e produções recentes bem avaliadas.','2026-11-06 15:28:51');
/*!40000 ALTER TABLE `interacoes_ia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `preferencias_usuario`
--

DROP TABLE IF EXISTS `preferencias_usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `preferencias_usuario` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `usuario_id` int(11) NOT NULL,
  `genero_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_preferencias_usuario_genero` (`usuario_id`,`genero_id`),
  KEY `fk_preferencias_usuario_generos` (`genero_id`),
  CONSTRAINT `fk_preferencias_usuario_generos` FOREIGN KEY (`genero_id`) REFERENCES `generos` (`id`),
  CONSTRAINT `fk_preferencias_usuario_usuarios` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `preferencias_usuario`
--

LOCK TABLES `preferencias_usuario` WRITE;
/*!40000 ALTER TABLE `preferencias_usuario` DISABLE KEYS */;
INSERT INTO `preferencias_usuario` VALUES (1,1,1);
/*!40000 ALTER TABLE `preferencias_usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `preferencias_usuario_conteudos`
--

DROP TABLE IF EXISTS `preferencias_usuario_conteudos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `preferencias_usuario_conteudos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `usuario_id` int(11) NOT NULL,
  `conteudo_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_preferencias_usuario_conteudos` (`usuario_id`,`conteudo_id`),
  KEY `fk_pref_conteudos_conteudos` (`conteudo_id`),
  CONSTRAINT `fk_pref_conteudos_conteudos` FOREIGN KEY (`conteudo_id`) REFERENCES `conteudos` (`id`),
  CONSTRAINT `fk_pref_conteudos_usuarios` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `preferencias_usuario_conteudos`
--

LOCK TABLES `preferencias_usuario_conteudos` WRITE;
/*!40000 ALTER TABLE `preferencias_usuario_conteudos` DISABLE KEYS */;
INSERT INTO `preferencias_usuario_conteudos` VALUES (1,1,1);
/*!40000 ALTER TABLE `preferencias_usuario_conteudos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `preferencias_usuario_diretores`
--

DROP TABLE IF EXISTS `preferencias_usuario_diretores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `preferencias_usuario_diretores` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `usuario_id` int(11) NOT NULL,
  `diretor_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_preferencias_usuario_diretores` (`usuario_id`,`diretor_id`),
  KEY `fk_pref_diretores_diretores` (`diretor_id`),
  CONSTRAINT `fk_pref_diretores_diretores` FOREIGN KEY (`diretor_id`) REFERENCES `diretores` (`id`),
  CONSTRAINT `fk_pref_diretores_usuarios` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `preferencias_usuario_diretores`
--

LOCK TABLES `preferencias_usuario_diretores` WRITE;
/*!40000 ALTER TABLE `preferencias_usuario_diretores` DISABLE KEYS */;
INSERT INTO `preferencias_usuario_diretores` VALUES (1,1,1);
/*!40000 ALTER TABLE `preferencias_usuario_diretores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `tipo_usuario` varchar(20) NOT NULL,
  `data_cadastro` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_usuarios_email` (`email`),
  CONSTRAINT `chk_usuarios_tipo` CHECK (`tipo_usuario` in ('usuario','admin'))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'Usuario Teste','teste20261106102743@exemplo.com','$2b$10$PF6guBSYUSDWVjYtdcX65O5EWeBFGl4ieeeHWd1rfeG7HAJ2BENKO','admin','2026-11-06 10:27:43'),(2,'Usuario Secundario','secundario@exemplo.com','$2b$10$zlC3f.AOXini/ooxjwHgdeOPeVaVnYXow.7qWo5rgLYmN/VKZl5f2','usuario','2026-11-06 11:33:13');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

SHOW CREATE TABLE conteudos;

SHOW TABLES;

SELECT COUNT(*) AS total_conteudos
FROM conteudos;

SELECT COUNT(*) AS total_conteudos
FROM conteudos;
SHOW TABLES;

SHOW CREATE TABLE conteudos_ia;

SHOW CREATE TABLE avaliacoes_externas;

SHOW CREATE TABLE conteudo_generos;

SHOW CREATE TABLE avaliacoes_externas;

SHOW CREATE TABLE conteudo_generos;

SELECT id, titulo, tipo
FROM conteudos
ORDER BY titulo;

SHOW CREATE TABLE conteudo_diretores;

SELECT id, nome FROM generos ORDER BY nome;

SELECT id, nome FROM diretores ORDER BY nome;

SELECT id, nome FROM generos ORDER BY nome;

SELECT
    COUNT(*) AS total_filmes,
    SUM(poster IS NOT NULL AND TRIM(poster) <> '') AS com_poster,
    SUM(sinopse IS NOT NULL AND TRIM(sinopse) <> '') AS com_sinopse,
    SUM(ano_lancamento IS NOT NULL) AS com_ano
FROM conteudos
WHERE id BETWEEN 4 AND 103;

SELECT id, nome FROM diretores ORDER BY nome;

SELECT id, titulo, poster
FROM conteudos
WHERE id IN (39, 79);

UPDATE conteudos
SET poster = CASE id
    WHEN 39 THEN 'https://image.tmdb.org/t/p/w500/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg'
    WHEN 79 THEN 'https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911r6m7haRef0WH.jpg'
END
WHERE id IN (39, 79)
AND (poster IS NULL OR TRIM(poster) = '');

SELECT id, titulo, poster
FROM conteudos
WHERE id IN (39, 79);

SELECT DISTINCT tipo
FROM conteudos
ORDER BY tipo;

SELECT
    COUNT(*) AS total,
    SUM(poster IS NOT NULL AND TRIM(poster) <> '') AS com_poster,
    SUM(poster IS NULL OR TRIM(poster) = '') AS sem_poster
FROM conteudos
WHERE id BETWEEN 4 AND 103;

SELECT
    COUNT(*) AS total,
    SUM(poster IS NOT NULL AND TRIM(poster) <> '') AS com_poster,
    SUM(poster IS NULL OR TRIM(poster) = '') AS sem_poster
FROM conteudos
WHERE id BETWEEN 4 AND 103;

SELECT id, titulo, ano_lancamento
FROM conteudos
WHERE id BETWEEN 4 AND 103
  AND (poster IS NULL OR TRIM(poster) = '')
ORDER BY id;


UPDATE conteudos
SET poster = CASE id
    WHEN 13 THEN 'https://image.tmdb.org/t/p/w500/42QPG6p7oLcLd4LQOPeSTLhqfMx.jpg'
    WHEN 31 THEN 'https://image.tmdb.org/t/p/w500/35IU0Mq0zFsN1mYwDGts5mKc77n.jpg'
    WHEN 35 THEN 'https://image.tmdb.org/t/p/w500/zdxQRP7mzczMJBwKnv8MCPRq7rQ.jpg'
    WHEN 49 THEN 'https://image.tmdb.org/t/p/w500/neZ0ykEsPqxamsX6o5QNUFILQrz.jpg'
    WHEN 57 THEN 'https://image.tmdb.org/t/p/w500/38Xr1JnV1ZcLQ55zmdSp6n475cZ.jpg'
    WHEN 77 THEN 'https://image.tmdb.org/t/p/w500/vuza0WqY239yBXOadKlGwJsZJFE.jpg'
    WHEN 78 THEN 'https://image.tmdb.org/t/p/w500/rHUg2AuIuLSIYMYFgavVwqt1jtc.jpg'
    WHEN 94 THEN 'https://image.tmdb.org/t/p/w500/5MwkWH9tYHv3mV9OdYTMR5qreIz.jpg'
END
WHERE id IN (13, 31, 35, 49, 57, 77, 78, 94)
AND (poster IS NULL OR TRIM(poster) = '');

SELECT id, titulo, poster
FROM conteudos
WHERE id IN (13, 31, 35, 49, 57, 77, 78, 94);

SELECT id, titulo, ano_lancamento
FROM conteudos
WHERE id BETWEEN 4 AND 103
  AND (poster IS NULL OR TRIM(poster) = '')
ORDER BY id;

UPDATE conteudos
SET poster = CASE id
    WHEN 5 THEN 'https://image.tmdb.org/t/p/w500/3bX6VVSMf0dvzk5pMT4ALG5A92d.jpg'
    WHEN 11 THEN 'https://image.tmdb.org/t/p/w500/tTREq5tTyYwmSLDRMhybJ82zXcX.jpg'
    WHEN 22 THEN 'https://image.tmdb.org/t/p/w500/gTZTCMmU7N0qTWJrSUOVBI70ZlA.jpg'
    WHEN 24 THEN 'https://image.tmdb.org/t/p/w500/cFsrA0Is5xode2INrPj1VJcQ18n.jpg'
    WHEN 26 THEN 'https://image.tmdb.org/t/p/w500/fybmkedrXx02p7i6TZMl9sC5NvM.jpg'
    WHEN 28 THEN 'https://image.tmdb.org/t/p/w500/ezUtb9m5DeLwL2gxi4gktzNCvQv.jpg'
    WHEN 37 THEN 'https://image.tmdb.org/t/p/w500/q0itEsso2drJXqH9kfdidxIT5dF.jpg'
    WHEN 38 THEN 'https://image.tmdb.org/t/p/w500/tmclkEpjeo4Zu564gf3KrwIOuKw.jpg'
    WHEN 46 THEN 'https://image.tmdb.org/t/p/w500/dmJW8IAKHKxFNiUnoDR7JfsK7Rp.jpg'
END
WHERE id IN (5, 11, 22, 24, 26, 28, 37, 38, 46)
AND (poster IS NULL OR TRIM(poster) = '');

SELECT id, titulo, ano_lancamento, poster
FROM conteudos
WHERE id BETWEEN 4 AND 103
  AND (poster IS NULL OR TRIM(poster) = '')
ORDER BY id;

SELECT
    id,
    titulo,
    sinopse,
    ano_lancamento,
    tipo
FROM conteudos
WHERE id = 103;

UPDATE conteudos
SET poster = 'https://image.tmdb.org/t/p/w500//4XAaMo2nBZR3eH8HU6AbPkBKEXI.jpg'
WHERE id = 103;

SELECT id, titulo, poster
FROM conteudos
WHERE id = 103;

UPDATE conteudos
SET poster = 'https://image.tmdb.org/t/p/w500/4XAaMo2nBZR3eH8HU6AbPkBKEXI.jpg'
WHERE id = 103;

SELECT id, titulo, poster
FROM conteudos
WHERE id = 103;

SELECT
    COUNT(*) AS total,
    COUNT(poster) AS com_poster
FROM conteudos
WHERE id BETWEEN 4 AND 103;

SELECT * FROM generos;

SELECT id, nome
FROM generos
ORDER BY nome ASC;

SELECT 
    c.id,
    c.titulo,
    g.id AS genero_id,
    g.nome AS genero
FROM conteudos c
INNER JOIN conteudo_generos cg ON c.id = cg.conteudo_id
INNER JOIN generos g ON cg.genero_id = g.id
ORDER BY g.nome, c.titulo;

SELECT
    c.id,
    c.titulo,
    c.tipo,
    a.conteudo_id
FROM animes a
INNER JOIN conteudos c
    ON c.id = a.conteudo_id
ORDER BY c.titulo;

SELECT *
FROM animes
WHERE conteudo_id IN (7, 23, 33, 38, 42);

SELECT
    a.conteudo_id,
    a.formato_anime,
    c.titulo,
    c.tipo
FROM animes a
INNER JOIN conteudos c
    ON c.id = a.conteudo_id
WHERE LOWER(a.formato_anime) = 'filme';

DELETE FROM animes
WHERE conteudo_id IN (7, 23, 33, 38, 42)
AND LOWER(formato_anime) = 'filme';

SELECT *
FROM animes
WHERE conteudo_id IN (7, 23, 33, 38, 42);

SELECT
    COUNT(*) AS total_animes
FROM animes;

SELECT
    COUNT(*) AS animes_com_embedding
FROM animes a
INNER JOIN conteudos_ia ia
    ON ia.conteudo_id = a.conteudo_id
WHERE ia.embedding IS NOT NULL
  AND ia.embedding <> '';
  
SELECT 
    c.id,
    c.titulo,
    c.tipo,
    a.formato_anime,
    ia.embedding IS NOT NULL AS possui_embedding
FROM
    animes a
        INNER JOIN
    conteudos c ON c.id = a.conteudo_id
        INNER JOIN
    conteudos_ia ia ON ia.conteudo_id = c.id
LIMIT 10;

SELECT * FROM animes LIMIT 5;

SELECT
    a.formato_anime,
    c.tipo AS tipo_conteudo,
    COUNT(*) AS quantidade
FROM animes a
INNER JOIN conteudos c
    ON c.id = a.conteudo_id
GROUP BY a.formato_anime, c.tipo;

SELECT COUNT(*) FROM animes;

SELECT
    conteudo_id,
    formato_anime
FROM animes;

SELECT 
    a.conteudo_id, c.titulo, c.tipo, a.formato_anime
FROM
    animes a
        LEFT JOIN
    conteudos c ON c.id = a.conteudo_id
ORDER BY a.conteudo_id;

SELECT id, titulo, tipo
FROM conteudos
WHERE id = 121;

SELECT DATABASE();

SELECT COUNT(*) FROM conteudos;

SELECT
    COUNT(*) AS total,
    COUNT(c.id) AS correspondentes,
    COUNT(*) - COUNT(c.id) AS orfaos
FROM animes a
LEFT JOIN conteudos c
    ON c.id = a.conteudo_id;
    
SHOW CREATE TABLE animes;

SELECT @@FOREIGN_KEY_CHECKS;

SELECT id, titulo
FROM conteudos
WHERE id IN (121, 139, 141, 154, 162, 163, 166, 169, 175, 184,
             185, 189, 209, 215, 216, 234, 237, 239, 251, 254,
             258, 265, 274, 289, 291, 297, 306, 317, 322, 324);
             
SELECT
    MIN(id) AS menor_id,
    MAX(id) AS maior_id,
    COUNT(*) AS total
FROM conteudos;

SELECT
    id,
    titulo,
    tipo
FROM conteudos
ORDER BY id DESC
LIMIT 15;

SELECT *
FROM animes
ORDER BY conteudo_id;

SHOW TABLE STATUS LIKE 'animes';

SHOW CREATE TABLE animes;

SELECT
    CONSTRAINT_NAME,
    TABLE_NAME,
    REFERENCED_TABLE_NAME,
    COLUMN_NAME,
    REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'lca_streaming'
AND TABLE_NAME = 'animes';

SHOW TABLE STATUS
WHERE Name IN ('conteudos', 'animes');

SHOW ENGINE INNODB STATUS;

SELECT
    @@GLOBAL.FOREIGN_KEY_CHECKS AS global_fk,
    @@SESSION.FOREIGN_KEY_CHECKS AS session_fk;
    
    SELECT
    COUNT(*) AS total_animes,
    SUM(c.id IS NULL) AS registros_orfaos,
    SUM(c.id IS NOT NULL) AS registros_validos
FROM animes a
LEFT JOIN conteudos c ON c.id = a.conteudo_id;

SELECT
    COUNT(*) AS total_animes,
    SUM(c.id IS NULL) AS registros_orfaos,
    SUM(c.id IS NOT NULL) AS registros_validos
FROM animes a
LEFT JOIN conteudos c ON c.id = a.conteudo_id;

SELECT
    COUNT(*) AS total,
    MIN(conteudo_id) AS menor_id,
    MAX(conteudo_id) AS maior_id
FROM animes;

CREATE TABLE IF NOT EXISTS animes (
    conteudo_id INT NOT NULL,
    formato_anime ENUM('filme','serie','ova','ona','especial')
        NOT NULL DEFAULT 'filme',
    ...
    CONSTRAINT fk_animes_conteudos
        FOREIGN KEY (conteudo_id) REFERENCES conteudos(id)
        ON DELETE CASCADE
);

INSERT IGNORE INTO animes (conteudo_id, formato_anime)
SELECT DISTINCT c.id, 'filme'
FROM tmp_catalogo_filmes t
JOIN conteudos c
  ON c.titulo = t.titulo
 AND c.ano_lancamento = t.ano_lancamento
WHERE t.genero = 'Anime';

SELECT
    a.conteudo_id,
    c.id AS id_encontrado,
    c.titulo
FROM animes a
LEFT JOIN conteudos c ON c.id = a.conteudo_id
ORDER BY a.conteudo_id;

SELECT
    'filmes' AS tabela,
    COUNT(*) AS orfaos
FROM filmes f
LEFT JOIN conteudos c ON c.id = f.conteudo_id
WHERE c.id IS NULL

UNION ALL

SELECT
    'conteudos_ia',
    COUNT(*)
FROM conteudos_ia ia
LEFT JOIN conteudos c ON c.id = ia.conteudo_id
WHERE c.id IS NULL;

SELECT
    'animes' AS tabela,
    COUNT(*) AS total,
    MIN(conteudo_id) AS menor_id,
    MAX(conteudo_id) AS maior_id
FROM animes

UNION ALL

SELECT
    'filmes',
    COUNT(*),
    MIN(conteudo_id),
    MAX(conteudo_id)
FROM filmes

UNION ALL

SELECT
    'conteudos_ia',
    COUNT(*),
    MIN(conteudo_id),
    MAX(conteudo_id)
FROM conteudos_ia;

SELECT
    COUNT(*) AS filmes_com_ia
FROM filmes f
INNER JOIN conteudos_ia ia
    ON ia.conteudo_id = f.conteudo_id;
    
SELECT
    COUNT(*) AS filmes_validos
FROM filmes f
INNER JOIN conteudos c
    ON c.id = f.conteudo_id;
    
    SELECT
    f.conteudo_id,
    ia.conteudo_id AS id_ia
FROM filmes f
INNER JOIN conteudos_ia ia
    ON ia.conteudo_id = f.conteudo_id
LEFT JOIN conteudos c
    ON c.id = f.conteudo_id
WHERE c.id IS NULL
ORDER BY f.conteudo_id
LIMIT 20;

DESCRIBE filmes;

DESCRIBE conteudos_ia;

SELECT
    COUNT(*) AS total,
    SUM(sinopse_expandida IS NOT NULL AND sinopse_expandida <> '') AS com_sinopse,
    SUM(contexto_ia IS NOT NULL AND contexto_ia <> '') AS com_contexto,
    SUM(temas IS NOT NULL AND temas <> '') AS com_temas,
    SUM(palavras_chave IS NOT NULL AND palavras_chave <> '') AS com_palavras_chave,
    SUM(embedding IS NOT NULL AND embedding <> '') AS com_embedding
FROM conteudos_ia
WHERE conteudo_id > 103;

SELECT
    conteudo_id,
    embedding_model,
    LENGTH(embedding) AS tamanho_embedding
FROM conteudos_ia
WHERE conteudo_id > 103
ORDER BY conteudo_id
LIMIT 10;

SELECT
    conteudo_id,
    LEFT(embedding, 100) AS inicio_embedding,
    RIGHT(embedding, 100) AS fim_embedding
FROM conteudos_ia
WHERE conteudo_id = 104;

SELECT
    conteudo_id,
    JSON_VALID(embedding) AS json_valido,
    JSON_LENGTH(embedding) AS dimensoes
FROM conteudos_ia
WHERE conteudo_id BETWEEN 104 AND 113
ORDER BY conteudo_id;

SHOW TABLES;

SELECT
    'conteudo_generos' AS tabela,
    COUNT(*) AS registros_orfaos
FROM conteudo_generos cg
LEFT JOIN conteudos c ON c.id = cg.conteudo_id
WHERE c.id IS NULL

UNION ALL

SELECT
    'conteudo_diretores',
    COUNT(*)
FROM conteudo_diretores cd
LEFT JOIN conteudos c ON c.id = cd.conteudo_id
WHERE c.id IS NULL;

SELECT
    COUNT(*) AS total,
    SUM(c.id IS NULL) AS registros_orfaos
FROM historico h
LEFT JOIN conteudos c ON c.id = h.conteudo_id;

SELECT
    id,
    titulo,
    ano_lancamento,
    tipo
FROM conteudos
ORDER BY id
LIMIT 15;

SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = DATABASE()
  AND TABLE_NAME IN ('filmes', 'conteudos_ia', 'animes')
  AND REFERENCED_TABLE_NAME IS NOT NULL;
  
  SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    DELETE_RULE,
    UPDATE_RULE
FROM information_schema.REFERENTIAL_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = DATABASE()
  AND TABLE_NAME IN ('filmes', 'conteudos_ia', 'animes');
  
  select * from filmesconteudo_idfilmesanimes;
  
  SELECT DISTINCT tipo
FROM conteudos
ORDER BY tipo;

SELECT
    COUNT(*) AS total,
    SUM(poster IS NOT NULL AND TRIM(poster) <> '') AS com_poster,
    SUM(poster IS NULL OR TRIM(poster) = '') AS sem_poster
FROM conteudos
WHERE id BETWEEN 4 AND 103;

UPDATE conteudos
SET poster = CASE id
    WHEN 39 THEN 'https://image.tmdb.org/t/p/w500/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg'
    WHEN 79 THEN 'https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911r6m7haRef0WH.jpg'
END
WHERE id IN (39, 79)
AND (poster IS NULL OR TRIM(poster) = '');

SELECT id, titulo, poster
FROM conteudos
WHERE id IN (39, 79);

SELECT
    COUNT(*) AS total,
    SUM(poster IS NOT NULL AND TRIM(poster) <> '') AS com_poster,
    SUM(poster IS NULL OR TRIM(poster) = '') AS sem_poster
FROM conteudos
WHERE id BETWEEN 4 AND 103;

SELECT id, titulo, ano_lancamento
FROM conteudos
WHERE id BETWEEN 4 AND 103
  AND (poster IS NULL OR TRIM(poster) = '')
ORDER BY id;


UPDATE conteudos
SET poster = CASE id
    WHEN 13 THEN 'https://image.tmdb.org/t/p/w500/42QPG6p7oLcLd4LQOPeSTLhqfMx.jpg'
    WHEN 31 THEN 'https://image.tmdb.org/t/p/w500/35IU0Mq0zFsN1mYwDGts5mKc77n.jpg'
    WHEN 35 THEN 'https://image.tmdb.org/t/p/w500/zdxQRP7mzczMJBwKnv8MCPRq7rQ.jpg'
    WHEN 49 THEN 'https://image.tmdb.org/t/p/w500/neZ0ykEsPqxamsX6o5QNUFILQrz.jpg'
    WHEN 57 THEN 'https://image.tmdb.org/t/p/w500/38Xr1JnV1ZcLQ55zmdSp6n475cZ.jpg'
    WHEN 77 THEN 'https://image.tmdb.org/t/p/w500/vuza0WqY239yBXOadKlGwJsZJFE.jpg'
    WHEN 78 THEN 'https://image.tmdb.org/t/p/w500/rHUg2AuIuLSIYMYFgavVwqt1jtc.jpg'
    WHEN 94 THEN 'https://image.tmdb.org/t/p/w500/5MwkWH9tYHv3mV9OdYTMR5qreIz.jpg'
END
WHERE id IN (13, 31, 35, 49, 57, 77, 78, 94)
AND (poster IS NULL OR TRIM(poster) = '');

SELECT id, titulo, poster
FROM conteudos
WHERE id IN (13, 31, 35, 49, 57, 77, 78, 94);

SELECT id, titulo, ano_lancamento
FROM conteudos
WHERE id BETWEEN 4 AND 103
  AND (poster IS NULL OR TRIM(poster) = '')
ORDER BY id;

UPDATE conteudos
SET poster = CASE id
    WHEN 5 THEN 'https://image.tmdb.org/t/p/w500/3bX6VVSMf0dvzk5pMT4ALG5A92d.jpg'
    WHEN 11 THEN 'https://image.tmdb.org/t/p/w500/tTREq5tTyYwmSLDRMhybJ82zXcX.jpg'
    WHEN 22 THEN 'https://image.tmdb.org/t/p/w500/gTZTCMmU7N0qTWJrSUOVBI70ZlA.jpg'
    WHEN 24 THEN 'https://image.tmdb.org/t/p/w500/cFsrA0Is5xode2INrPj1VJcQ18n.jpg'
    WHEN 26 THEN 'https://image.tmdb.org/t/p/w500/fybmkedrXx02p7i6TZMl9sC5NvM.jpg'
    WHEN 28 THEN 'https://image.tmdb.org/t/p/w500/ezUtb9m5DeLwL2gxi4gktzNCvQv.jpg'
    WHEN 37 THEN 'https://image.tmdb.org/t/p/w500/q0itEsso2drJXqH9kfdidxIT5dF.jpg'
    WHEN 38 THEN 'https://image.tmdb.org/t/p/w500/tmclkEpjeo4Zu564gf3KrwIOuKw.jpg'
    WHEN 46 THEN 'https://image.tmdb.org/t/p/w500/dmJW8IAKHKxFNiUnoDR7JfsK7Rp.jpg'
END
WHERE id IN (5, 11, 22, 24, 26, 28, 37, 38, 46)
AND (poster IS NULL OR TRIM(poster) = '');

SELECT id, titulo, ano_lancamento, poster
FROM conteudos
WHERE id BETWEEN 4 AND 103
  AND (poster IS NULL OR TRIM(poster) = '')
ORDER BY id;

SELECT
    id,
    titulo,
    sinopse,
    ano_lancamento,
    tipo
FROM conteudos
WHERE id = 103;

UPDATE conteudos
SET poster = 'https://image.tmdb.org/t/p/w500/POSTER_PATH'
WHERE id = 103;

SELECT id, titulo, poster
FROM conteudos
WHERE id = 103;

UPDATE conteudos
SET poster = 'https://image.tmdb.org/t/p/w500/4XAaMo2nBZR3eH8HU6AbPkBKEXI.jpg'
WHERE id = 103;

SELECT id, titulo, poster
FROM conteudos
WHERE id = 103;

SELECT
    COUNT(*) AS total,
    COUNT(poster) AS com_poster
FROM conteudos
WHERE id BETWEEN 4 AND 103;

USE lca_streaming;

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'lca_streaming'
  AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME, CONSTRAINT_NAME;


USE lca_streaming;

SELECT 'animes.conteudo_id -> conteudos.id' AS relacionamento, COUNT(*) AS orfaos
FROM animes c LEFT JOIN conteudos p ON c.conteudo_id = p.id
WHERE c.conteudo_id IS NOT NULL AND p.id IS NULL

UNION ALL
SELECT 'avaliacoes.conteudo_id -> conteudos.id', COUNT(*)
FROM avaliacoes c LEFT JOIN conteudos p ON c.conteudo_id = p.id
WHERE c.conteudo_id IS NOT NULL AND p.id IS NULL

UNION ALL
SELECT 'avaliacoes.usuario_id -> usuarios.id', COUNT(*)
FROM avaliacoes c LEFT JOIN usuarios p ON c.usuario_id = p.id
WHERE c.usuario_id IS NOT NULL AND p.id IS NULL

UNION ALL
SELECT 'avaliacoes_externas.conteudo_id -> conteudos.id', COUNT(*)
FROM avaliacoes_externas c LEFT JOIN conteudos p ON c.conteudo_id = p.id
WHERE c.conteudo_id IS NOT NULL AND p.id IS NULL

UNION ALL
SELECT 'conteudos_ia.conteudo_id -> conteudos.id', COUNT(*)
FROM conteudos_ia c LEFT JOIN conteudos p ON c.conteudo_id = p.id
WHERE c.conteudo_id IS NOT NULL AND p.id IS NULL

UNION ALL
SELECT 'conteudo_diretores.conteudo_id -> conteudos.id', COUNT(*)
FROM conteudo_diretores c LEFT JOIN conteudos p ON c.conteudo_id = p.id
WHERE c.conteudo_id IS NOT NULL AND p.id IS NULL

UNION ALL
SELECT 'conteudo_diretores.diretor_id -> diretores.id', COUNT(*)
FROM conteudo_diretores c LEFT JOIN diretores p ON c.diretor_id = p.id
WHERE c.diretor_id IS NOT NULL AND p.id IS NULL

UNION ALL
SELECT 'conteudo_generos.conteudo_id -> conteudos.id', COUNT(*)
FROM conteudo_generos c LEFT JOIN conteudos p ON c.conteudo_id = p.id
WHERE c.conteudo_id IS NOT NULL AND p.id IS NULL

UNION ALL
SELECT 'conteudo_generos.genero_id -> generos.id', COUNT(*)
FROM conteudo_generos c LEFT JOIN generos p ON c.genero_id = p.id
WHERE c.genero_id IS NOT NULL AND p.id IS NULL

UNION ALL
SELECT 'conversas_ia.usuario_id -> usuarios.id', COUNT(*)
FROM conversas_ia c LEFT JOIN usuarios p ON c.usuario_id = p.id
WHERE c.usuario_id IS NOT NULL AND p.id IS NULL

UNION ALL
SELECT 'curiosidades.conteudo_id -> conteudos.id', COUNT(*)
FROM curiosidades c LEFT JOIN conteudos p ON c.conteudo_id = p.id
WHERE c.conteudo_id IS NOT NULL AND p.id IS NULL

UNION ALL
SELECT 'eventos.categoria_id -> categorias_eventos.id', COUNT(*)
FROM eventos c LEFT JOIN categorias_eventos p ON c.categoria_id = p.id
WHERE c.categoria_id IS NOT NULL AND p.id IS NULL

UNION ALL
SELECT 'favoritos.conteudo_id -> conteudos.id', COUNT(*)
FROM favoritos c LEFT JOIN conteudos p ON c.conteudo_id = p.id
WHERE c.conteudo_id IS NOT NULL AND p.id IS NULL

UNION ALL
SELECT 'favoritos.usuario_id -> usuarios.id', COUNT(*)
FROM favoritos c LEFT JOIN usuarios p ON c.usuario_id = p.id
WHERE c.usuario_id IS NOT NULL AND p.id IS NULL

UNION ALL
SELECT 'filmes.conteudo_id -> conteudos.id', COUNT(*)
FROM filmes c LEFT JOIN conteudos p ON c.conteudo_id = p.id
WHERE c.conteudo_id IS NOT NULL AND p.id IS NULL

UNION ALL
SELECT 'historico.conteudo_id -> conteudos.id', COUNT(*)
FROM historico c LEFT JOIN conteudos p ON c.conteudo_id = p.id
WHERE c.conteudo_id IS NOT NULL AND p.id IS NULL

UNION ALL
SELECT 'historico.usuario_id -> usuarios.id', COUNT(*)
FROM historico c LEFT JOIN usuarios p ON c.usuario_id = p.id
WHERE c.usuario_id IS NOT NULL AND p.id IS NULL

UNION ALL
SELECT 'interacoes_ia.conteudo_id -> conteudos.id', COUNT(*)
FROM interacoes_ia c LEFT JOIN conteudos p ON c.conteudo_id = p.id
WHERE c.conteudo_id IS NOT NULL AND p.id IS NULL

UNION ALL
SELECT 'interacoes_ia.usuario_id -> usuarios.id', COUNT(*)
FROM interacoes_ia c LEFT JOIN usuarios p ON c.usuario_id = p.id
WHERE c.usuario_id IS NOT NULL AND p.id IS NULL

UNION ALL
SELECT 'mensagens_ia.conteudo_id -> conteudos.id', COUNT(*)
FROM mensagens_ia c LEFT JOIN conteudos p ON c.conteudo_id = p.id
WHERE c.conteudo_id IS NOT NULL AND p.id IS NULL

UNION ALL
SELECT 'mensagens_ia.conversa_id -> conversas_ia.id', COUNT(*)
FROM mensagens_ia c LEFT JOIN conversas_ia p ON c.conversa_id = p.id
WHERE c.conversa_id IS NOT NULL AND p.id IS NULL

UNION ALL
SELECT 'preferencias_usuario.genero_id -> generos.id', COUNT(*)
FROM preferencias_usuario c LEFT JOIN generos p ON c.genero_id = p.id
WHERE c.genero_id IS NOT NULL AND p.id IS NULL

UNION ALL
SELECT 'preferencias_usuario.usuario_id -> usuarios.id', COUNT(*)
FROM preferencias_usuario c LEFT JOIN usuarios p ON c.usuario_id = p.id
WHERE c.usuario_id IS NOT NULL AND p.id IS NULL

UNION ALL
SELECT 'preferencias_usuario_conteudos.conteudo_id -> conteudos.id', COUNT(*)
FROM preferencias_usuario_conteudos c LEFT JOIN conteudos p ON c.conteudo_id = p.id
WHERE c.conteudo_id IS NOT NULL AND p.id IS NULL

UNION ALL
SELECT 'preferencias_usuario_conteudos.usuario_id -> usuarios.id', COUNT(*)
FROM preferencias_usuario_conteudos c LEFT JOIN usuarios p ON c.usuario_id = p.id
WHERE c.usuario_id IS NOT NULL AND p.id IS NULL

UNION ALL
SELECT 'preferencias_usuario_diretores.diretor_id -> diretores.id', COUNT(*)
FROM preferencias_usuario_diretores c LEFT JOIN diretores p ON c.diretor_id = p.id
WHERE c.diretor_id IS NOT NULL AND p.id IS NULL

UNION ALL
SELECT 'preferencias_usuario_diretores.usuario_id -> usuarios.id', COUNT(*)
FROM preferencias_usuario_diretores c LEFT JOIN usuarios p ON c.usuario_id = p.id
WHERE c.usuario_id IS NOT NULL AND p.id IS NULL

ORDER BY orfaos DESC;


USE lca_streaming;

-- IDs órfãos de filmes
SELECT f.conteudo_id
FROM filmes f
LEFT JOIN conteudos c ON c.id = f.conteudo_id
WHERE c.id IS NULL
ORDER BY f.conteudo_id;

-- IDs órfãos de animes
SELECT a.conteudo_id
FROM animes a
LEFT JOIN conteudos c ON c.id = a.conteudo_id
WHERE c.id IS NULL
ORDER BY a.conteudo_id;

-- IDs órfãos de conteudos_ia
SELECT ci.conteudo_id
FROM conteudos_ia ci
LEFT JOIN conteudos c ON c.id = ci.conteudo_id
WHERE c.id IS NULL
ORDER BY ci.conteudo_id;

DESCRIBE conteudos;
DESCRIBE filmes;
DESCRIBE animes;
DESCRIBE conteudos_ia;


USE lca_streaming;

-- Quantidade e intervalo de IDs
SELECT 'conteudos' AS tabela, COUNT(*) AS registros,
       MIN(id) AS menor_id, MAX(id) AS maior_id
FROM conteudos

UNION ALL
SELECT 'filmes', COUNT(*), MIN(conteudo_id), MAX(conteudo_id)
FROM filmes

UNION ALL
SELECT 'animes', COUNT(*), MIN(conteudo_id), MAX(conteudo_id)
FROM animes

UNION ALL
SELECT 'conteudos_ia', COUNT(*), MIN(conteudo_id), MAX(conteudo_id)
FROM conteudos_ia;

-- Verificar quantos registros de IA possuem informações
SELECT
    COUNT(*) AS total_orfaos,
    SUM(sinopse_expandida IS NOT NULL) AS com_sinopse,
    SUM(contexto_ia IS NOT NULL) AS com_contexto,
    SUM(temas IS NOT NULL) AS com_temas,
    SUM(palavras_chave IS NOT NULL) AS com_palavras_chave,
    SUM(embedding IS NOT NULL) AS com_embedding
FROM conteudos_ia ci
LEFT JOIN conteudos c ON c.id = ci.conteudo_id
WHERE c.id IS NULL;

SELECT
    conteudo_id,
    embedding_model,
    LENGTH(embedding) AS tamanho_embedding
FROM conteudos_ia
WHERE embedding IS NOT NULL
ORDER BY conteudo_id;

SELECT
    ci.conteudo_id,
    ci.embedding_model,
    LENGTH(ci.embedding) AS tamanho,
    ci.sinopse_expandida IS NOT NULL AS tem_sinopse,
    ci.contexto_ia IS NOT NULL AS tem_contexto
FROM conteudos_ia ci
LEFT JOIN conteudos c ON c.id = ci.conteudo_id
WHERE c.id IS NULL
  AND ci.embedding IS NOT NULL
ORDER BY ci.conteudo_id;

SELECT
    COUNT(*) AS total,
    SUM(conteudo_id BETWEEN 104 AND 358) AS faixa_afetada,
    MIN(conteudo_id) AS menor_id,
    MAX(conteudo_id) AS maior_id
FROM conteudos_ia;

SHOW VARIABLES LIKE 'datadir';

SHOW TABLES;

SHOW TABLES FROM new_schema;

SELECT
    (SELECT COUNT(*) FROM conteudos) AS conteudos,
    (SELECT COUNT(*) FROM filmes) AS filmes,
    (SELECT COUNT(*) FROM animes) AS animes,
    (SELECT COUNT(*) FROM conteudos_ia) AS conteudos_ia;
    
    SELECT tipo, COUNT(*) AS quantidade
FROM conteudos
GROUP BY tipo;

SELECT id, titulo, ano_lancamento
FROM conteudos
ORDER BY titulo;

SELECT id, titulo, ano_lancamento
FROM conteudos
ORDER BY titulo;

SELECT VERSION();

SELECT
    (SELECT COUNT(*) FROM conteudos) AS total_conteudos,

    (SELECT COUNT(*)
     FROM conteudos_ia
     WHERE embedding IS NOT NULL
       AND embedding <> '') AS total_embeddings;
       
       SELECT
    COUNT(*) AS total_registros,
    COUNT(DISTINCT conteudo_id) AS conteudos_distintos,
    COUNT(embedding) AS embeddings_preenchidos
FROM conteudos_ia;

SELECT COUNT(*) AS embeddings_orfaos
FROM conteudos_ia ia
LEFT JOIN conteudos c
    ON c.id = ia.conteudo_id
WHERE ia.embedding IS NOT NULL
AND ia.embedding <> ''
AND c.id IS NULL;

SELECT
    ia.conteudo_id,
    ia.embedding IS NOT NULL AS possui_embedding,
    c.id AS conteudo_encontrado
FROM conteudos_ia ia
LEFT JOIN conteudos c
    ON c.id = ia.conteudo_id
WHERE c.id IS NULL
LIMIT 15;

SELECT
    MIN(id) AS menor_id,
    MAX(id) AS maior_id
FROM conteudos;

SELECT
    MIN(conteudo_id) AS menor_conteudo_id,
    MAX(conteudo_id) AS maior_conteudo_id
FROM conteudos_ia;

SELECT 
    c.id,
    c.titulo,
    c.sinopse,
    ia.sinopse_expandida,
    ia.contexto_ia,
    ia.temas,
    ia.palavras_chave,
    ia.atmosfera,
    ia.ritmo,
    ia.estilo_narrativo,
    ia.complexidade_narrativa,
    ia.embedding_model
FROM
    conteudos c
        INNER JOIN
    conteudos_ia ia ON ia.conteudo_id = c.id
WHERE
    c.titulo IN ('Ex Machina' , 'Into the Wild',
        'Another Earth',
        'Blade Runner: O Caçador de Androides',
        'Moon: O Outro Lado da Lua');
    
    SELECT
    COUNT(*) AS total,
    SUM(embedding IS NULL) AS embeddings_nulos,
    SUM(embedding = '') AS embeddings_vazios,
    SUM(embedding IS NOT NULL AND embedding <> '') AS embeddings_preenchidos,
    SUM(sinopse_expandida IS NULL OR sinopse_expandida = '') AS sem_sinopse_expandida,
    SUM(temas IS NULL OR temas = '') AS sem_temas,
    SUM(palavras_chave IS NULL OR palavras_chave = '') AS sem_palavras_chave
FROM conteudos_ia;
-- Dump completed on 2026-11-06 21:41:30