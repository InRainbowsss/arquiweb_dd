CREATE DATABASE  IF NOT EXISTS `grupo01_sistema_medico` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `grupo01_sistema_medico`;
-- MySQL dump 10.13  Distrib 8.0.30, for Win64 (x86_64)
--
-- Host: localhost    Database: grupo01_sistema_medico
-- ------------------------------------------------------
-- Server version	8.0.30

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
-- Table structure for table `atencion_medica`
--

DROP TABLE IF EXISTS `atencion_medica`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `atencion_medica` (
  `idAtencion` int NOT NULL AUTO_INCREMENT,
  `idCita` int NOT NULL,
  `idTipoDiagnostico` int NOT NULL,
  `sintomas` text,
  `diagnostico` text,
  `tratamiento` text,
  `peso` decimal(5,2) DEFAULT NULL,
  `presionArterial` varchar(20) DEFAULT NULL,
  `temperatura` decimal(4,2) DEFAULT NULL,
  `estado` varchar(45) DEFAULT '1',
  PRIMARY KEY (`idAtencion`),
  KEY `fk_atencion_cita_idx` (`idCita`),
  KEY `fk_atencion_tipo_diag_idx` (`idTipoDiagnostico`),
  CONSTRAINT `fk_atencion_cita` FOREIGN KEY (`idCita`) REFERENCES `cita_medica` (`idCita`),
  CONSTRAINT `fk_atencion_tipo_diag` FOREIGN KEY (`idTipoDiagnostico`) REFERENCES `datacatalogo` (`idDataCatalogo`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `atencion_medica`
--

LOCK TABLES `atencion_medica` WRITE;
/*!40000 ALTER TABLE `atencion_medica` DISABLE KEYS */;
INSERT INTO `atencion_medica` VALUES (1,1,10,'Mareos leves y fatiga durante la mañana.','I10 - Hipertensión primaria (esencial).','Dieta baja en sodio, ejercicios aeróbicos y medicación.',68.50,'135/85',36.60,'1'),(2,2,9,'Mareos leves y fatiga durante la mañana.','I10 - Hipertensión primaria (esencial).','Dieta baja en sodio y control semanal.',68.50,'135/85',36.60,'1');
/*!40000 ALTER TABLE `atencion_medica` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `catalogo`
--

DROP TABLE IF EXISTS `catalogo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `catalogo` (
  `idCatalogo` int NOT NULL AUTO_INCREMENT,
  `descripcion` text,
  `estado` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`idCatalogo`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `catalogo`
--

LOCK TABLES `catalogo` WRITE;
/*!40000 ALTER TABLE `catalogo` DISABLE KEYS */;
INSERT INTO `catalogo` VALUES (1,'Especialidades Médicas','1'),(2,'Tipos de Cita','1'),(3,'Estados de Cita','1'),(4,'Tipos de Diagnóstico','1'),(5,'Vías de Administración','1'),(6,'Grupos Sanguíneos','1'),(7,'Días de la Semana','1');
/*!40000 ALTER TABLE `catalogo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cita_medica`
--

DROP TABLE IF EXISTS `cita_medica`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cita_medica` (
  `idCita` int NOT NULL AUTO_INCREMENT,
  `idPaciente` int NOT NULL,
  `idDoctor` int NOT NULL,
  `idTipoCita` int NOT NULL,
  `idEstadoCita` int NOT NULL,
  `fechaCita` date NOT NULL,
  `horaCita` time NOT NULL,
  `motivoConsulta` text,
  `estado` varchar(45) DEFAULT '1',
  PRIMARY KEY (`idCita`),
  KEY `fk_cita_paciente_idx` (`idPaciente`),
  KEY `fk_cita_doctor_idx` (`idDoctor`),
  KEY `fk_cita_tipo_idx` (`idTipoCita`),
  KEY `fk_cita_estado_idx` (`idEstadoCita`),
  CONSTRAINT `fk_cita_doctor` FOREIGN KEY (`idDoctor`) REFERENCES `usuario` (`idUsuario`),
  CONSTRAINT `fk_cita_estado` FOREIGN KEY (`idEstadoCita`) REFERENCES `datacatalogo` (`idDataCatalogo`),
  CONSTRAINT `fk_cita_paciente` FOREIGN KEY (`idPaciente`) REFERENCES `usuario` (`idUsuario`),
  CONSTRAINT `fk_cita_tipo` FOREIGN KEY (`idTipoCita`) REFERENCES `datacatalogo` (`idDataCatalogo`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cita_medica`
--

LOCK TABLES `cita_medica` WRITE;
/*!40000 ALTER TABLE `cita_medica` DISABLE KEYS */;
INSERT INTO `cita_medica` VALUES (1,3,2,4,7,'2026-09-15','09:00:00','Chequeo general y palpitaciones ocasionales.','1'),(2,3,2,4,6,'2026-09-22','10:30:00','Control de presión arterial.','1'),(3,3,2,4,6,'2026-11-20','09:00:00','Control de presión arterial.','1');
/*!40000 ALTER TABLE `cita_medica` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `datacatalogo`
--

DROP TABLE IF EXISTS `datacatalogo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `datacatalogo` (
  `idDataCatalogo` int NOT NULL AUTO_INCREMENT,
  `descripcion` text,
  `estado` varchar(45) DEFAULT NULL,
  `idCatalogo` int NOT NULL,
  PRIMARY KEY (`idDataCatalogo`),
  KEY `fk_DataCatalogo_catalogo1_idx` (`idCatalogo`),
  CONSTRAINT `fk_DataCatalogo_catalogo1` FOREIGN KEY (`idCatalogo`) REFERENCES `catalogo` (`idCatalogo`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `datacatalogo`
--

LOCK TABLES `datacatalogo` WRITE;
/*!40000 ALTER TABLE `datacatalogo` DISABLE KEYS */;
INSERT INTO `datacatalogo` VALUES (1,'Cardiología','1',1),(2,'Pediatría','1',1),(3,'Medicina General','1',1),(4,'Presencial','1',2),(5,'Virtual / Telemedicina','1',2),(6,'Programada','1',3),(7,'Atendida','1',3),(8,'Cancelada','1',3),(9,'Presuntivo','1',4),(10,'Definitivo','1',4),(11,'Vía Oral','1',5),(12,'Intravenosa','1',5),(13,'Tópica','1',5),(17,'A+','1',6),(18,'A-','1',6),(19,'B+','1',6),(20,'B-','1',6),(21,'AB+','1',6),(22,'AB-','1',6),(23,'O+','1',6),(24,'O-','1',6),(25,'Lunes','1',7),(26,'Martes','1',7),(27,'Miércoles','1',7),(28,'Jueves','1',7),(29,'Viernes','1',7),(30,'Sábado','1',7),(31,'Domingo','1',7);
/*!40000 ALTER TABLE `datacatalogo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_receta`
--

DROP TABLE IF EXISTS `detalle_receta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_receta` (
  `idDetalleReceta` int NOT NULL AUTO_INCREMENT,
  `idReceta` int NOT NULL,
  `idViaAdministracion` int NOT NULL,
  `medicamento` varchar(150) NOT NULL,
  `dosis` varchar(100) DEFAULT NULL,
  `frecuencia` varchar(100) DEFAULT NULL,
  `duracionTratamiento` varchar(100) DEFAULT NULL,
  `estado` varchar(45) DEFAULT '1',
  PRIMARY KEY (`idDetalleReceta`),
  KEY `fk_detreceta_receta_idx` (`idReceta`),
  KEY `fk_detreceta_via_idx` (`idViaAdministracion`),
  CONSTRAINT `fk_detreceta_receta` FOREIGN KEY (`idReceta`) REFERENCES `receta_medica` (`idReceta`),
  CONSTRAINT `fk_detreceta_via` FOREIGN KEY (`idViaAdministracion`) REFERENCES `datacatalogo` (`idDataCatalogo`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_receta`
--

LOCK TABLES `detalle_receta` WRITE;
/*!40000 ALTER TABLE `detalle_receta` DISABLE KEYS */;
INSERT INTO `detalle_receta` VALUES (1,1,11,'Losartán 50mg','1 tableta','Cada 24 horas','30 días','1'),(2,1,11,'Aspirina 100mg','1 tableta','Cada 24 horas tras el almuerzo','15 días','1');
/*!40000 ALTER TABLE `detalle_receta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `especialidad_medica`
--

DROP TABLE IF EXISTS `especialidad_medica`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `especialidad_medica` (
  `idEspecialidad` int NOT NULL AUTO_INCREMENT,
  `idDoctor` int NOT NULL,
  `idEspecialidadTipo` int NOT NULL,
  `colegiatura` varchar(45) DEFAULT NULL,
  `estado` varchar(45) DEFAULT '1',
  PRIMARY KEY (`idEspecialidad`),
  KEY `fk_esp_doctor_idx` (`idDoctor`),
  KEY `fk_esp_datacatalogo_idx` (`idEspecialidadTipo`),
  CONSTRAINT `fk_esp_datacatalogo` FOREIGN KEY (`idEspecialidadTipo`) REFERENCES `datacatalogo` (`idDataCatalogo`),
  CONSTRAINT `fk_esp_doctor` FOREIGN KEY (`idDoctor`) REFERENCES `usuario` (`idUsuario`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `especialidad_medica`
--

LOCK TABLES `especialidad_medica` WRITE;
/*!40000 ALTER TABLE `especialidad_medica` DISABLE KEYS */;
INSERT INTO `especialidad_medica` VALUES (1,2,1,'CMP-58492','1'),(2,2,3,'CMP-58492','1'),(3,2,1,'CMP-58492','1');
/*!40000 ALTER TABLE `especialidad_medica` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `historia_clinica`
--

DROP TABLE IF EXISTS `historia_clinica`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `historia_clinica` (
  `idHistoriaClinica` int NOT NULL AUTO_INCREMENT,
  `idPaciente` int NOT NULL,
  `numeroHistoria` varchar(20) NOT NULL,
  `idGrupoSanguineo` int NOT NULL,
  `alergias` text,
  `antecedentes` text,
  `estado` varchar(45) DEFAULT '1',
  PRIMARY KEY (`idHistoriaClinica`),
  UNIQUE KEY `numeroHistoria_UNIQUE` (`numeroHistoria`),
  KEY `fk_hist_paciente_idx` (`idPaciente`),
  KEY `fk_hist_grupo_sang_idx` (`idGrupoSanguineo`),
  CONSTRAINT `fk_hist_grupo_sang` FOREIGN KEY (`idGrupoSanguineo`) REFERENCES `datacatalogo` (`idDataCatalogo`),
  CONSTRAINT `fk_hist_paciente` FOREIGN KEY (`idPaciente`) REFERENCES `usuario` (`idUsuario`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `historia_clinica`
--

LOCK TABLES `historia_clinica` WRITE;
/*!40000 ALTER TABLE `historia_clinica` DISABLE KEYS */;
INSERT INTO `historia_clinica` VALUES (1,3,'HC-2026-0001',23,'Alergia a la Penicilina','Hipertensión arterial en rama familiar materna.','1'),(2,3,'HC-2026-0002',23,'Alergia a la Penicilina','Hipertensión arterial en rama familiar materna.','1');
/*!40000 ALTER TABLE `historia_clinica` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `horario_medico`
--

DROP TABLE IF EXISTS `horario_medico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `horario_medico` (
  `idHorario` int NOT NULL AUTO_INCREMENT,
  `idDoctor` int NOT NULL,
  `idDiaSemana` int NOT NULL,
  `horaInicio` time NOT NULL,
  `horaFin` time NOT NULL,
  `consultorio` varchar(45) DEFAULT NULL,
  `estado` varchar(45) DEFAULT '1',
  PRIMARY KEY (`idHorario`),
  KEY `fk_hor_doctor_idx` (`idDoctor`),
  KEY `fk_hor_dia_semana_idx` (`idDiaSemana`),
  CONSTRAINT `fk_hor_dia_semana` FOREIGN KEY (`idDiaSemana`) REFERENCES `datacatalogo` (`idDataCatalogo`),
  CONSTRAINT `fk_hor_doctor` FOREIGN KEY (`idDoctor`) REFERENCES `usuario` (`idUsuario`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `horario_medico`
--

LOCK TABLES `horario_medico` WRITE;
/*!40000 ALTER TABLE `horario_medico` DISABLE KEYS */;
INSERT INTO `horario_medico` VALUES (1,2,25,'08:00:00','13:00:00','Consultorio 201','1'),(2,2,27,'14:00:00','18:00:00','Consultorio 201','1'),(3,2,26,'08:00:00','13:00:00','Consultorio 201','1');
/*!40000 ALTER TABLE `horario_medico` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `opcion`
--

DROP TABLE IF EXISTS `opcion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `opcion` (
  `idOpcion` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) DEFAULT NULL,
  `estado` varchar(45) DEFAULT NULL,
  `ruta` text,
  `tipo` smallint DEFAULT NULL,
  PRIMARY KEY (`idOpcion`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `opcion`
--

LOCK TABLES `opcion` WRITE;
/*!40000 ALTER TABLE `opcion` DISABLE KEYS */;
INSERT INTO `opcion` VALUES (22,'Gestión de Usuarios','1','crudUsuario',1),(23,'Configuración de Horarios','1','horarioMedico',1),(24,'Especialidades Médicas','1','especialidades',1),(25,'Reserva de Citas','1','reservaCita',2),(26,'Gestión de Citas','1','gestionCitas',2),(27,'Atención Médica','1','atencionMedica',3),(28,'Historia Clínica','1','historiaClinica',3),(29,'Emisión de Recetas','1','emitirReceta',3),(30,'Despacho de Recetas','1','despachoReceta',4);
/*!40000 ALTER TABLE `opcion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `receta_medica`
--

DROP TABLE IF EXISTS `receta_medica`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `receta_medica` (
  `idReceta` int NOT NULL AUTO_INCREMENT,
  `idAtencion` int NOT NULL,
  `codigoReceta` varchar(45) DEFAULT NULL,
  `indicacionesGenerales` text,
  `fechaVencimiento` date DEFAULT NULL,
  `estado` varchar(45) DEFAULT '1',
  PRIMARY KEY (`idReceta`),
  KEY `fk_receta_atencion_idx` (`idAtencion`),
  CONSTRAINT `fk_receta_atencion` FOREIGN KEY (`idAtencion`) REFERENCES `atencion_medica` (`idAtencion`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `receta_medica`
--

LOCK TABLES `receta_medica` WRITE;
/*!40000 ALTER TABLE `receta_medica` DISABLE KEYS */;
INSERT INTO `receta_medica` VALUES (1,1,'REC-2026-0089','Tomar los medicamentos con abundante agua. Evitar la ingesta de sal.','2026-10-15','1');
/*!40000 ALTER TABLE `receta_medica` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rol`
--

DROP TABLE IF EXISTS `rol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol` (
  `idRol` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) DEFAULT NULL,
  `estado` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`idRol`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol`
--

LOCK TABLES `rol` WRITE;
/*!40000 ALTER TABLE `rol` DISABLE KEYS */;
INSERT INTO `rol` VALUES (1,'Administrador','1'),(2,'Doctor','1'),(3,'Paciente','1'),(4,'Recepcionista','1'),(5,'Farmacéutico','1');
/*!40000 ALTER TABLE `rol` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rol_has_opcion`
--

DROP TABLE IF EXISTS `rol_has_opcion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol_has_opcion` (
  `idrol` int NOT NULL,
  `idopcion` int NOT NULL,
  PRIMARY KEY (`idrol`,`idopcion`),
  KEY `fk_rol_has_opcion_opcion1_idx` (`idopcion`),
  KEY `fk_rol_has_opcion_rol1_idx` (`idrol`),
  CONSTRAINT `fk_rol_has_opcion_opcion1` FOREIGN KEY (`idopcion`) REFERENCES `opcion` (`idOpcion`),
  CONSTRAINT `fk_rol_has_opcion_rol1` FOREIGN KEY (`idrol`) REFERENCES `rol` (`idRol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol_has_opcion`
--

LOCK TABLES `rol_has_opcion` WRITE;
/*!40000 ALTER TABLE `rol_has_opcion` DISABLE KEYS */;
INSERT INTO `rol_has_opcion` VALUES (1,22),(1,23),(2,23),(1,24),(1,25),(3,25),(4,25),(1,26),(2,26),(4,26),(1,27),(2,27),(1,28),(2,28),(3,28),(1,29),(2,29),(1,30),(5,30);
/*!40000 ALTER TABLE `rol_has_opcion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `idUsuario` int NOT NULL AUTO_INCREMENT,
  `nombres` varchar(100) DEFAULT NULL,
  `apellidos` varchar(100) DEFAULT NULL,
  `dni` varchar(8) DEFAULT NULL,
  `login` varchar(15) DEFAULT NULL,
  `password` varchar(200) DEFAULT NULL,
  `correo` varchar(45) DEFAULT NULL,
  `fechaRegistro` datetime DEFAULT NULL,
  PRIMARY KEY (`idUsuario`),
  UNIQUE KEY `idUsuario_UNIQUE` (`idUsuario`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,'Luis Alberto','Sanchez Quispe ','74747474','admin','$2a$10$AEHJ2pMn4iZc7J3gxDAV4e6NeVIHZ/OV06Mu4WymMEez385y2OVIW','luis@gmail.com','2022-04-04 10:59:07'),(2,'Carlos Eduardo','Mendoza Paredes','45896321','cmendoza','$2a$10$AEHJ2pMn4iZc7J3gxDAV4e6NeVIHZ/OV06Mu4WymMEez385y2OVIW','cmendoza@clinica.com','2026-09-16 12:34:01'),(3,'Maria Fernanda','Torres Vega','71234567','mtorres','$2a$10$AEHJ2pMn4iZc7J3gxDAV4e6NeVIHZ/OV06Mu4WymMEez385y2OVIW','mtorres@gmail.com','2026-09-16 12:34:01');
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario_has_rol`
--

DROP TABLE IF EXISTS `usuario_has_rol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario_has_rol` (
  `idUsuario` int NOT NULL,
  `idRol` int NOT NULL,
  PRIMARY KEY (`idUsuario`,`idRol`),
  KEY `fk_usuario_has_rol_rol1_idx` (`idRol`),
  KEY `fk_usuario_has_rol_usuario1_idx` (`idUsuario`),
  CONSTRAINT `fk_usuario_has_rol_rol1` FOREIGN KEY (`idRol`) REFERENCES `rol` (`idRol`),
  CONSTRAINT `fk_usuario_has_rol_usuario1` FOREIGN KEY (`idUsuario`) REFERENCES `usuario` (`idUsuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario_has_rol`
--

LOCK TABLES `usuario_has_rol` WRITE;
/*!40000 ALTER TABLE `usuario_has_rol` DISABLE KEYS */;
INSERT INTO `usuario_has_rol` VALUES (1,1),(2,2),(3,3);
/*!40000 ALTER TABLE `usuario_has_rol` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-12 15:56:33
