-- MySQL dump 10.13  Distrib 8.0.44, for Linux (aarch64)
--
-- Host: localhost    Database: cinema
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `account`
--

DROP TABLE IF EXISTS `account`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `account` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `role` int NOT NULL,
  `created` date NOT NULL,
  `verify` int NOT NULL,
  `email` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `phone` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `gender` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `birthday` date NOT NULL,
  `securitycode` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account`
--

LOCK TABLES `account` WRITE;
/*!40000 ALTER TABLE `account` DISABLE KEYS */;
INSERT INTO `account` VALUES (2,'admin','$2b$12$I25Jqc0d1/6Qwk/cA9lmYe.T.IOfzzNx3ExTzfxz6C1m/WNSzVMVa',0,'2024-08-17',1,'admin@gmail.com','phone','Male','2024-08-17','aaaaa'),(9,'chautdat','$2b$10$hx3fj.OXr25arpbHwR6GSO02TF7BvG4Ww7GJJ8aT7JXoSfg6qswty',1,'2025-12-27',1,'chautdat2024@gmail.com','0984905718','Nam','2004-09-11','501180');
/*!40000 ALTER TABLE `account` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `booking`
--

DROP TABLE IF EXISTS `booking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking` (
  `id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `name` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `phone` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `showtimeID` int NOT NULL,
  `created` date NOT NULL,
  `status` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `showtimeID` (`showtimeID`),
  CONSTRAINT `booking_ibfk_1` FOREIGN KEY (`showtimeID`) REFERENCES `showtime` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking`
--

LOCK TABLES `booking` WRITE;
/*!40000 ALTER TABLE `booking` DISABLE KEYS */;
/*!40000 ALTER TABLE `booking` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `booking_details`
--

DROP TABLE IF EXISTS `booking_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking_details` (
  `id` int NOT NULL AUTO_INCREMENT,
  `bookingID` int NOT NULL,
  `seatID` int NOT NULL,
  `status` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `bookingID` (`bookingID`),
  KEY `seatID` (`seatID`),
  CONSTRAINT `booking_details_ibfk_2` FOREIGN KEY (`seatID`) REFERENCES `seat` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking_details`
--

LOCK TABLES `booking_details` WRITE;
/*!40000 ALTER TABLE `booking_details` DISABLE KEYS */;
/*!40000 ALTER TABLE `booking_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chat`
--

DROP TABLE IF EXISTS `chat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat` (
  `id` int NOT NULL AUTO_INCREMENT,
  `accountID` int NOT NULL,
  `message` text COLLATE utf8mb4_general_ci NOT NULL,
  `role` int NOT NULL,
  `time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `accountID` (`accountID`),
  CONSTRAINT `chat_ibfk_1` FOREIGN KEY (`accountID`) REFERENCES `account` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat`
--

LOCK TABLES `chat` WRITE;
/*!40000 ALTER TABLE `chat` DISABLE KEYS */;
/*!40000 ALTER TABLE `chat` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cinema`
--

DROP TABLE IF EXISTS `cinema`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cinema` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(500) COLLATE utf8mb4_general_ci NOT NULL,
  `district` varchar(500) COLLATE utf8mb4_general_ci NOT NULL,
  `city` varchar(500) COLLATE utf8mb4_general_ci NOT NULL,
  `status` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cinema`
--

LOCK TABLES `cinema` WRITE;
/*!40000 ALTER TABLE `cinema` DISABLE KEYS */;
INSERT INTO `cinema` VALUES (1,'CGV Gò vấp','Gò Vấp','Thành phố Hồ Chí Minh',1),(2,'CGV Quận 1','Quận 1','Thành phố Hồ Chí Minh',1);
/*!40000 ALTER TABLE `cinema` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `combo`
--

DROP TABLE IF EXISTS `combo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `combo` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(500) COLLATE utf8mb4_general_ci NOT NULL,
  `price` double NOT NULL,
  `status` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `combo`
--

LOCK TABLES `combo` WRITE;
/*!40000 ALTER TABLE `combo` DISABLE KEYS */;
INSERT INTO `combo` VALUES (1,'Combo Solo (1 nước và 1 bắp)',55000,1),(2,'Combo Couple (2 nước và 2 bắp)',110000,1),(3,'Combo Party (3 nước và 3 bắp)',150000,1),(4,'Combo Nhà Gà (2 Nước + 1 Bắp + 1 Gà)',150000,1),(5,'Combo Gà Vui (2 Nước + 2 Bắp + 2 Gà)',200000,1),(6,'Combo Sum Vầy (4 Nước + 2 Bắp)',250000,1);
/*!40000 ALTER TABLE `combo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `combo_details`
--

DROP TABLE IF EXISTS `combo_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `combo_details` (
  `id` int NOT NULL AUTO_INCREMENT,
  `comboID` int NOT NULL,
  `bookingID` int NOT NULL,
  `quantity` int NOT NULL,
  `status` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `bookingID` (`bookingID`),
  KEY `comboID` (`comboID`),
  CONSTRAINT `combo_details_ibfk_1` FOREIGN KEY (`bookingID`) REFERENCES `booking` (`id`),
  CONSTRAINT `combo_details_ibfk_2` FOREIGN KEY (`comboID`) REFERENCES `combo` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `combo_details`
--

LOCK TABLES `combo_details` WRITE;
/*!40000 ALTER TABLE `combo_details` DISABLE KEYS */;
/*!40000 ALTER TABLE `combo_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `follow`
--

DROP TABLE IF EXISTS `follow`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `follow` (
  `id` int NOT NULL AUTO_INCREMENT,
  `accountId` int NOT NULL,
  `status` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `accountId` (`accountId`),
  CONSTRAINT `follow_ibfk_1` FOREIGN KEY (`accountId`) REFERENCES `account` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `follow`
--

LOCK TABLES `follow` WRITE;
/*!40000 ALTER TABLE `follow` DISABLE KEYS */;
/*!40000 ALTER TABLE `follow` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `language`
--

DROP TABLE IF EXISTS `language`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `language` (
  `id` int NOT NULL AUTO_INCREMENT,
  `countryID` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `countryName` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `status` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `language`
--

LOCK TABLES `language` WRITE;
/*!40000 ALTER TABLE `language` DISABLE KEYS */;
/*!40000 ALTER TABLE `language` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movie`
--

DROP TABLE IF EXISTS `movie`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movie` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` text COLLATE utf8mb4_general_ci NOT NULL,
  `photo` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `description` text COLLATE utf8mb4_general_ci NOT NULL,
  `duration` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `genre` text COLLATE utf8mb4_general_ci NOT NULL,
  `releaseDate` date NOT NULL,
  `age` int NOT NULL,
  `trailer` text COLLATE utf8mb4_general_ci NOT NULL,
  `director` text COLLATE utf8mb4_general_ci NOT NULL,
  `actor` text COLLATE utf8mb4_general_ci NOT NULL,
  `publisher` text COLLATE utf8mb4_general_ci NOT NULL,
  `status` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movie`
--

LOCK TABLES `movie` WRITE;
/*!40000 ALTER TABLE `movie` DISABLE KEYS */;
INSERT INTO `movie` VALUES (1,'Avatar: Lửa và Tro Tàn','https://image.tmdb.org/t/p/w500/w6DBmG260sCHBQdGzkBIVn9gAQZ.jpg','Sau cuộc chiến tàn khốc với RDA và nỗi mất mát to lớn khi đứa con trai cả hy sinh, Jake Sully và Neytiri phải đối mặt với một mối đe dọa mới trên Pandora: tộc Tro Tàn — một nhóm Na\'vi hung bạo và khát khao quyền lực, do thủ lĩnh tàn nhẫn Varang dẫn dắt. Gia đình Jake buộc phải chiến đấu để sinh tồn và bảo vệ tương lai của Pandora, trong một cuộc xung đột đẩy họ đến giới hạn cuối cùng cả về thể xác lẫn tinh thần.','198','Phim Khoa Học Viễn Tưởng, Phim Phiêu Lưu, Phim Giả Tượng','2025-12-19',13,'https://www.youtube.com/watch?v=wIiASgAkk7g','James Cameron','Sam Worthington, Zoe Saldaña, Sigourney Weaver, Stephen Lang, Oona Chaplin','Đang cập nhật',1),(2,'Năm Đêm Kinh Hoàng 2','https://image.tmdb.org/t/p/w500/512e7sOroI5InisAXpPI1pqvcHG.jpg','Một năm sau cơn ác mộng siêu nhiên tại tiệm Pizza Freddy Fazbear, những câu chuyện xoay quanh sự kiện ấy đã bị bóp méo thành một huyền thoại kỳ quặc tại địa phương, truyền cảm hứng cho lễ hội Fazfest đầu tiên của thị trấn. Không hề biết sự thật bị che giấu, Abby lén trốn ra ngoài để gặp lại Freddy, Bonnie, Chica và Foxy — khởi đầu cho chuỗi sự kiện kinh hoàng, hé lộ bí mật đen tối về nguồn gốc thật sự của Freddy’s, và đánh thức một nỗi kinh hoàng bị chôn vùi suốt hàng thập kỷ.','104','Phim Kinh Dị, Phim Gây Cấn','2025-12-05',13,'https://www.youtube.com/watch?v=r_0jXxWp6d4','Emma Tammi','Josh Hutcherson, Piper Rubio, Elizabeth Lail, Matthew Lillard, Freddy Carter','Đang cập nhật',1),(3,'Phi Vụ Động Trời 2','https://image.tmdb.org/t/p/w500/5wXpOF9WPUKliIzNBdAqwAStLHU.jpg','Trong bộ phim \"Zootopia 2 - Phi Vụ Động Trời 2\" từ Walt Disney Animation Studios, hai thám tử Judy Hopps (lồng tiếng bởi Ginnifer Goodwin) và Nick Wilde (lồng tiếng bởi Jason Bateman) bước vào hành trình truy tìm một sinh vật bò sát bí ẩn vừa xuất hiện tại Zootopia và khiến cả vương quốc động vật bị đảo lộn. Để phá được vụ án, Judy và Nick buộc phải hoạt động bí mật tại những khu vực mới lạ của thành phố – nơi mối quan hệ đồng nghiệp của họ bị thử thách hơn bao giờ hết.','107','Phim Hoạt Hình, Phim Hài, Phim Phiêu Lưu','2025-11-28',13,'https://www.youtube.com/watch?v=4iWVnVg33Pc','Jared Bush','Ginnifer Goodwin, Jason Bateman, Quan Kế Huy, Fortune Feimster, Andy Samberg','Đang cập nhật',1),(4,'Phi Vụ Thế Kỷ 3: Thoắt Ẩn Thoắt Hiện','https://image.tmdb.org/t/p/w500/usoYdcapXSsqAM1bDOtD7H42Wxe.jpg','Tứ Kỵ Sĩ chính thức tái xuất, bắt tay cùng các tân binh ảo thuật gia Gen Z trong một phi vụ đánh cắp kim cương liều lĩnh nhất trong sự nghiệp. Họ phải đối đầu với bà trùm Veronika của đế chế rửa tiền nhà Vandenberg (do Rosamund Pike thủ vai) - một người phụ nữ quyền lực và đầy thủ đoạn. Khi kinh nghiệm lão làng của bộ tứ ảo thuật va chạm với công nghệ 4.0 của một mạng lưới tội phạm xuyên lục địa, liệu ai sẽ làm chủ cuộc chơi? Hãy chuẩn bị tinh thần cho những cú xoắn não mà bạn không thể đoán trước!','112','Phim Gây Cấn, Phim Hình Sự, Phim Bí Ẩn','2025-11-28',13,'','Ruben Fleischer','Jesse Eisenberg, Dominic Sessa, Ariana Greenblatt, Justice Smith, Rosamund Pike','Đang cập nhật',1),(5,'Già Gân Báo Thù 2','https://image.tmdb.org/t/p/w500/itWues3GbmReREgtuPNEACvL628.jpg','Trở về ngôi nhà nơi gia đình anh bị sát hại dã man trong chiến tranh, \"người đàn ông không chịu chết\" đã tháo dỡ nó, chất lên xe tải và quyết tâm xây dựng lại ở một nơi an toàn để tưởng nhớ gia đình. Khi tên chỉ huy đã giết hại gia đình anh quay lại với ý định hoàn thành công việc, một cuộc rượt đuổi xuyên quốc gia nghẹt thở và không ngừng nghỉ bắt đầu.','89','Phim Hành Động, Phim Chiến Tranh','2025-11-28',13,'','Jalmari Helander','Jorma Tommila, Stephen Lang, Richard Brake, Tommi Korpela, Kaspar Velberg','Đang cập nhật',1),(6,'Chọn Chồng Nơi Chín Suối','https://image.tmdb.org/t/p/w500/oqJSrNMuxstttQgfcHrg3AfNQjV.jpg','Trong thế giới bên kia, nơi các linh hồn chỉ có một tuần để quyết định nơi họ sẽ sống đời đời, Joan phải đối mặt với lựa chọn không thể: người đàn ông đã cùng cô đi hết cuộc đời, hay mối tình đầu chết trẻ — người đã chờ đợi cô suốt hàng thập kỷ.','114','Phim Lãng Mạn, Phim Hài, Phim Chính Kịch','2025-12-26',13,'','David Freyne','Elizabeth Olsen, Miles Teller, Callum Turner, Da\'Vine Joy Randolph, John Early','Đang cập nhật',1),(7,'Cô Hầu Gái','https://image.tmdb.org/t/p/w500/vpHLCt2bwYmmkGH4soqJNIFLOUQ.jpg','Từ đạo diễn Paul Feig, một thế giới hỗn loạn sẽ mở ra, nơi sự hoàn hảo chỉ là ảo giác và mọi thứ dường như đều đang che đậy một bí mật đằng sau. Để chạy trốn khỏi quá khứ, Millie (Sydney Sweeney) trở thành bảo mẫu cho gia đình Nina (Amanda Seyfried) và Andrew (Brandon Sklener), một cặp đôi giàu có. Nhưng ngay khi cô chuyển vào sống chung và bắt đầu công việc \"trong mơ\", sự thật dần được hé lộ - đằng sau vẻ ngoài xa hoa lộng lẫy là mối nguy lớn hơn bất cứ thứ gì Millie có thể tưởng tượng. Một trò chơi đầy cám dỗ của bí mật và quyền lực sắp bắt đầu.','131','Phim Bí Ẩn, Phim Gây Cấn','2025-12-26',13,'','Paul Feig','Sydney Sweeney, Amanda Seyfried, Brandon Sklenar, Elizabeth Perkins, Michele Morrone','Đang cập nhật',1),(8,'Chú Thuật Hồi Chiến: -BIến Cố Shibuya x Tử Diệt Hồi Du-','https://image.tmdb.org/t/p/w500/sBffPvE9Kau726nnU14cTOEj3Pq.jpg','Đang cập nhật','88','Phim Hoạt Hình, Phim Hành Động','2025-12-05',13,'','御所園翔太','榎木淳弥, 緒方恵美, 遊佐浩二, 浪川大輔, 内田雄馬','Đang cập nhật',1),(9,'Đụng Độ Siêu Trăn','https://image.tmdb.org/t/p/w500/4N2cVrDQ0T8LIvA5rjPefBTxqcL.jpg','Một nhóm bạn thân đang khủng hoảng tuổi trung niên quyết định lên đường vào rừng rậm để làm lại bộ phim yêu thích thời trẻ. Nhưng hành trình hoài niệm nhanh chóng biến thành cuộc chiến sinh tồn dữ dội, khi họ phải đối mặt với thiên tai, rắn khổng lồ, và cả những tên tội phạm nguy hiểm.','100','Phim Phiêu Lưu, Phim Hài, Phim Kinh Dị','2025-12-25',13,'','Tom Gormican','Paul Rudd, Jack Black, Daniela Melchior, Thandiwe Newton, Steve Zahn','Đang cập nhật',1),(10,'Wicked: Phần 2','https://image.tmdb.org/t/p/w500/oQSPp51Uv74civ9gv3wqJmqlJVX.jpg','Đang cập nhật','137','Phim Giả Tượng, Phim Phiêu Lưu, Phim Lãng Mạn','2025-11-21',13,'','Jon M. Chu','Cynthia Erivo, Ariana Grande, Jonathan Bailey, Ethan Slater, Dương Tử Quỳnh','Đang cập nhật',1),(11,'Em Sẽ Khử Anh','https://image.tmdb.org/t/p/w500/xN3DjoPt0DJ29IRaWRHpRvqWqeL.jpg','Jennifer Lawrence vào vai Grace, một người mẹ trẻ rơi vào trầm cảm sau sinh và rối loạn lưỡng cực, khi hôn nhân cùng Robert Pattinson dần biến thành địa ngục.','119','Phim Chính Kịch','2025-12-12',13,'','Lynne Ramsay','Jennifer Lawrence, Robert Pattinson, Sissy Spacek, LaKeith Stanfield, Nick Nolte','Đang cập nhật',1),(12,'SpongeBob: Lời Nguyền Hải Tặc','https://image.tmdb.org/t/p/w500/e500bc4RlVRHCGnFq6B66hvt0kP.jpg','Đang cập nhật','96','Phim Hoạt Hình, Phim Gia Đình, Phim Hài','2025-12-26',13,'','Derek Drymon','Tom Kenny, Clancy Brown, Rodger Bumpass, Bill Fagerbakke, Mark Hamill','Đang cập nhật',1),(13,'Phiên Chợ Của Quỷ','https://image.tmdb.org/t/p/w500/uR9NT04RGlLvRchNXBLDf874CMJ.jpg','Phiên chợ của quỷ - Nơi linh hồn trở thành những món hàng để thỏa mãn tham vọng của con người. Mỗi đêm, cổng chợ âm sẽ mở, quỷ sẽ bắt hồn. Một khi đã dám bán rẻ linh hồn, cái giá phải trả có thể là máu, là thịt, hoặc chính sự tồn tại của những kẻ dám liều mạng. Nỗi ám ảnh không lối thoát với phim tâm linh - kinh hợp tác Việt - Hàn quỷ dị nhất dịp cuối năm!','97','Phim Kinh Dị, Phim Gây Cấn','2025-11-28',13,'','홍원기','문채원, 원현준, 유재명, 차선우, 서영희','Đang cập nhật',1),(14,'Kỳ An Nghỉ','https://image.tmdb.org/t/p/w500/iEh1YfTa2CvoJJ33AWydAc4OYXg.jpg','Liz và Malcolm trốn khỏi thành phố để tận hưởng kỳ nghỉ kỷ niệm tại một căn cabin hẻo lánh. Nhưng khi Malcolm đột ngột quay về, Liz bị bỏ lại một mình — và dần nhận ra mình đang đối mặt với một thế lực tà ác khó gọi tên, kẻ đang canh giữ những bí mật kinh hoàng của nơi này.','99','Phim Kinh Dị, Phim Bí Ẩn','2025-11-21',13,'','Osgood Perkins','Tatiana Maslany, Rossif Sutherland, Birkett Turton, Eden Weiss, Cassandra Ebner','Đang cập nhật',1),(15,'Hàng Xóm Của Tôi Là Totoro','https://image.tmdb.org/t/p/w500/cogogd1s0xSafd9PE6dtwEry4Oz.jpg','Những ngày cùng cha nghỉ hè tại miền quê thuộc đất nước Nhật Bản, hai chị em bé nhỏ đã kết bạn với những sinh vật huyền bí sống trong khu rừng gần đó.','86','Phim Giả Tượng, Phim Hoạt Hình, Phim Gia Đình','2025-12-19',13,'','宮崎駿','日髙のり子, 坂本千夏, 高木均, 糸井重里, 島本須美','Đang cập nhật',1);
/*!40000 ALTER TABLE `movie` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movie_language`
--

DROP TABLE IF EXISTS `movie_language`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movie_language` (
  `id` int NOT NULL AUTO_INCREMENT,
  `movieID` int NOT NULL,
  `languageID` int NOT NULL,
  `title` text COLLATE utf8mb4_general_ci NOT NULL,
  `description` text COLLATE utf8mb4_general_ci NOT NULL,
  `duration` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `genre` text COLLATE utf8mb4_general_ci NOT NULL,
  `releaseDate` date NOT NULL,
  `status` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `languageID` (`languageID`),
  KEY `movieID` (`movieID`),
  CONSTRAINT `movie_language_ibfk_1` FOREIGN KEY (`languageID`) REFERENCES `language` (`id`),
  CONSTRAINT `movie_language_ibfk_2` FOREIGN KEY (`movieID`) REFERENCES `movie` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movie_language`
--

LOCK TABLES `movie_language` WRITE;
/*!40000 ALTER TABLE `movie_language` DISABLE KEYS */;
/*!40000 ALTER TABLE `movie_language` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment`
--

DROP TABLE IF EXISTS `payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment` (
  `id` int NOT NULL AUTO_INCREMENT,
  `bookingID` int NOT NULL,
  `paymentType` int NOT NULL,
  `transactionNo` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `ticketNumber` int NOT NULL,
  `QR` text COLLATE utf8mb4_general_ci NOT NULL,
  `created` datetime NOT NULL,
  `description` text COLLATE utf8mb4_general_ci NOT NULL,
  `price` double NOT NULL,
  `status` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `bookingID` (`bookingID`),
  CONSTRAINT `payment_ibfk_1` FOREIGN KEY (`bookingID`) REFERENCES `booking` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment`
--

LOCK TABLES `payment` WRITE;
/*!40000 ALTER TABLE `payment` DISABLE KEYS */;
/*!40000 ALTER TABLE `payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rating`
--

DROP TABLE IF EXISTS `rating`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rating` (
  `id` int NOT NULL AUTO_INCREMENT,
  `comment` text COLLATE utf8mb4_general_ci NOT NULL,
  `rate` int NOT NULL,
  `accountID` int NOT NULL,
  `movieID` int NOT NULL,
  `created` date NOT NULL,
  `status` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `accountID` (`accountID`),
  KEY `movieID` (`movieID`),
  CONSTRAINT `rating_ibfk_1` FOREIGN KEY (`accountID`) REFERENCES `account` (`id`),
  CONSTRAINT `rating_ibfk_2` FOREIGN KEY (`movieID`) REFERENCES `movie` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rating`
--

LOCK TABLES `rating` WRITE;
/*!40000 ALTER TABLE `rating` DISABLE KEYS */;
/*!40000 ALTER TABLE `rating` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `room`
--

DROP TABLE IF EXISTS `room`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `room` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(500) COLLATE utf8mb4_general_ci NOT NULL,
  `cinemaID` int NOT NULL,
  `quantity` int NOT NULL,
  `status` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `cinemaID` (`cinemaID`),
  CONSTRAINT `room_ibfk_1` FOREIGN KEY (`cinemaID`) REFERENCES `cinema` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `room`
--

LOCK TABLES `room` WRITE;
/*!40000 ALTER TABLE `room` DISABLE KEYS */;
INSERT INTO `room` VALUES (1,'P1',1,112,1),(2,'P2',1,112,1),(3,'P3',1,112,1),(4,'P1',2,112,1),(5,'P2',2,112,1),(6,'P3',2,112,1);
/*!40000 ALTER TABLE `room` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `seat`
--

DROP TABLE IF EXISTS `seat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `seat` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `roomID` int NOT NULL,
  `seatType` int NOT NULL,
  `price` double NOT NULL,
  `status` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `roomID` (`roomID`),
  CONSTRAINT `seat_ibfk_1` FOREIGN KEY (`roomID`) REFERENCES `room` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=673 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seat`
--

LOCK TABLES `seat` WRITE;
/*!40000 ALTER TABLE `seat` DISABLE KEYS */;
INSERT INTO `seat` VALUES (1,'A1',1,1,45000,1),(2,'A2',1,1,45000,1),(3,'A3',1,1,45000,1),(4,'A4',1,1,45000,1),(5,'A5',1,1,45000,1),(6,'A6',1,1,45000,1),(7,'A7',1,1,45000,1),(8,'A8',1,1,45000,1),(9,'A9',1,1,45000,1),(10,'A10',1,1,45000,1),(11,'A11',1,1,45000,1),(12,'A12',1,1,45000,1),(13,'A13',1,1,45000,1),(14,'A14',1,1,45000,1),(15,'A15',1,1,45000,1),(16,'B1',1,1,45000,1),(17,'B2',1,1,45000,1),(18,'B3',1,1,45000,1),(19,'B4',1,1,45000,1),(20,'B5',1,1,45000,1),(21,'B6',1,1,45000,1),(22,'B7',1,1,45000,1),(23,'B8',1,1,45000,1),(24,'B9',1,1,45000,1),(25,'B10',1,1,45000,1),(26,'B11',1,1,45000,1),(27,'B12',1,1,45000,1),(28,'B13',1,1,45000,1),(29,'B14',1,1,45000,1),(30,'B15',1,1,45000,1),(31,'C1',1,1,45000,1),(32,'C2',1,1,45000,1),(33,'C3',1,1,45000,1),(34,'C4',1,1,45000,1),(35,'C5',1,1,45000,1),(36,'C6',1,1,45000,1),(37,'C7',1,1,45000,1),(38,'C8',1,1,45000,1),(39,'C9',1,1,45000,1),(40,'C10',1,1,45000,1),(41,'C11',1,1,45000,1),(42,'C12',1,1,45000,1),(43,'C13',1,1,45000,1),(44,'C14',1,1,45000,1),(45,'C15',1,1,45000,1),(46,'D1',1,1,45000,1),(47,'D2',1,1,45000,1),(48,'D3',1,1,45000,1),(49,'D4',1,1,45000,1),(50,'D5',1,1,45000,1),(51,'D6',1,1,45000,1),(52,'D7',1,1,45000,1),(53,'D8',1,1,45000,1),(54,'D9',1,1,45000,1),(55,'D10',1,1,45000,1),(56,'D11',1,1,45000,1),(57,'D12',1,1,45000,1),(58,'D13',1,1,45000,1),(59,'D14',1,1,45000,1),(60,'D15',1,1,45000,1),(61,'E1',1,1,45000,1),(62,'E2',1,1,45000,1),(63,'E3',1,1,45000,1),(64,'E4',1,1,45000,1),(65,'E5',1,1,45000,1),(66,'E6',1,1,45000,1),(67,'E7',1,1,45000,1),(68,'E8',1,1,45000,1),(69,'E9',1,1,45000,1),(70,'E10',1,1,45000,1),(71,'E11',1,1,45000,1),(72,'E12',1,1,45000,1),(73,'E13',1,1,45000,1),(74,'E14',1,1,45000,1),(75,'E15',1,1,45000,1),(76,'F1',1,1,45000,1),(77,'F2',1,1,45000,1),(78,'F3',1,1,45000,1),(79,'F4',1,1,45000,1),(80,'F5',1,1,45000,1),(81,'F6',1,1,45000,1),(82,'F7',1,1,45000,1),(83,'F8',1,1,45000,1),(84,'F9',1,1,45000,1),(85,'F10',1,1,45000,1),(86,'F11',1,1,45000,1),(87,'F12',1,1,45000,1),(88,'F13',1,1,45000,1),(89,'F14',1,1,45000,1),(90,'F15',1,1,45000,1),(91,'G1',1,1,45000,1),(92,'G2',1,1,45000,1),(93,'G3',1,1,45000,1),(94,'G4',1,1,45000,1),(95,'G5',1,1,45000,1),(96,'G6',1,1,45000,1),(97,'G7',1,1,45000,1),(98,'G8',1,1,45000,1),(99,'G9',1,1,45000,1),(100,'G10',1,1,45000,1),(101,'G11',1,1,45000,1),(102,'G12',1,1,45000,1),(103,'G13',1,1,45000,1),(104,'G14',1,1,45000,1),(105,'G15',1,1,45000,1),(106,'H1-H2',1,2,90000,1),(107,'H3-H4',1,2,90000,1),(108,'H5-H6',1,2,90000,1),(109,'H7-H8',1,2,90000,1),(110,'H9-H10',1,2,90000,1),(111,'H11-H12',1,2,90000,1),(112,'H13-H14',1,1,90000,1),(113,'A1',2,1,45000,1),(114,'A2',2,1,45000,1),(115,'A3',2,1,45000,1),(116,'A4',2,1,45000,1),(117,'A5',2,1,45000,1),(118,'A6',2,1,45000,1),(119,'A7',2,1,45000,1),(120,'A8',2,1,45000,1),(121,'A9',2,1,45000,1),(122,'A10',2,1,45000,1),(123,'A11',2,1,45000,1),(124,'A12',2,1,45000,1),(125,'A13',2,1,45000,1),(126,'A14',2,1,45000,1),(127,'A15',2,1,45000,1),(128,'B1',2,1,45000,1),(129,'B2',2,1,45000,1),(130,'B3',2,1,45000,1),(131,'B4',2,1,45000,1),(132,'B5',2,1,45000,1),(133,'B6',2,1,45000,1),(134,'B7',2,1,45000,1),(135,'B8',2,1,45000,1),(136,'B9',2,1,45000,1),(137,'B10',2,1,45000,1),(138,'B11',2,1,45000,1),(139,'B12',2,1,45000,1),(140,'B13',2,1,45000,1),(141,'B14',2,1,45000,1),(142,'B15',2,1,45000,1),(143,'C1',2,1,45000,1),(144,'C2',2,1,45000,1),(145,'C3',2,1,45000,1),(146,'C4',2,1,45000,1),(147,'C5',2,1,45000,1),(148,'C6',2,1,45000,1),(149,'C7',2,1,45000,1),(150,'C8',2,1,45000,1),(151,'C9',2,1,45000,1),(152,'C10',2,1,45000,1),(153,'C11',2,1,45000,1),(154,'C12',2,1,45000,1),(155,'C13',2,1,45000,1),(156,'C14',2,1,45000,1),(157,'C15',2,1,45000,1),(158,'D1',2,1,45000,1),(159,'D2',2,1,45000,1),(160,'D3',2,1,45000,1),(161,'D4',2,1,45000,1),(162,'D5',2,1,45000,1),(163,'D6',2,1,45000,1),(164,'D7',2,1,45000,1),(165,'D8',2,1,45000,1),(166,'D9',2,1,45000,1),(167,'D10',2,1,45000,1),(168,'D11',2,1,45000,1),(169,'D12',2,1,45000,1),(170,'D13',2,1,45000,1),(171,'D14',2,1,45000,1),(172,'D15',2,1,45000,1),(173,'E1',2,1,45000,1),(174,'E2',2,1,45000,1),(175,'E3',2,1,45000,1),(176,'E4',2,1,45000,1),(177,'E5',2,1,45000,1),(178,'E6',2,1,45000,1),(179,'E7',2,1,45000,1),(180,'E8',2,1,45000,1),(181,'E9',2,1,45000,1),(182,'E10',2,1,45000,1),(183,'E11',2,1,45000,1),(184,'E12',2,1,45000,1),(185,'E13',2,1,45000,1),(186,'E14',2,1,45000,1),(187,'E15',2,1,45000,1),(188,'F1',2,1,45000,1),(189,'F2',2,1,45000,1),(190,'F3',2,1,45000,1),(191,'F4',2,1,45000,1),(192,'F5',2,1,45000,1),(193,'F6',2,1,45000,1),(194,'F7',2,1,45000,1),(195,'F8',2,1,45000,1),(196,'F9',2,1,45000,1),(197,'F10',2,1,45000,1),(198,'F11',2,1,45000,1),(199,'F12',2,1,45000,1),(200,'F13',2,1,45000,1),(201,'F14',2,1,45000,1),(202,'F15',2,1,45000,1),(203,'G1',2,1,45000,1),(204,'G2',2,1,45000,1),(205,'G3',2,1,45000,1),(206,'G4',2,1,45000,1),(207,'G5',2,1,45000,1),(208,'G6',2,1,45000,1),(209,'G7',2,1,45000,1),(210,'G8',2,1,45000,1),(211,'G9',2,1,45000,1),(212,'G10',2,1,45000,1),(213,'G11',2,1,45000,1),(214,'G12',2,1,45000,1),(215,'G13',2,1,45000,1),(216,'G14',2,1,45000,1),(217,'G15',2,1,45000,1),(218,'H1-H2',2,2,90000,1),(219,'H3-H4',2,2,90000,1),(220,'H5-H6',2,2,90000,1),(221,'H7-H8',2,2,90000,1),(222,'H9-H10',2,2,90000,1),(223,'H11-H12',2,2,90000,1),(224,'H13-H14',2,1,90000,1),(225,'A1',3,1,45000,1),(226,'A2',3,1,45000,1),(227,'A3',3,1,45000,1),(228,'A4',3,1,45000,1),(229,'A5',3,1,45000,1),(230,'A6',3,1,45000,1),(231,'A7',3,1,45000,1),(232,'A8',3,1,45000,1),(233,'A9',3,1,45000,1),(234,'A10',3,1,45000,1),(235,'A11',3,1,45000,1),(236,'A12',3,1,45000,1),(237,'A13',3,1,45000,1),(238,'A14',3,1,45000,1),(239,'A15',3,1,45000,1),(240,'B1',3,1,45000,1),(241,'B2',3,1,45000,1),(242,'B3',3,1,45000,1),(243,'B4',3,1,45000,1),(244,'B5',3,1,45000,1),(245,'B6',3,1,45000,1),(246,'B7',3,1,45000,1),(247,'B8',3,1,45000,1),(248,'B9',3,1,45000,1),(249,'B10',3,1,45000,1),(250,'B11',3,1,45000,1),(251,'B12',3,1,45000,1),(252,'B13',3,1,45000,1),(253,'B14',3,1,45000,1),(254,'B15',3,1,45000,1),(255,'C1',3,1,45000,1),(256,'C2',3,1,45000,1),(257,'C3',3,1,45000,1),(258,'C4',3,1,45000,1),(259,'C5',3,1,45000,1),(260,'C6',3,1,45000,1),(261,'C7',3,1,45000,1),(262,'C8',3,1,45000,1),(263,'C9',3,1,45000,1),(264,'C10',3,1,45000,1),(265,'C11',3,1,45000,1),(266,'C12',3,1,45000,1),(267,'C13',3,1,45000,1),(268,'C14',3,1,45000,1),(269,'C15',3,1,45000,1),(270,'D1',3,1,45000,1),(271,'D2',3,1,45000,1),(272,'D3',3,1,45000,1),(273,'D4',3,1,45000,1),(274,'D5',3,1,45000,1),(275,'D6',3,1,45000,1),(276,'D7',3,1,45000,1),(277,'D8',3,1,45000,1),(278,'D9',3,1,45000,1),(279,'D10',3,1,45000,1),(280,'D11',3,1,45000,1),(281,'D12',3,1,45000,1),(282,'D13',3,1,45000,1),(283,'D14',3,1,45000,1),(284,'D15',3,1,45000,1),(285,'E1',3,1,45000,1),(286,'E2',3,1,45000,1),(287,'E3',3,1,45000,1),(288,'E4',3,1,45000,1),(289,'E5',3,1,45000,1),(290,'E6',3,1,45000,1),(291,'E7',3,1,45000,1),(292,'E8',3,1,45000,1),(293,'E9',3,1,45000,1),(294,'E10',3,1,45000,1),(295,'E11',3,1,45000,1),(296,'E12',3,1,45000,1),(297,'E13',3,1,45000,1),(298,'E14',3,1,45000,1),(299,'E15',3,1,45000,1),(300,'F1',3,1,45000,1),(301,'F2',3,1,45000,1),(302,'F3',3,1,45000,1),(303,'F4',3,1,45000,1),(304,'F5',3,1,45000,1),(305,'F6',3,1,45000,1),(306,'F7',3,1,45000,1),(307,'F8',3,1,45000,1),(308,'F9',3,1,45000,1),(309,'F10',3,1,45000,1),(310,'F11',3,1,45000,1),(311,'F12',3,1,45000,1),(312,'F13',3,1,45000,1),(313,'F14',3,1,45000,1),(314,'F15',3,1,45000,1),(315,'G1',3,1,45000,1),(316,'G2',3,1,45000,1),(317,'G3',3,1,45000,1),(318,'G4',3,1,45000,1),(319,'G5',3,1,45000,1),(320,'G6',3,1,45000,1),(321,'G7',3,1,45000,1),(322,'G8',3,1,45000,1),(323,'G9',3,1,45000,1),(324,'G10',3,1,45000,1),(325,'G11',3,1,45000,1),(326,'G12',3,1,45000,1),(327,'G13',3,1,45000,1),(328,'G14',3,1,45000,1),(329,'G15',3,1,45000,1),(330,'H1-H2',3,2,90000,1),(331,'H3-H4',3,2,90000,1),(332,'H5-H6',3,2,90000,1),(333,'H7-H8',3,2,90000,1),(334,'H9-H10',3,2,90000,1),(335,'H11-H12',3,2,90000,1),(336,'H13-H14',3,1,90000,1),(337,'A1',4,1,45000,1),(338,'A2',4,1,45000,1),(339,'A3',4,1,45000,1),(340,'A4',4,1,45000,1),(341,'A5',4,1,45000,1),(342,'A6',4,1,45000,1),(343,'A7',4,1,45000,1),(344,'A8',4,1,45000,1),(345,'A9',4,1,45000,1),(346,'A10',4,1,45000,1),(347,'A11',4,1,45000,1),(348,'A12',4,1,45000,1),(349,'A13',4,1,45000,1),(350,'A14',4,1,45000,1),(351,'A15',4,1,45000,1),(352,'B1',4,1,45000,1),(353,'B2',4,1,45000,1),(354,'B3',4,1,45000,1),(355,'B4',4,1,45000,1),(356,'B5',4,1,45000,1),(357,'B6',4,1,45000,1),(358,'B7',4,1,45000,1),(359,'B8',4,1,45000,1),(360,'B9',4,1,45000,1),(361,'B10',4,1,45000,1),(362,'B11',4,1,45000,1),(363,'B12',4,1,45000,1),(364,'B13',4,1,45000,1),(365,'B14',4,1,45000,1),(366,'B15',4,1,45000,1),(367,'C1',4,1,45000,1),(368,'C2',4,1,45000,1),(369,'C3',4,1,45000,1),(370,'C4',4,1,45000,1),(371,'C5',4,1,45000,1),(372,'C6',4,1,45000,1),(373,'C7',4,1,45000,1),(374,'C8',4,1,45000,1),(375,'C9',4,1,45000,1),(376,'C10',4,1,45000,1),(377,'C11',4,1,45000,1),(378,'C12',4,1,45000,1),(379,'C13',4,1,45000,1),(380,'C14',4,1,45000,1),(381,'C15',4,1,45000,1),(382,'D1',4,1,45000,1),(383,'D2',4,1,45000,1),(384,'D3',4,1,45000,1),(385,'D4',4,1,45000,1),(386,'D5',4,1,45000,1),(387,'D6',4,1,45000,1),(388,'D7',4,1,45000,1),(389,'D8',4,1,45000,1),(390,'D9',4,1,45000,1),(391,'D10',4,1,45000,1),(392,'D11',4,1,45000,1),(393,'D12',4,1,45000,1),(394,'D13',4,1,45000,1),(395,'D14',4,1,45000,1),(396,'D15',4,1,45000,1),(397,'E1',4,1,45000,1),(398,'E2',4,1,45000,1),(399,'E3',4,1,45000,1),(400,'E4',4,1,45000,1),(401,'E5',4,1,45000,1),(402,'E6',4,1,45000,1),(403,'E7',4,1,45000,1),(404,'E8',4,1,45000,1),(405,'E9',4,1,45000,1),(406,'E10',4,1,45000,1),(407,'E11',4,1,45000,1),(408,'E12',4,1,45000,1),(409,'E13',4,1,45000,1),(410,'E14',4,1,45000,1),(411,'E15',4,1,45000,1),(412,'F1',4,1,45000,1),(413,'F2',4,1,45000,1),(414,'F3',4,1,45000,1),(415,'F4',4,1,45000,1),(416,'F5',4,1,45000,1),(417,'F6',4,1,45000,1),(418,'F7',4,1,45000,1),(419,'F8',4,1,45000,1),(420,'F9',4,1,45000,1),(421,'F10',4,1,45000,1),(422,'F11',4,1,45000,1),(423,'F12',4,1,45000,1),(424,'F13',4,1,45000,1),(425,'F14',4,1,45000,1),(426,'F15',4,1,45000,1),(427,'G1',4,1,45000,1),(428,'G2',4,1,45000,1),(429,'G3',4,1,45000,1),(430,'G4',4,1,45000,1),(431,'G5',4,1,45000,1),(432,'G6',4,1,45000,1),(433,'G7',4,1,45000,1),(434,'G8',4,1,45000,1),(435,'G9',4,1,45000,1),(436,'G10',4,1,45000,1),(437,'G11',4,1,45000,1),(438,'G12',4,1,45000,1),(439,'G13',4,1,45000,1),(440,'G14',4,1,45000,1),(441,'G15',4,1,45000,1),(442,'H1-H2',4,2,90000,1),(443,'H3-H4',4,2,90000,1),(444,'H5-H6',4,2,90000,1),(445,'H7-H8',4,2,90000,1),(446,'H9-H10',4,2,90000,1),(447,'H11-H12',4,2,90000,1),(448,'H13-H14',4,1,90000,1),(449,'A1',5,1,45000,1),(450,'A2',5,1,45000,1),(451,'A3',5,1,45000,1),(452,'A4',5,1,45000,1),(453,'A5',5,1,45000,1),(454,'A6',5,1,45000,1),(455,'A7',5,1,45000,1),(456,'A8',5,1,45000,1),(457,'A9',5,1,45000,1),(458,'A10',5,1,45000,1),(459,'A11',5,1,45000,1),(460,'A12',5,1,45000,1),(461,'A13',5,1,45000,1),(462,'A14',5,1,45000,1),(463,'A15',5,1,45000,1),(464,'B1',5,1,45000,1),(465,'B2',5,1,45000,1),(466,'B3',5,1,45000,1),(467,'B4',5,1,45000,1),(468,'B5',5,1,45000,1),(469,'B6',5,1,45000,1),(470,'B7',5,1,45000,1),(471,'B8',5,1,45000,1),(472,'B9',5,1,45000,1),(473,'B10',5,1,45000,1),(474,'B11',5,1,45000,1),(475,'B12',5,1,45000,1),(476,'B13',5,1,45000,1),(477,'B14',5,1,45000,1),(478,'B15',5,1,45000,1),(479,'C1',5,1,45000,1),(480,'C2',5,1,45000,1),(481,'C3',5,1,45000,1),(482,'C4',5,1,45000,1),(483,'C5',5,1,45000,1),(484,'C6',5,1,45000,1),(485,'C7',5,1,45000,1),(486,'C8',5,1,45000,1),(487,'C9',5,1,45000,1),(488,'C10',5,1,45000,1),(489,'C11',5,1,45000,1),(490,'C12',5,1,45000,1),(491,'C13',5,1,45000,1),(492,'C14',5,1,45000,1),(493,'C15',5,1,45000,1),(494,'D1',5,1,45000,1),(495,'D2',5,1,45000,1),(496,'D3',5,1,45000,1),(497,'D4',5,1,45000,1),(498,'D5',5,1,45000,1),(499,'D6',5,1,45000,1),(500,'D7',5,1,45000,1),(501,'D8',5,1,45000,1),(502,'D9',5,1,45000,1),(503,'D10',5,1,45000,1),(504,'D11',5,1,45000,1),(505,'D12',5,1,45000,1),(506,'D13',5,1,45000,1),(507,'D14',5,1,45000,1),(508,'D15',5,1,45000,1),(509,'E1',5,1,45000,1),(510,'E2',5,1,45000,1),(511,'E3',5,1,45000,1),(512,'E4',5,1,45000,1),(513,'E5',5,1,45000,1),(514,'E6',5,1,45000,1),(515,'E7',5,1,45000,1),(516,'E8',5,1,45000,1),(517,'E9',5,1,45000,1),(518,'E10',5,1,45000,1),(519,'E11',5,1,45000,1),(520,'E12',5,1,45000,1),(521,'E13',5,1,45000,1),(522,'E14',5,1,45000,1),(523,'E15',5,1,45000,1),(524,'F1',5,1,45000,1),(525,'F2',5,1,45000,1),(526,'F3',5,1,45000,1),(527,'F4',5,1,45000,1),(528,'F5',5,1,45000,1),(529,'F6',5,1,45000,1),(530,'F7',5,1,45000,1),(531,'F8',5,1,45000,1),(532,'F9',5,1,45000,1),(533,'F10',5,1,45000,1),(534,'F11',5,1,45000,1),(535,'F12',5,1,45000,1),(536,'F13',5,1,45000,1),(537,'F14',5,1,45000,1),(538,'F15',5,1,45000,1),(539,'G1',5,1,45000,1),(540,'G2',5,1,45000,1),(541,'G3',5,1,45000,1),(542,'G4',5,1,45000,1),(543,'G5',5,1,45000,1),(544,'G6',5,1,45000,1),(545,'G7',5,1,45000,1),(546,'G8',5,1,45000,1),(547,'G9',5,1,45000,1),(548,'G10',5,1,45000,1),(549,'G11',5,1,45000,1),(550,'G12',5,1,45000,1),(551,'G13',5,1,45000,1),(552,'G14',5,1,45000,1),(553,'G15',5,1,45000,1),(554,'H1-H2',5,2,90000,1),(555,'H3-H4',5,2,90000,1),(556,'H5-H6',5,2,90000,1),(557,'H7-H8',5,2,90000,1),(558,'H9-H10',5,2,90000,1),(559,'H11-H12',5,2,90000,1),(560,'H13-H14',5,1,90000,1),(561,'A1',6,1,45000,1),(562,'A2',6,1,45000,1),(563,'A3',6,1,45000,1),(564,'A4',6,1,45000,1),(565,'A5',6,1,45000,1),(566,'A6',6,1,45000,1),(567,'A7',6,1,45000,1),(568,'A8',6,1,45000,1),(569,'A9',6,1,45000,1),(570,'A10',6,1,45000,1),(571,'A11',6,1,45000,1),(572,'A12',6,1,45000,1),(573,'A13',6,1,45000,1),(574,'A14',6,1,45000,1),(575,'A15',6,1,45000,1),(576,'B1',6,1,45000,1),(577,'B2',6,1,45000,1),(578,'B3',6,1,45000,1),(579,'B4',6,1,45000,1),(580,'B5',6,1,45000,1),(581,'B6',6,1,45000,1),(582,'B7',6,1,45000,1),(583,'B8',6,1,45000,1),(584,'B9',6,1,45000,1),(585,'B10',6,1,45000,1),(586,'B11',6,1,45000,1),(587,'B12',6,1,45000,1),(588,'B13',6,1,45000,1),(589,'B14',6,1,45000,1),(590,'B15',6,1,45000,1),(591,'C1',6,1,45000,1),(592,'C2',6,1,45000,1),(593,'C3',6,1,45000,1),(594,'C4',6,1,45000,1),(595,'C5',6,1,45000,1),(596,'C6',6,1,45000,1),(597,'C7',6,1,45000,1),(598,'C8',6,1,45000,1),(599,'C9',6,1,45000,1),(600,'C10',6,1,45000,1),(601,'C11',6,1,45000,1),(602,'C12',6,1,45000,1),(603,'C13',6,1,45000,1),(604,'C14',6,1,45000,1),(605,'C15',6,1,45000,1),(606,'D1',6,1,45000,1),(607,'D2',6,1,45000,1),(608,'D3',6,1,45000,1),(609,'D4',6,1,45000,1),(610,'D5',6,1,45000,1),(611,'D6',6,1,45000,1),(612,'D7',6,1,45000,1),(613,'D8',6,1,45000,1),(614,'D9',6,1,45000,1),(615,'D10',6,1,45000,1),(616,'D11',6,1,45000,1),(617,'D12',6,1,45000,1),(618,'D13',6,1,45000,1),(619,'D14',6,1,45000,1),(620,'D15',6,1,45000,1),(621,'E1',6,1,45000,1),(622,'E2',6,1,45000,1),(623,'E3',6,1,45000,1),(624,'E4',6,1,45000,1),(625,'E5',6,1,45000,1),(626,'E6',6,1,45000,1),(627,'E7',6,1,45000,1),(628,'E8',6,1,45000,1),(629,'E9',6,1,45000,1),(630,'E10',6,1,45000,1),(631,'E11',6,1,45000,1),(632,'E12',6,1,45000,1),(633,'E13',6,1,45000,1),(634,'E14',6,1,45000,1),(635,'E15',6,1,45000,1),(636,'F1',6,1,45000,1),(637,'F2',6,1,45000,1),(638,'F3',6,1,45000,1),(639,'F4',6,1,45000,1),(640,'F5',6,1,45000,1),(641,'F6',6,1,45000,1),(642,'F7',6,1,45000,1),(643,'F8',6,1,45000,1),(644,'F9',6,1,45000,1),(645,'F10',6,1,45000,1),(646,'F11',6,1,45000,1),(647,'F12',6,1,45000,1),(648,'F13',6,1,45000,1),(649,'F14',6,1,45000,1),(650,'F15',6,1,45000,1),(651,'G1',6,1,45000,1),(652,'G2',6,1,45000,1),(653,'G3',6,1,45000,1),(654,'G4',6,1,45000,1),(655,'G5',6,1,45000,1),(656,'G6',6,1,45000,1),(657,'G7',6,1,45000,1),(658,'G8',6,1,45000,1),(659,'G9',6,1,45000,1),(660,'G10',6,1,45000,1),(661,'G11',6,1,45000,1),(662,'G12',6,1,45000,1),(663,'G13',6,1,45000,1),(664,'G14',6,1,45000,1),(665,'G15',6,1,45000,1),(666,'H1-H2',6,2,90000,1),(667,'H3-H4',6,2,90000,1),(668,'H5-H6',6,2,90000,1),(669,'H7-H8',6,2,90000,1),(670,'H9-H10',6,2,90000,1),(671,'H11-H12',6,2,90000,1),(672,'H13-H14',6,1,90000,1);
/*!40000 ALTER TABLE `seat` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `seat_reservation`
--

DROP TABLE IF EXISTS `seat_reservation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `seat_reservation` (
  `id` int NOT NULL AUTO_INCREMENT,
  `seat_name` varchar(20) NOT NULL,
  `showtime_id` int NOT NULL,
  `session_id` varchar(100) NOT NULL,
  `reserved_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `expires_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_seat_showtime` (`seat_name`,`showtime_id`),
  KEY `idx_showtime` (`showtime_id`),
  KEY `idx_session` (`session_id`),
  KEY `idx_expires` (`expires_at`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seat_reservation`
--

LOCK TABLES `seat_reservation` WRITE;
/*!40000 ALTER TABLE `seat_reservation` DISABLE KEYS */;
/*!40000 ALTER TABLE `seat_reservation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `showtime`
--

DROP TABLE IF EXISTS `showtime`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `showtime` (
  `id` int NOT NULL AUTO_INCREMENT,
  `movieID` int NOT NULL,
  `cinemaID` int NOT NULL,
  `showDate` datetime NOT NULL,
  `subID` int NOT NULL,
  `roomID` int NOT NULL,
  `status` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `cinemaID` (`cinemaID`),
  KEY `movieID` (`movieID`),
  KEY `subID` (`subID`),
  KEY `roomID` (`roomID`),
  CONSTRAINT `showtime_ibfk_1` FOREIGN KEY (`cinemaID`) REFERENCES `cinema` (`id`),
  CONSTRAINT `showtime_ibfk_2` FOREIGN KEY (`movieID`) REFERENCES `movie` (`id`),
  CONSTRAINT `showtime_ibfk_3` FOREIGN KEY (`subID`) REFERENCES `sub` (`id`),
  CONSTRAINT `showtime_ibfk_4` FOREIGN KEY (`roomID`) REFERENCES `room` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1471 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `showtime`
--

LOCK TABLES `showtime` WRITE;
/*!40000 ALTER TABLE `showtime` DISABLE KEYS */;
INSERT INTO `showtime` VALUES (1,1,1,'2025-12-28 08:30:00',1,2,1),(2,1,1,'2025-12-28 10:30:00',1,3,1),(3,1,2,'2025-12-28 12:30:00',1,4,1),(4,1,2,'2025-12-28 14:30:00',1,5,1),(5,1,2,'2025-12-28 16:30:00',1,6,1),(6,1,1,'2025-12-28 18:30:00',1,1,1),(7,1,1,'2025-12-28 20:30:00',1,2,1),(8,2,1,'2025-12-28 08:30:00',1,3,1),(9,2,2,'2025-12-28 10:30:00',1,4,1),(10,2,2,'2025-12-28 12:30:00',1,5,1),(11,2,2,'2025-12-28 14:30:00',1,6,1),(12,2,1,'2025-12-28 16:30:00',1,1,1),(13,2,1,'2025-12-28 18:30:00',1,2,1),(14,2,1,'2025-12-28 20:30:00',1,3,1),(15,3,2,'2025-12-28 08:30:00',1,4,1),(16,3,2,'2025-12-28 10:30:00',1,5,1),(17,3,2,'2025-12-28 12:30:00',1,6,1),(18,3,1,'2025-12-28 14:30:00',1,1,1),(19,3,1,'2025-12-28 16:30:00',1,2,1),(20,3,1,'2025-12-28 18:30:00',1,3,1),(21,3,2,'2025-12-28 20:30:00',1,4,1),(22,4,2,'2025-12-28 08:30:00',1,5,1),(23,4,2,'2025-12-28 10:30:00',1,6,1),(24,4,1,'2025-12-28 12:30:00',1,1,1),(25,4,1,'2025-12-28 14:30:00',1,2,1),(26,4,1,'2025-12-28 16:30:00',1,3,1),(27,4,2,'2025-12-28 18:30:00',1,4,1),(28,4,2,'2025-12-28 20:30:00',1,5,1),(29,5,2,'2025-12-28 08:30:00',1,6,1),(30,5,1,'2025-12-28 10:30:00',1,1,1),(31,5,1,'2025-12-28 12:30:00',1,2,1),(32,5,1,'2025-12-28 14:30:00',1,3,1),(33,5,2,'2025-12-28 16:30:00',1,4,1),(34,5,2,'2025-12-28 18:30:00',1,5,1),(35,5,2,'2025-12-28 20:30:00',1,6,1),(36,6,1,'2025-12-28 08:30:00',1,1,1),(37,6,1,'2025-12-28 10:30:00',1,2,1),(38,6,1,'2025-12-28 12:30:00',1,3,1),(39,6,2,'2025-12-28 14:30:00',1,4,1),(40,6,2,'2025-12-28 16:30:00',1,5,1),(41,6,2,'2025-12-28 18:30:00',1,6,1),(42,6,1,'2025-12-28 20:30:00',1,1,1),(43,7,1,'2025-12-28 08:30:00',1,2,1),(44,7,1,'2025-12-28 10:30:00',1,3,1),(45,7,2,'2025-12-28 12:30:00',1,4,1),(46,7,2,'2025-12-28 14:30:00',1,5,1),(47,7,2,'2025-12-28 16:30:00',1,6,1),(48,7,1,'2025-12-28 18:30:00',1,1,1),(49,7,1,'2025-12-28 20:30:00',1,2,1),(50,8,1,'2025-12-28 08:30:00',1,3,1),(51,8,2,'2025-12-28 10:30:00',1,4,1),(52,8,2,'2025-12-28 12:30:00',1,5,1),(53,8,2,'2025-12-28 14:30:00',1,6,1),(54,8,1,'2025-12-28 16:30:00',1,1,1),(55,8,1,'2025-12-28 18:30:00',1,2,1),(56,8,1,'2025-12-28 20:30:00',1,3,1),(57,9,2,'2025-12-28 08:30:00',1,4,1),(58,9,2,'2025-12-28 10:30:00',1,5,1),(59,9,2,'2025-12-28 12:30:00',1,6,1),(60,9,1,'2025-12-28 14:30:00',1,1,1),(61,9,1,'2025-12-28 16:30:00',1,2,1),(62,9,1,'2025-12-28 18:30:00',1,3,1),(63,9,2,'2025-12-28 20:30:00',1,4,1),(64,10,2,'2025-12-28 08:30:00',1,5,1),(65,10,2,'2025-12-28 10:30:00',1,6,1),(66,10,1,'2025-12-28 12:30:00',1,1,1),(67,10,1,'2025-12-28 14:30:00',1,2,1),(68,10,1,'2025-12-28 16:30:00',1,3,1),(69,10,2,'2025-12-28 18:30:00',1,4,1),(70,10,2,'2025-12-28 20:30:00',1,5,1),(71,11,2,'2025-12-28 08:30:00',1,6,1),(72,11,1,'2025-12-28 10:30:00',1,1,1),(73,11,1,'2025-12-28 12:30:00',1,2,1),(74,11,1,'2025-12-28 14:30:00',1,3,1),(75,11,2,'2025-12-28 16:30:00',1,4,1),(76,11,2,'2025-12-28 18:30:00',1,5,1),(77,11,2,'2025-12-28 20:30:00',1,6,1),(78,12,1,'2025-12-28 08:30:00',1,1,1),(79,12,1,'2025-12-28 10:30:00',1,2,1),(80,12,1,'2025-12-28 12:30:00',1,3,1),(81,12,2,'2025-12-28 14:30:00',1,4,1),(82,12,2,'2025-12-28 16:30:00',1,5,1),(83,12,2,'2025-12-28 18:30:00',1,6,1),(84,12,1,'2025-12-28 20:30:00',1,1,1),(85,13,1,'2025-12-28 08:30:00',1,2,1),(86,13,1,'2025-12-28 10:30:00',1,3,1),(87,13,2,'2025-12-28 12:30:00',1,4,1),(88,13,2,'2025-12-28 14:30:00',1,5,1),(89,13,2,'2025-12-28 16:30:00',1,6,1),(90,13,1,'2025-12-28 18:30:00',1,1,1),(91,13,1,'2025-12-28 20:30:00',1,2,1),(92,14,1,'2025-12-28 08:30:00',1,3,1),(93,14,2,'2025-12-28 10:30:00',1,4,1),(94,14,2,'2025-12-28 12:30:00',1,5,1),(95,14,2,'2025-12-28 14:30:00',1,6,1),(96,14,1,'2025-12-28 16:30:00',1,1,1),(97,14,1,'2025-12-28 18:30:00',1,2,1),(98,14,1,'2025-12-28 20:30:00',1,3,1),(99,15,2,'2025-12-28 08:30:00',1,4,1),(100,15,2,'2025-12-28 10:30:00',1,5,1),(101,15,2,'2025-12-28 12:30:00',1,6,1),(102,15,1,'2025-12-28 14:30:00',1,1,1),(103,15,1,'2025-12-28 16:30:00',1,2,1),(104,15,1,'2025-12-28 18:30:00',1,3,1),(105,15,2,'2025-12-28 20:30:00',1,4,1),(106,1,1,'2025-12-29 08:30:00',1,2,1),(107,1,1,'2025-12-29 10:30:00',1,3,1),(108,1,2,'2025-12-29 12:30:00',1,4,1),(109,1,2,'2025-12-29 14:30:00',1,5,1),(110,1,2,'2025-12-29 16:30:00',1,6,1),(111,1,1,'2025-12-29 18:30:00',1,1,1),(112,1,1,'2025-12-29 20:30:00',1,2,1),(113,2,1,'2025-12-29 08:30:00',1,3,1),(114,2,2,'2025-12-29 10:30:00',1,4,1),(115,2,2,'2025-12-29 12:30:00',1,5,1),(116,2,2,'2025-12-29 14:30:00',1,6,1),(117,2,1,'2025-12-29 16:30:00',1,1,1),(118,2,1,'2025-12-29 18:30:00',1,2,1),(119,2,1,'2025-12-29 20:30:00',1,3,1),(120,3,2,'2025-12-29 08:30:00',1,4,1),(121,3,2,'2025-12-29 10:30:00',1,5,1),(122,3,2,'2025-12-29 12:30:00',1,6,1),(123,3,1,'2025-12-29 14:30:00',1,1,1),(124,3,1,'2025-12-29 16:30:00',1,2,1),(125,3,1,'2025-12-29 18:30:00',1,3,1),(126,3,2,'2025-12-29 20:30:00',1,4,1),(127,4,2,'2025-12-29 08:30:00',1,5,1),(128,4,2,'2025-12-29 10:30:00',1,6,1),(129,4,1,'2025-12-29 12:30:00',1,1,1),(130,4,1,'2025-12-29 14:30:00',1,2,1),(131,4,1,'2025-12-29 16:30:00',1,3,1),(132,4,2,'2025-12-29 18:30:00',1,4,1),(133,4,2,'2025-12-29 20:30:00',1,5,1),(134,5,2,'2025-12-29 08:30:00',1,6,1),(135,5,1,'2025-12-29 10:30:00',1,1,1),(136,5,1,'2025-12-29 12:30:00',1,2,1),(137,5,1,'2025-12-29 14:30:00',1,3,1),(138,5,2,'2025-12-29 16:30:00',1,4,1),(139,5,2,'2025-12-29 18:30:00',1,5,1),(140,5,2,'2025-12-29 20:30:00',1,6,1),(141,6,1,'2025-12-29 08:30:00',1,1,1),(142,6,1,'2025-12-29 10:30:00',1,2,1),(143,6,1,'2025-12-29 12:30:00',1,3,1),(144,6,2,'2025-12-29 14:30:00',1,4,1),(145,6,2,'2025-12-29 16:30:00',1,5,1),(146,6,2,'2025-12-29 18:30:00',1,6,1),(147,6,1,'2025-12-29 20:30:00',1,1,1),(148,7,1,'2025-12-29 08:30:00',1,2,1),(149,7,1,'2025-12-29 10:30:00',1,3,1),(150,7,2,'2025-12-29 12:30:00',1,4,1),(151,7,2,'2025-12-29 14:30:00',1,5,1),(152,7,2,'2025-12-29 16:30:00',1,6,1),(153,7,1,'2025-12-29 18:30:00',1,1,1),(154,7,1,'2025-12-29 20:30:00',1,2,1),(155,8,1,'2025-12-29 08:30:00',1,3,1),(156,8,2,'2025-12-29 10:30:00',1,4,1),(157,8,2,'2025-12-29 12:30:00',1,5,1),(158,8,2,'2025-12-29 14:30:00',1,6,1),(159,8,1,'2025-12-29 16:30:00',1,1,1),(160,8,1,'2025-12-29 18:30:00',1,2,1),(161,8,1,'2025-12-29 20:30:00',1,3,1),(162,9,2,'2025-12-29 08:30:00',1,4,1),(163,9,2,'2025-12-29 10:30:00',1,5,1),(164,9,2,'2025-12-29 12:30:00',1,6,1),(165,9,1,'2025-12-29 14:30:00',1,1,1),(166,9,1,'2025-12-29 16:30:00',1,2,1),(167,9,1,'2025-12-29 18:30:00',1,3,1),(168,9,2,'2025-12-29 20:30:00',1,4,1),(169,10,2,'2025-12-29 08:30:00',1,5,1),(170,10,2,'2025-12-29 10:30:00',1,6,1),(171,10,1,'2025-12-29 12:30:00',1,1,1),(172,10,1,'2025-12-29 14:30:00',1,2,1),(173,10,1,'2025-12-29 16:30:00',1,3,1),(174,10,2,'2025-12-29 18:30:00',1,4,1),(175,10,2,'2025-12-29 20:30:00',1,5,1),(176,11,2,'2025-12-29 08:30:00',1,6,1),(177,11,1,'2025-12-29 10:30:00',1,1,1),(178,11,1,'2025-12-29 12:30:00',1,2,1),(179,11,1,'2025-12-29 14:30:00',1,3,1),(180,11,2,'2025-12-29 16:30:00',1,4,1),(181,11,2,'2025-12-29 18:30:00',1,5,1),(182,11,2,'2025-12-29 20:30:00',1,6,1),(183,12,1,'2025-12-29 08:30:00',1,1,1),(184,12,1,'2025-12-29 10:30:00',1,2,1),(185,12,1,'2025-12-29 12:30:00',1,3,1),(186,12,2,'2025-12-29 14:30:00',1,4,1),(187,12,2,'2025-12-29 16:30:00',1,5,1),(188,12,2,'2025-12-29 18:30:00',1,6,1),(189,12,1,'2025-12-29 20:30:00',1,1,1),(190,13,1,'2025-12-29 08:30:00',1,2,1),(191,13,1,'2025-12-29 10:30:00',1,3,1),(192,13,2,'2025-12-29 12:30:00',1,4,1),(193,13,2,'2025-12-29 14:30:00',1,5,1),(194,13,2,'2025-12-29 16:30:00',1,6,1),(195,13,1,'2025-12-29 18:30:00',1,1,1),(196,13,1,'2025-12-29 20:30:00',1,2,1),(197,14,1,'2025-12-29 08:30:00',1,3,1),(198,14,2,'2025-12-29 10:30:00',1,4,1),(199,14,2,'2025-12-29 12:30:00',1,5,1),(200,14,2,'2025-12-29 14:30:00',1,6,1),(201,14,1,'2025-12-29 16:30:00',1,1,1),(202,14,1,'2025-12-29 18:30:00',1,2,1),(203,14,1,'2025-12-29 20:30:00',1,3,1),(204,15,2,'2025-12-29 08:30:00',1,4,1),(205,15,2,'2025-12-29 10:30:00',1,5,1),(206,15,2,'2025-12-29 12:30:00',1,6,1),(207,15,1,'2025-12-29 14:30:00',1,1,1),(208,15,1,'2025-12-29 16:30:00',1,2,1),(209,15,1,'2025-12-29 18:30:00',1,3,1),(210,15,2,'2025-12-29 20:30:00',1,4,1),(211,1,1,'2025-12-30 08:30:00',1,2,1),(212,1,1,'2025-12-30 10:30:00',1,3,1),(213,1,2,'2025-12-30 12:30:00',1,4,1),(214,1,2,'2025-12-30 14:30:00',1,5,1),(215,1,2,'2025-12-30 16:30:00',1,6,1),(216,1,1,'2025-12-30 18:30:00',1,1,1),(217,1,1,'2025-12-30 20:30:00',1,2,1),(218,2,1,'2025-12-30 08:30:00',1,3,1),(219,2,2,'2025-12-30 10:30:00',1,4,1),(220,2,2,'2025-12-30 12:30:00',1,5,1),(221,2,2,'2025-12-30 14:30:00',1,6,1),(222,2,1,'2025-12-30 16:30:00',1,1,1),(223,2,1,'2025-12-30 18:30:00',1,2,1),(224,2,1,'2025-12-30 20:30:00',1,3,1),(225,3,2,'2025-12-30 08:30:00',1,4,1),(226,3,2,'2025-12-30 10:30:00',1,5,1),(227,3,2,'2025-12-30 12:30:00',1,6,1),(228,3,1,'2025-12-30 14:30:00',1,1,1),(229,3,1,'2025-12-30 16:30:00',1,2,1),(230,3,1,'2025-12-30 18:30:00',1,3,1),(231,3,2,'2025-12-30 20:30:00',1,4,1),(232,4,2,'2025-12-30 08:30:00',1,5,1),(233,4,2,'2025-12-30 10:30:00',1,6,1),(234,4,1,'2025-12-30 12:30:00',1,1,1),(235,4,1,'2025-12-30 14:30:00',1,2,1),(236,4,1,'2025-12-30 16:30:00',1,3,1),(237,4,2,'2025-12-30 18:30:00',1,4,1),(238,4,2,'2025-12-30 20:30:00',1,5,1),(239,5,2,'2025-12-30 08:30:00',1,6,1),(240,5,1,'2025-12-30 10:30:00',1,1,1),(241,5,1,'2025-12-30 12:30:00',1,2,1),(242,5,1,'2025-12-30 14:30:00',1,3,1),(243,5,2,'2025-12-30 16:30:00',1,4,1),(244,5,2,'2025-12-30 18:30:00',1,5,1),(245,5,2,'2025-12-30 20:30:00',1,6,1),(246,6,1,'2025-12-30 08:30:00',1,1,1),(247,6,1,'2025-12-30 10:30:00',1,2,1),(248,6,1,'2025-12-30 12:30:00',1,3,1),(249,6,2,'2025-12-30 14:30:00',1,4,1),(250,6,2,'2025-12-30 16:30:00',1,5,1),(251,6,2,'2025-12-30 18:30:00',1,6,1),(252,6,1,'2025-12-30 20:30:00',1,1,1),(253,7,1,'2025-12-30 08:30:00',1,2,1),(254,7,1,'2025-12-30 10:30:00',1,3,1),(255,7,2,'2025-12-30 12:30:00',1,4,1),(256,7,2,'2025-12-30 14:30:00',1,5,1),(257,7,2,'2025-12-30 16:30:00',1,6,1),(258,7,1,'2025-12-30 18:30:00',1,1,1),(259,7,1,'2025-12-30 20:30:00',1,2,1),(260,8,1,'2025-12-30 08:30:00',1,3,1),(261,8,2,'2025-12-30 10:30:00',1,4,1),(262,8,2,'2025-12-30 12:30:00',1,5,1),(263,8,2,'2025-12-30 14:30:00',1,6,1),(264,8,1,'2025-12-30 16:30:00',1,1,1),(265,8,1,'2025-12-30 18:30:00',1,2,1),(266,8,1,'2025-12-30 20:30:00',1,3,1),(267,9,2,'2025-12-30 08:30:00',1,4,1),(268,9,2,'2025-12-30 10:30:00',1,5,1),(269,9,2,'2025-12-30 12:30:00',1,6,1),(270,9,1,'2025-12-30 14:30:00',1,1,1),(271,9,1,'2025-12-30 16:30:00',1,2,1),(272,9,1,'2025-12-30 18:30:00',1,3,1),(273,9,2,'2025-12-30 20:30:00',1,4,1),(274,10,2,'2025-12-30 08:30:00',1,5,1),(275,10,2,'2025-12-30 10:30:00',1,6,1),(276,10,1,'2025-12-30 12:30:00',1,1,1),(277,10,1,'2025-12-30 14:30:00',1,2,1),(278,10,1,'2025-12-30 16:30:00',1,3,1),(279,10,2,'2025-12-30 18:30:00',1,4,1),(280,10,2,'2025-12-30 20:30:00',1,5,1),(281,11,2,'2025-12-30 08:30:00',1,6,1),(282,11,1,'2025-12-30 10:30:00',1,1,1),(283,11,1,'2025-12-30 12:30:00',1,2,1),(284,11,1,'2025-12-30 14:30:00',1,3,1),(285,11,2,'2025-12-30 16:30:00',1,4,1),(286,11,2,'2025-12-30 18:30:00',1,5,1),(287,11,2,'2025-12-30 20:30:00',1,6,1),(288,12,1,'2025-12-30 08:30:00',1,1,1),(289,12,1,'2025-12-30 10:30:00',1,2,1),(290,12,1,'2025-12-30 12:30:00',1,3,1),(291,12,2,'2025-12-30 14:30:00',1,4,1),(292,12,2,'2025-12-30 16:30:00',1,5,1),(293,12,2,'2025-12-30 18:30:00',1,6,1),(294,12,1,'2025-12-30 20:30:00',1,1,1),(295,13,1,'2025-12-30 08:30:00',1,2,1),(296,13,1,'2025-12-30 10:30:00',1,3,1),(297,13,2,'2025-12-30 12:30:00',1,4,1),(298,13,2,'2025-12-30 14:30:00',1,5,1),(299,13,2,'2025-12-30 16:30:00',1,6,1),(300,13,1,'2025-12-30 18:30:00',1,1,1),(301,13,1,'2025-12-30 20:30:00',1,2,1),(302,14,1,'2025-12-30 08:30:00',1,3,1),(303,14,2,'2025-12-30 10:30:00',1,4,1),(304,14,2,'2025-12-30 12:30:00',1,5,1),(305,14,2,'2025-12-30 14:30:00',1,6,1),(306,14,1,'2025-12-30 16:30:00',1,1,1),(307,14,1,'2025-12-30 18:30:00',1,2,1),(308,14,1,'2025-12-30 20:30:00',1,3,1),(309,15,2,'2025-12-30 08:30:00',1,4,1),(310,15,2,'2025-12-30 10:30:00',1,5,1),(311,15,2,'2025-12-30 12:30:00',1,6,1),(312,15,1,'2025-12-30 14:30:00',1,1,1),(313,15,1,'2025-12-30 16:30:00',1,2,1),(314,15,1,'2025-12-30 18:30:00',1,3,1),(315,15,2,'2025-12-30 20:30:00',1,4,1),(316,1,1,'2025-12-31 08:30:00',1,2,1),(317,1,1,'2025-12-31 10:30:00',1,3,1),(318,1,2,'2025-12-31 12:30:00',1,4,1),(319,1,2,'2025-12-31 14:30:00',1,5,1),(320,1,2,'2025-12-31 16:30:00',1,6,1),(321,1,1,'2025-12-31 18:30:00',1,1,1),(322,1,1,'2025-12-31 20:30:00',1,2,1),(323,2,1,'2025-12-31 08:30:00',1,3,1),(324,2,2,'2025-12-31 10:30:00',1,4,1),(325,2,2,'2025-12-31 12:30:00',1,5,1),(326,2,2,'2025-12-31 14:30:00',1,6,1),(327,2,1,'2025-12-31 16:30:00',1,1,1),(328,2,1,'2025-12-31 18:30:00',1,2,1),(329,2,1,'2025-12-31 20:30:00',1,3,1),(330,3,2,'2025-12-31 08:30:00',1,4,1),(331,3,2,'2025-12-31 10:30:00',1,5,1),(332,3,2,'2025-12-31 12:30:00',1,6,1),(333,3,1,'2025-12-31 14:30:00',1,1,1),(334,3,1,'2025-12-31 16:30:00',1,2,1),(335,3,1,'2025-12-31 18:30:00',1,3,1),(336,3,2,'2025-12-31 20:30:00',1,4,1),(337,4,2,'2025-12-31 08:30:00',1,5,1),(338,4,2,'2025-12-31 10:30:00',1,6,1),(339,4,1,'2025-12-31 12:30:00',1,1,1),(340,4,1,'2025-12-31 14:30:00',1,2,1),(341,4,1,'2025-12-31 16:30:00',1,3,1),(342,4,2,'2025-12-31 18:30:00',1,4,1),(343,4,2,'2025-12-31 20:30:00',1,5,1),(344,5,2,'2025-12-31 08:30:00',1,6,1),(345,5,1,'2025-12-31 10:30:00',1,1,1),(346,5,1,'2025-12-31 12:30:00',1,2,1),(347,5,1,'2025-12-31 14:30:00',1,3,1),(348,5,2,'2025-12-31 16:30:00',1,4,1),(349,5,2,'2025-12-31 18:30:00',1,5,1),(350,5,2,'2025-12-31 20:30:00',1,6,1),(351,6,1,'2025-12-31 08:30:00',1,1,1),(352,6,1,'2025-12-31 10:30:00',1,2,1),(353,6,1,'2025-12-31 12:30:00',1,3,1),(354,6,2,'2025-12-31 14:30:00',1,4,1),(355,6,2,'2025-12-31 16:30:00',1,5,1),(356,6,2,'2025-12-31 18:30:00',1,6,1),(357,6,1,'2025-12-31 20:30:00',1,1,1),(358,7,1,'2025-12-31 08:30:00',1,2,1),(359,7,1,'2025-12-31 10:30:00',1,3,1),(360,7,2,'2025-12-31 12:30:00',1,4,1),(361,7,2,'2025-12-31 14:30:00',1,5,1),(362,7,2,'2025-12-31 16:30:00',1,6,1),(363,7,1,'2025-12-31 18:30:00',1,1,1),(364,7,1,'2025-12-31 20:30:00',1,2,1),(365,8,1,'2025-12-31 08:30:00',1,3,1),(366,8,2,'2025-12-31 10:30:00',1,4,1),(367,8,2,'2025-12-31 12:30:00',1,5,1),(368,8,2,'2025-12-31 14:30:00',1,6,1),(369,8,1,'2025-12-31 16:30:00',1,1,1),(370,8,1,'2025-12-31 18:30:00',1,2,1),(371,8,1,'2025-12-31 20:30:00',1,3,1),(372,9,2,'2025-12-31 08:30:00',1,4,1),(373,9,2,'2025-12-31 10:30:00',1,5,1),(374,9,2,'2025-12-31 12:30:00',1,6,1),(375,9,1,'2025-12-31 14:30:00',1,1,1),(376,9,1,'2025-12-31 16:30:00',1,2,1),(377,9,1,'2025-12-31 18:30:00',1,3,1),(378,9,2,'2025-12-31 20:30:00',1,4,1),(379,10,2,'2025-12-31 08:30:00',1,5,1),(380,10,2,'2025-12-31 10:30:00',1,6,1),(381,10,1,'2025-12-31 12:30:00',1,1,1),(382,10,1,'2025-12-31 14:30:00',1,2,1),(383,10,1,'2025-12-31 16:30:00',1,3,1),(384,10,2,'2025-12-31 18:30:00',1,4,1),(385,10,2,'2025-12-31 20:30:00',1,5,1),(386,11,2,'2025-12-31 08:30:00',1,6,1),(387,11,1,'2025-12-31 10:30:00',1,1,1),(388,11,1,'2025-12-31 12:30:00',1,2,1),(389,11,1,'2025-12-31 14:30:00',1,3,1),(390,11,2,'2025-12-31 16:30:00',1,4,1),(391,11,2,'2025-12-31 18:30:00',1,5,1),(392,11,2,'2025-12-31 20:30:00',1,6,1),(393,12,1,'2025-12-31 08:30:00',1,1,1),(394,12,1,'2025-12-31 10:30:00',1,2,1),(395,12,1,'2025-12-31 12:30:00',1,3,1),(396,12,2,'2025-12-31 14:30:00',1,4,1),(397,12,2,'2025-12-31 16:30:00',1,5,1),(398,12,2,'2025-12-31 18:30:00',1,6,1),(399,12,1,'2025-12-31 20:30:00',1,1,1),(400,13,1,'2025-12-31 08:30:00',1,2,1),(401,13,1,'2025-12-31 10:30:00',1,3,1),(402,13,2,'2025-12-31 12:30:00',1,4,1),(403,13,2,'2025-12-31 14:30:00',1,5,1),(404,13,2,'2025-12-31 16:30:00',1,6,1),(405,13,1,'2025-12-31 18:30:00',1,1,1),(406,13,1,'2025-12-31 20:30:00',1,2,1),(407,14,1,'2025-12-31 08:30:00',1,3,1),(408,14,2,'2025-12-31 10:30:00',1,4,1),(409,14,2,'2025-12-31 12:30:00',1,5,1),(410,14,2,'2025-12-31 14:30:00',1,6,1),(411,14,1,'2025-12-31 16:30:00',1,1,1),(412,14,1,'2025-12-31 18:30:00',1,2,1),(413,14,1,'2025-12-31 20:30:00',1,3,1),(414,15,2,'2025-12-31 08:30:00',1,4,1),(415,15,2,'2025-12-31 10:30:00',1,5,1),(416,15,2,'2025-12-31 12:30:00',1,6,1),(417,15,1,'2025-12-31 14:30:00',1,1,1),(418,15,1,'2025-12-31 16:30:00',1,2,1),(419,15,1,'2025-12-31 18:30:00',1,3,1),(420,15,2,'2025-12-31 20:30:00',1,4,1),(421,1,1,'2026-01-01 08:30:00',1,2,1),(422,1,1,'2026-01-01 10:30:00',1,3,1),(423,1,2,'2026-01-01 12:30:00',1,4,1),(424,1,2,'2026-01-01 14:30:00',1,5,1),(425,1,2,'2026-01-01 16:30:00',1,6,1),(426,1,1,'2026-01-01 18:30:00',1,1,1),(427,1,1,'2026-01-01 20:30:00',1,2,1),(428,2,1,'2026-01-01 08:30:00',1,3,1),(429,2,2,'2026-01-01 10:30:00',1,4,1),(430,2,2,'2026-01-01 12:30:00',1,5,1),(431,2,2,'2026-01-01 14:30:00',1,6,1),(432,2,1,'2026-01-01 16:30:00',1,1,1),(433,2,1,'2026-01-01 18:30:00',1,2,1),(434,2,1,'2026-01-01 20:30:00',1,3,1),(435,3,2,'2026-01-01 08:30:00',1,4,1),(436,3,2,'2026-01-01 10:30:00',1,5,1),(437,3,2,'2026-01-01 12:30:00',1,6,1),(438,3,1,'2026-01-01 14:30:00',1,1,1),(439,3,1,'2026-01-01 16:30:00',1,2,1),(440,3,1,'2026-01-01 18:30:00',1,3,1),(441,3,2,'2026-01-01 20:30:00',1,4,1),(442,4,2,'2026-01-01 08:30:00',1,5,1),(443,4,2,'2026-01-01 10:30:00',1,6,1),(444,4,1,'2026-01-01 12:30:00',1,1,1),(445,4,1,'2026-01-01 14:30:00',1,2,1),(446,4,1,'2026-01-01 16:30:00',1,3,1),(447,4,2,'2026-01-01 18:30:00',1,4,1),(448,4,2,'2026-01-01 20:30:00',1,5,1),(449,5,2,'2026-01-01 08:30:00',1,6,1),(450,5,1,'2026-01-01 10:30:00',1,1,1),(451,5,1,'2026-01-01 12:30:00',1,2,1),(452,5,1,'2026-01-01 14:30:00',1,3,1),(453,5,2,'2026-01-01 16:30:00',1,4,1),(454,5,2,'2026-01-01 18:30:00',1,5,1),(455,5,2,'2026-01-01 20:30:00',1,6,1),(456,6,1,'2026-01-01 08:30:00',1,1,1),(457,6,1,'2026-01-01 10:30:00',1,2,1),(458,6,1,'2026-01-01 12:30:00',1,3,1),(459,6,2,'2026-01-01 14:30:00',1,4,1),(460,6,2,'2026-01-01 16:30:00',1,5,1),(461,6,2,'2026-01-01 18:30:00',1,6,1),(462,6,1,'2026-01-01 20:30:00',1,1,1),(463,7,1,'2026-01-01 08:30:00',1,2,1),(464,7,1,'2026-01-01 10:30:00',1,3,1),(465,7,2,'2026-01-01 12:30:00',1,4,1),(466,7,2,'2026-01-01 14:30:00',1,5,1),(467,7,2,'2026-01-01 16:30:00',1,6,1),(468,7,1,'2026-01-01 18:30:00',1,1,1),(469,7,1,'2026-01-01 20:30:00',1,2,1),(470,8,1,'2026-01-01 08:30:00',1,3,1),(471,8,2,'2026-01-01 10:30:00',1,4,1),(472,8,2,'2026-01-01 12:30:00',1,5,1),(473,8,2,'2026-01-01 14:30:00',1,6,1),(474,8,1,'2026-01-01 16:30:00',1,1,1),(475,8,1,'2026-01-01 18:30:00',1,2,1),(476,8,1,'2026-01-01 20:30:00',1,3,1),(477,9,2,'2026-01-01 08:30:00',1,4,1),(478,9,2,'2026-01-01 10:30:00',1,5,1),(479,9,2,'2026-01-01 12:30:00',1,6,1),(480,9,1,'2026-01-01 14:30:00',1,1,1),(481,9,1,'2026-01-01 16:30:00',1,2,1),(482,9,1,'2026-01-01 18:30:00',1,3,1),(483,9,2,'2026-01-01 20:30:00',1,4,1),(484,10,2,'2026-01-01 08:30:00',1,5,1),(485,10,2,'2026-01-01 10:30:00',1,6,1),(486,10,1,'2026-01-01 12:30:00',1,1,1),(487,10,1,'2026-01-01 14:30:00',1,2,1),(488,10,1,'2026-01-01 16:30:00',1,3,1),(489,10,2,'2026-01-01 18:30:00',1,4,1),(490,10,2,'2026-01-01 20:30:00',1,5,1),(491,11,2,'2026-01-01 08:30:00',1,6,1),(492,11,1,'2026-01-01 10:30:00',1,1,1),(493,11,1,'2026-01-01 12:30:00',1,2,1),(494,11,1,'2026-01-01 14:30:00',1,3,1),(495,11,2,'2026-01-01 16:30:00',1,4,1),(496,11,2,'2026-01-01 18:30:00',1,5,1),(497,11,2,'2026-01-01 20:30:00',1,6,1),(498,12,1,'2026-01-01 08:30:00',1,1,1),(499,12,1,'2026-01-01 10:30:00',1,2,1),(500,12,1,'2026-01-01 12:30:00',1,3,1),(501,12,2,'2026-01-01 14:30:00',1,4,1),(502,12,2,'2026-01-01 16:30:00',1,5,1),(503,12,2,'2026-01-01 18:30:00',1,6,1),(504,12,1,'2026-01-01 20:30:00',1,1,1),(505,13,1,'2026-01-01 08:30:00',1,2,1),(506,13,1,'2026-01-01 10:30:00',1,3,1),(507,13,2,'2026-01-01 12:30:00',1,4,1),(508,13,2,'2026-01-01 14:30:00',1,5,1),(509,13,2,'2026-01-01 16:30:00',1,6,1),(510,13,1,'2026-01-01 18:30:00',1,1,1),(511,13,1,'2026-01-01 20:30:00',1,2,1),(512,14,1,'2026-01-01 08:30:00',1,3,1),(513,14,2,'2026-01-01 10:30:00',1,4,1),(514,14,2,'2026-01-01 12:30:00',1,5,1),(515,14,2,'2026-01-01 14:30:00',1,6,1),(516,14,1,'2026-01-01 16:30:00',1,1,1),(517,14,1,'2026-01-01 18:30:00',1,2,1),(518,14,1,'2026-01-01 20:30:00',1,3,1),(519,15,2,'2026-01-01 08:30:00',1,4,1),(520,15,2,'2026-01-01 10:30:00',1,5,1),(521,15,2,'2026-01-01 12:30:00',1,6,1),(522,15,1,'2026-01-01 14:30:00',1,1,1),(523,15,1,'2026-01-01 16:30:00',1,2,1),(524,15,1,'2026-01-01 18:30:00',1,3,1),(525,15,2,'2026-01-01 20:30:00',1,4,1),(526,1,1,'2026-01-02 08:30:00',1,2,1),(527,1,1,'2026-01-02 10:30:00',1,3,1),(528,1,2,'2026-01-02 12:30:00',1,4,1),(529,1,2,'2026-01-02 14:30:00',1,5,1),(530,1,2,'2026-01-02 16:30:00',1,6,1),(531,1,1,'2026-01-02 18:30:00',1,1,1),(532,1,1,'2026-01-02 20:30:00',1,2,1),(533,2,1,'2026-01-02 08:30:00',1,3,1),(534,2,2,'2026-01-02 10:30:00',1,4,1),(535,2,2,'2026-01-02 12:30:00',1,5,1),(536,2,2,'2026-01-02 14:30:00',1,6,1),(537,2,1,'2026-01-02 16:30:00',1,1,1),(538,2,1,'2026-01-02 18:30:00',1,2,1),(539,2,1,'2026-01-02 20:30:00',1,3,1),(540,3,2,'2026-01-02 08:30:00',1,4,1),(541,3,2,'2026-01-02 10:30:00',1,5,1),(542,3,2,'2026-01-02 12:30:00',1,6,1),(543,3,1,'2026-01-02 14:30:00',1,1,1),(544,3,1,'2026-01-02 16:30:00',1,2,1),(545,3,1,'2026-01-02 18:30:00',1,3,1),(546,3,2,'2026-01-02 20:30:00',1,4,1),(547,4,2,'2026-01-02 08:30:00',1,5,1),(548,4,2,'2026-01-02 10:30:00',1,6,1),(549,4,1,'2026-01-02 12:30:00',1,1,1),(550,4,1,'2026-01-02 14:30:00',1,2,1),(551,4,1,'2026-01-02 16:30:00',1,3,1),(552,4,2,'2026-01-02 18:30:00',1,4,1),(553,4,2,'2026-01-02 20:30:00',1,5,1),(554,5,2,'2026-01-02 08:30:00',1,6,1),(555,5,1,'2026-01-02 10:30:00',1,1,1),(556,5,1,'2026-01-02 12:30:00',1,2,1),(557,5,1,'2026-01-02 14:30:00',1,3,1),(558,5,2,'2026-01-02 16:30:00',1,4,1),(559,5,2,'2026-01-02 18:30:00',1,5,1),(560,5,2,'2026-01-02 20:30:00',1,6,1),(561,6,1,'2026-01-02 08:30:00',1,1,1),(562,6,1,'2026-01-02 10:30:00',1,2,1),(563,6,1,'2026-01-02 12:30:00',1,3,1),(564,6,2,'2026-01-02 14:30:00',1,4,1),(565,6,2,'2026-01-02 16:30:00',1,5,1),(566,6,2,'2026-01-02 18:30:00',1,6,1),(567,6,1,'2026-01-02 20:30:00',1,1,1),(568,7,1,'2026-01-02 08:30:00',1,2,1),(569,7,1,'2026-01-02 10:30:00',1,3,1),(570,7,2,'2026-01-02 12:30:00',1,4,1),(571,7,2,'2026-01-02 14:30:00',1,5,1),(572,7,2,'2026-01-02 16:30:00',1,6,1),(573,7,1,'2026-01-02 18:30:00',1,1,1),(574,7,1,'2026-01-02 20:30:00',1,2,1),(575,8,1,'2026-01-02 08:30:00',1,3,1),(576,8,2,'2026-01-02 10:30:00',1,4,1),(577,8,2,'2026-01-02 12:30:00',1,5,1),(578,8,2,'2026-01-02 14:30:00',1,6,1),(579,8,1,'2026-01-02 16:30:00',1,1,1),(580,8,1,'2026-01-02 18:30:00',1,2,1),(581,8,1,'2026-01-02 20:30:00',1,3,1),(582,9,2,'2026-01-02 08:30:00',1,4,1),(583,9,2,'2026-01-02 10:30:00',1,5,1),(584,9,2,'2026-01-02 12:30:00',1,6,1),(585,9,1,'2026-01-02 14:30:00',1,1,1),(586,9,1,'2026-01-02 16:30:00',1,2,1),(587,9,1,'2026-01-02 18:30:00',1,3,1),(588,9,2,'2026-01-02 20:30:00',1,4,1),(589,10,2,'2026-01-02 08:30:00',1,5,1),(590,10,2,'2026-01-02 10:30:00',1,6,1),(591,10,1,'2026-01-02 12:30:00',1,1,1),(592,10,1,'2026-01-02 14:30:00',1,2,1),(593,10,1,'2026-01-02 16:30:00',1,3,1),(594,10,2,'2026-01-02 18:30:00',1,4,1),(595,10,2,'2026-01-02 20:30:00',1,5,1),(596,11,2,'2026-01-02 08:30:00',1,6,1),(597,11,1,'2026-01-02 10:30:00',1,1,1),(598,11,1,'2026-01-02 12:30:00',1,2,1),(599,11,1,'2026-01-02 14:30:00',1,3,1),(600,11,2,'2026-01-02 16:30:00',1,4,1),(601,11,2,'2026-01-02 18:30:00',1,5,1),(602,11,2,'2026-01-02 20:30:00',1,6,1),(603,12,1,'2026-01-02 08:30:00',1,1,1),(604,12,1,'2026-01-02 10:30:00',1,2,1),(605,12,1,'2026-01-02 12:30:00',1,3,1),(606,12,2,'2026-01-02 14:30:00',1,4,1),(607,12,2,'2026-01-02 16:30:00',1,5,1),(608,12,2,'2026-01-02 18:30:00',1,6,1),(609,12,1,'2026-01-02 20:30:00',1,1,1),(610,13,1,'2026-01-02 08:30:00',1,2,1),(611,13,1,'2026-01-02 10:30:00',1,3,1),(612,13,2,'2026-01-02 12:30:00',1,4,1),(613,13,2,'2026-01-02 14:30:00',1,5,1),(614,13,2,'2026-01-02 16:30:00',1,6,1),(615,13,1,'2026-01-02 18:30:00',1,1,1),(616,13,1,'2026-01-02 20:30:00',1,2,1),(617,14,1,'2026-01-02 08:30:00',1,3,1),(618,14,2,'2026-01-02 10:30:00',1,4,1),(619,14,2,'2026-01-02 12:30:00',1,5,1),(620,14,2,'2026-01-02 14:30:00',1,6,1),(621,14,1,'2026-01-02 16:30:00',1,1,1),(622,14,1,'2026-01-02 18:30:00',1,2,1),(623,14,1,'2026-01-02 20:30:00',1,3,1),(624,15,2,'2026-01-02 08:30:00',1,4,1),(625,15,2,'2026-01-02 10:30:00',1,5,1),(626,15,2,'2026-01-02 12:30:00',1,6,1),(627,15,1,'2026-01-02 14:30:00',1,1,1),(628,15,1,'2026-01-02 16:30:00',1,2,1),(629,15,1,'2026-01-02 18:30:00',1,3,1),(630,15,2,'2026-01-02 20:30:00',1,4,1),(631,1,1,'2026-01-03 08:30:00',1,2,1),(632,1,1,'2026-01-03 10:30:00',1,3,1),(633,1,2,'2026-01-03 12:30:00',1,4,1),(634,1,2,'2026-01-03 14:30:00',1,5,1),(635,1,2,'2026-01-03 16:30:00',1,6,1),(636,1,1,'2026-01-03 18:30:00',1,1,1),(637,1,1,'2026-01-03 20:30:00',1,2,1),(638,2,1,'2026-01-03 08:30:00',1,3,1),(639,2,2,'2026-01-03 10:30:00',1,4,1),(640,2,2,'2026-01-03 12:30:00',1,5,1),(641,2,2,'2026-01-03 14:30:00',1,6,1),(642,2,1,'2026-01-03 16:30:00',1,1,1),(643,2,1,'2026-01-03 18:30:00',1,2,1),(644,2,1,'2026-01-03 20:30:00',1,3,1),(645,3,2,'2026-01-03 08:30:00',1,4,1),(646,3,2,'2026-01-03 10:30:00',1,5,1),(647,3,2,'2026-01-03 12:30:00',1,6,1),(648,3,1,'2026-01-03 14:30:00',1,1,1),(649,3,1,'2026-01-03 16:30:00',1,2,1),(650,3,1,'2026-01-03 18:30:00',1,3,1),(651,3,2,'2026-01-03 20:30:00',1,4,1),(652,4,2,'2026-01-03 08:30:00',1,5,1),(653,4,2,'2026-01-03 10:30:00',1,6,1),(654,4,1,'2026-01-03 12:30:00',1,1,1),(655,4,1,'2026-01-03 14:30:00',1,2,1),(656,4,1,'2026-01-03 16:30:00',1,3,1),(657,4,2,'2026-01-03 18:30:00',1,4,1),(658,4,2,'2026-01-03 20:30:00',1,5,1),(659,5,2,'2026-01-03 08:30:00',1,6,1),(660,5,1,'2026-01-03 10:30:00',1,1,1),(661,5,1,'2026-01-03 12:30:00',1,2,1),(662,5,1,'2026-01-03 14:30:00',1,3,1),(663,5,2,'2026-01-03 16:30:00',1,4,1),(664,5,2,'2026-01-03 18:30:00',1,5,1),(665,5,2,'2026-01-03 20:30:00',1,6,1),(666,6,1,'2026-01-03 08:30:00',1,1,1),(667,6,1,'2026-01-03 10:30:00',1,2,1),(668,6,1,'2026-01-03 12:30:00',1,3,1),(669,6,2,'2026-01-03 14:30:00',1,4,1),(670,6,2,'2026-01-03 16:30:00',1,5,1),(671,6,2,'2026-01-03 18:30:00',1,6,1),(672,6,1,'2026-01-03 20:30:00',1,1,1),(673,7,1,'2026-01-03 08:30:00',1,2,1),(674,7,1,'2026-01-03 10:30:00',1,3,1),(675,7,2,'2026-01-03 12:30:00',1,4,1),(676,7,2,'2026-01-03 14:30:00',1,5,1),(677,7,2,'2026-01-03 16:30:00',1,6,1),(678,7,1,'2026-01-03 18:30:00',1,1,1),(679,7,1,'2026-01-03 20:30:00',1,2,1),(680,8,1,'2026-01-03 08:30:00',1,3,1),(681,8,2,'2026-01-03 10:30:00',1,4,1),(682,8,2,'2026-01-03 12:30:00',1,5,1),(683,8,2,'2026-01-03 14:30:00',1,6,1),(684,8,1,'2026-01-03 16:30:00',1,1,1),(685,8,1,'2026-01-03 18:30:00',1,2,1),(686,8,1,'2026-01-03 20:30:00',1,3,1),(687,9,2,'2026-01-03 08:30:00',1,4,1),(688,9,2,'2026-01-03 10:30:00',1,5,1),(689,9,2,'2026-01-03 12:30:00',1,6,1),(690,9,1,'2026-01-03 14:30:00',1,1,1),(691,9,1,'2026-01-03 16:30:00',1,2,1),(692,9,1,'2026-01-03 18:30:00',1,3,1),(693,9,2,'2026-01-03 20:30:00',1,4,1),(694,10,2,'2026-01-03 08:30:00',1,5,1),(695,10,2,'2026-01-03 10:30:00',1,6,1),(696,10,1,'2026-01-03 12:30:00',1,1,1),(697,10,1,'2026-01-03 14:30:00',1,2,1),(698,10,1,'2026-01-03 16:30:00',1,3,1),(699,10,2,'2026-01-03 18:30:00',1,4,1),(700,10,2,'2026-01-03 20:30:00',1,5,1),(701,11,2,'2026-01-03 08:30:00',1,6,1),(702,11,1,'2026-01-03 10:30:00',1,1,1),(703,11,1,'2026-01-03 12:30:00',1,2,1),(704,11,1,'2026-01-03 14:30:00',1,3,1),(705,11,2,'2026-01-03 16:30:00',1,4,1),(706,11,2,'2026-01-03 18:30:00',1,5,1),(707,11,2,'2026-01-03 20:30:00',1,6,1),(708,12,1,'2026-01-03 08:30:00',1,1,1),(709,12,1,'2026-01-03 10:30:00',1,2,1),(710,12,1,'2026-01-03 12:30:00',1,3,1),(711,12,2,'2026-01-03 14:30:00',1,4,1),(712,12,2,'2026-01-03 16:30:00',1,5,1),(713,12,2,'2026-01-03 18:30:00',1,6,1),(714,12,1,'2026-01-03 20:30:00',1,1,1),(715,13,1,'2026-01-03 08:30:00',1,2,1),(716,13,1,'2026-01-03 10:30:00',1,3,1),(717,13,2,'2026-01-03 12:30:00',1,4,1),(718,13,2,'2026-01-03 14:30:00',1,5,1),(719,13,2,'2026-01-03 16:30:00',1,6,1),(720,13,1,'2026-01-03 18:30:00',1,1,1),(721,13,1,'2026-01-03 20:30:00',1,2,1),(722,14,1,'2026-01-03 08:30:00',1,3,1),(723,14,2,'2026-01-03 10:30:00',1,4,1),(724,14,2,'2026-01-03 12:30:00',1,5,1),(725,14,2,'2026-01-03 14:30:00',1,6,1),(726,14,1,'2026-01-03 16:30:00',1,1,1),(727,14,1,'2026-01-03 18:30:00',1,2,1),(728,14,1,'2026-01-03 20:30:00',1,3,1),(729,15,2,'2026-01-03 08:30:00',1,4,1),(730,15,2,'2026-01-03 10:30:00',1,5,1),(731,15,2,'2026-01-03 12:30:00',1,6,1),(732,15,1,'2026-01-03 14:30:00',1,1,1),(733,15,1,'2026-01-03 16:30:00',1,2,1),(734,15,1,'2026-01-03 18:30:00',1,3,1),(735,15,2,'2026-01-03 20:30:00',1,4,1),(736,1,1,'2026-01-04 08:30:00',1,2,1),(737,1,1,'2026-01-04 10:30:00',1,3,1),(738,1,2,'2026-01-04 12:30:00',1,4,1),(739,1,2,'2026-01-04 14:30:00',1,5,1),(740,1,2,'2026-01-04 16:30:00',1,6,1),(741,1,1,'2026-01-04 18:30:00',1,1,1),(742,1,1,'2026-01-04 20:30:00',1,2,1),(743,2,1,'2026-01-04 08:30:00',1,3,1),(744,2,2,'2026-01-04 10:30:00',1,4,1),(745,2,2,'2026-01-04 12:30:00',1,5,1),(746,2,2,'2026-01-04 14:30:00',1,6,1),(747,2,1,'2026-01-04 16:30:00',1,1,1),(748,2,1,'2026-01-04 18:30:00',1,2,1),(749,2,1,'2026-01-04 20:30:00',1,3,1),(750,3,2,'2026-01-04 08:30:00',1,4,1),(751,3,2,'2026-01-04 10:30:00',1,5,1),(752,3,2,'2026-01-04 12:30:00',1,6,1),(753,3,1,'2026-01-04 14:30:00',1,1,1),(754,3,1,'2026-01-04 16:30:00',1,2,1),(755,3,1,'2026-01-04 18:30:00',1,3,1),(756,3,2,'2026-01-04 20:30:00',1,4,1),(757,4,2,'2026-01-04 08:30:00',1,5,1),(758,4,2,'2026-01-04 10:30:00',1,6,1),(759,4,1,'2026-01-04 12:30:00',1,1,1),(760,4,1,'2026-01-04 14:30:00',1,2,1),(761,4,1,'2026-01-04 16:30:00',1,3,1),(762,4,2,'2026-01-04 18:30:00',1,4,1),(763,4,2,'2026-01-04 20:30:00',1,5,1),(764,5,2,'2026-01-04 08:30:00',1,6,1),(765,5,1,'2026-01-04 10:30:00',1,1,1),(766,5,1,'2026-01-04 12:30:00',1,2,1),(767,5,1,'2026-01-04 14:30:00',1,3,1),(768,5,2,'2026-01-04 16:30:00',1,4,1),(769,5,2,'2026-01-04 18:30:00',1,5,1),(770,5,2,'2026-01-04 20:30:00',1,6,1),(771,6,1,'2026-01-04 08:30:00',1,1,1),(772,6,1,'2026-01-04 10:30:00',1,2,1),(773,6,1,'2026-01-04 12:30:00',1,3,1),(774,6,2,'2026-01-04 14:30:00',1,4,1),(775,6,2,'2026-01-04 16:30:00',1,5,1),(776,6,2,'2026-01-04 18:30:00',1,6,1),(777,6,1,'2026-01-04 20:30:00',1,1,1),(778,7,1,'2026-01-04 08:30:00',1,2,1),(779,7,1,'2026-01-04 10:30:00',1,3,1),(780,7,2,'2026-01-04 12:30:00',1,4,1),(781,7,2,'2026-01-04 14:30:00',1,5,1),(782,7,2,'2026-01-04 16:30:00',1,6,1),(783,7,1,'2026-01-04 18:30:00',1,1,1),(784,7,1,'2026-01-04 20:30:00',1,2,1),(785,8,1,'2026-01-04 08:30:00',1,3,1),(786,8,2,'2026-01-04 10:30:00',1,4,1),(787,8,2,'2026-01-04 12:30:00',1,5,1),(788,8,2,'2026-01-04 14:30:00',1,6,1),(789,8,1,'2026-01-04 16:30:00',1,1,1),(790,8,1,'2026-01-04 18:30:00',1,2,1),(791,8,1,'2026-01-04 20:30:00',1,3,1),(792,9,2,'2026-01-04 08:30:00',1,4,1),(793,9,2,'2026-01-04 10:30:00',1,5,1),(794,9,2,'2026-01-04 12:30:00',1,6,1),(795,9,1,'2026-01-04 14:30:00',1,1,1),(796,9,1,'2026-01-04 16:30:00',1,2,1),(797,9,1,'2026-01-04 18:30:00',1,3,1),(798,9,2,'2026-01-04 20:30:00',1,4,1),(799,10,2,'2026-01-04 08:30:00',1,5,1),(800,10,2,'2026-01-04 10:30:00',1,6,1),(801,10,1,'2026-01-04 12:30:00',1,1,1),(802,10,1,'2026-01-04 14:30:00',1,2,1),(803,10,1,'2026-01-04 16:30:00',1,3,1),(804,10,2,'2026-01-04 18:30:00',1,4,1),(805,10,2,'2026-01-04 20:30:00',1,5,1),(806,11,2,'2026-01-04 08:30:00',1,6,1),(807,11,1,'2026-01-04 10:30:00',1,1,1),(808,11,1,'2026-01-04 12:30:00',1,2,1),(809,11,1,'2026-01-04 14:30:00',1,3,1),(810,11,2,'2026-01-04 16:30:00',1,4,1),(811,11,2,'2026-01-04 18:30:00',1,5,1),(812,11,2,'2026-01-04 20:30:00',1,6,1),(813,12,1,'2026-01-04 08:30:00',1,1,1),(814,12,1,'2026-01-04 10:30:00',1,2,1),(815,12,1,'2026-01-04 12:30:00',1,3,1),(816,12,2,'2026-01-04 14:30:00',1,4,1),(817,12,2,'2026-01-04 16:30:00',1,5,1),(818,12,2,'2026-01-04 18:30:00',1,6,1),(819,12,1,'2026-01-04 20:30:00',1,1,1),(820,13,1,'2026-01-04 08:30:00',1,2,1),(821,13,1,'2026-01-04 10:30:00',1,3,1),(822,13,2,'2026-01-04 12:30:00',1,4,1),(823,13,2,'2026-01-04 14:30:00',1,5,1),(824,13,2,'2026-01-04 16:30:00',1,6,1),(825,13,1,'2026-01-04 18:30:00',1,1,1),(826,13,1,'2026-01-04 20:30:00',1,2,1),(827,14,1,'2026-01-04 08:30:00',1,3,1),(828,14,2,'2026-01-04 10:30:00',1,4,1),(829,14,2,'2026-01-04 12:30:00',1,5,1),(830,14,2,'2026-01-04 14:30:00',1,6,1),(831,14,1,'2026-01-04 16:30:00',1,1,1),(832,14,1,'2026-01-04 18:30:00',1,2,1),(833,14,1,'2026-01-04 20:30:00',1,3,1),(834,15,2,'2026-01-04 08:30:00',1,4,1),(835,15,2,'2026-01-04 10:30:00',1,5,1),(836,15,2,'2026-01-04 12:30:00',1,6,1),(837,15,1,'2026-01-04 14:30:00',1,1,1),(838,15,1,'2026-01-04 16:30:00',1,2,1),(839,15,1,'2026-01-04 18:30:00',1,3,1),(840,15,2,'2026-01-04 20:30:00',1,4,1),(841,1,1,'2026-01-05 08:30:00',1,2,1),(842,1,1,'2026-01-05 10:30:00',1,3,1),(843,1,2,'2026-01-05 12:30:00',1,4,1),(844,1,2,'2026-01-05 14:30:00',1,5,1),(845,1,2,'2026-01-05 16:30:00',1,6,1),(846,1,1,'2026-01-05 18:30:00',1,1,1),(847,1,1,'2026-01-05 20:30:00',1,2,1),(848,2,1,'2026-01-05 08:30:00',1,3,1),(849,2,2,'2026-01-05 10:30:00',1,4,1),(850,2,2,'2026-01-05 12:30:00',1,5,1),(851,2,2,'2026-01-05 14:30:00',1,6,1),(852,2,1,'2026-01-05 16:30:00',1,1,1),(853,2,1,'2026-01-05 18:30:00',1,2,1),(854,2,1,'2026-01-05 20:30:00',1,3,1),(855,3,2,'2026-01-05 08:30:00',1,4,1),(856,3,2,'2026-01-05 10:30:00',1,5,1),(857,3,2,'2026-01-05 12:30:00',1,6,1),(858,3,1,'2026-01-05 14:30:00',1,1,1),(859,3,1,'2026-01-05 16:30:00',1,2,1),(860,3,1,'2026-01-05 18:30:00',1,3,1),(861,3,2,'2026-01-05 20:30:00',1,4,1),(862,4,2,'2026-01-05 08:30:00',1,5,1),(863,4,2,'2026-01-05 10:30:00',1,6,1),(864,4,1,'2026-01-05 12:30:00',1,1,1),(865,4,1,'2026-01-05 14:30:00',1,2,1),(866,4,1,'2026-01-05 16:30:00',1,3,1),(867,4,2,'2026-01-05 18:30:00',1,4,1),(868,4,2,'2026-01-05 20:30:00',1,5,1),(869,5,2,'2026-01-05 08:30:00',1,6,1),(870,5,1,'2026-01-05 10:30:00',1,1,1),(871,5,1,'2026-01-05 12:30:00',1,2,1),(872,5,1,'2026-01-05 14:30:00',1,3,1),(873,5,2,'2026-01-05 16:30:00',1,4,1),(874,5,2,'2026-01-05 18:30:00',1,5,1),(875,5,2,'2026-01-05 20:30:00',1,6,1),(876,6,1,'2026-01-05 08:30:00',1,1,1),(877,6,1,'2026-01-05 10:30:00',1,2,1),(878,6,1,'2026-01-05 12:30:00',1,3,1),(879,6,2,'2026-01-05 14:30:00',1,4,1),(880,6,2,'2026-01-05 16:30:00',1,5,1),(881,6,2,'2026-01-05 18:30:00',1,6,1),(882,6,1,'2026-01-05 20:30:00',1,1,1),(883,7,1,'2026-01-05 08:30:00',1,2,1),(884,7,1,'2026-01-05 10:30:00',1,3,1),(885,7,2,'2026-01-05 12:30:00',1,4,1),(886,7,2,'2026-01-05 14:30:00',1,5,1),(887,7,2,'2026-01-05 16:30:00',1,6,1),(888,7,1,'2026-01-05 18:30:00',1,1,1),(889,7,1,'2026-01-05 20:30:00',1,2,1),(890,8,1,'2026-01-05 08:30:00',1,3,1),(891,8,2,'2026-01-05 10:30:00',1,4,1),(892,8,2,'2026-01-05 12:30:00',1,5,1),(893,8,2,'2026-01-05 14:30:00',1,6,1),(894,8,1,'2026-01-05 16:30:00',1,1,1),(895,8,1,'2026-01-05 18:30:00',1,2,1),(896,8,1,'2026-01-05 20:30:00',1,3,1),(897,9,2,'2026-01-05 08:30:00',1,4,1),(898,9,2,'2026-01-05 10:30:00',1,5,1),(899,9,2,'2026-01-05 12:30:00',1,6,1),(900,9,1,'2026-01-05 14:30:00',1,1,1),(901,9,1,'2026-01-05 16:30:00',1,2,1),(902,9,1,'2026-01-05 18:30:00',1,3,1),(903,9,2,'2026-01-05 20:30:00',1,4,1),(904,10,2,'2026-01-05 08:30:00',1,5,1),(905,10,2,'2026-01-05 10:30:00',1,6,1),(906,10,1,'2026-01-05 12:30:00',1,1,1),(907,10,1,'2026-01-05 14:30:00',1,2,1),(908,10,1,'2026-01-05 16:30:00',1,3,1),(909,10,2,'2026-01-05 18:30:00',1,4,1),(910,10,2,'2026-01-05 20:30:00',1,5,1),(911,11,2,'2026-01-05 08:30:00',1,6,1),(912,11,1,'2026-01-05 10:30:00',1,1,1),(913,11,1,'2026-01-05 12:30:00',1,2,1),(914,11,1,'2026-01-05 14:30:00',1,3,1),(915,11,2,'2026-01-05 16:30:00',1,4,1),(916,11,2,'2026-01-05 18:30:00',1,5,1),(917,11,2,'2026-01-05 20:30:00',1,6,1),(918,12,1,'2026-01-05 08:30:00',1,1,1),(919,12,1,'2026-01-05 10:30:00',1,2,1),(920,12,1,'2026-01-05 12:30:00',1,3,1),(921,12,2,'2026-01-05 14:30:00',1,4,1),(922,12,2,'2026-01-05 16:30:00',1,5,1),(923,12,2,'2026-01-05 18:30:00',1,6,1),(924,12,1,'2026-01-05 20:30:00',1,1,1),(925,13,1,'2026-01-05 08:30:00',1,2,1),(926,13,1,'2026-01-05 10:30:00',1,3,1),(927,13,2,'2026-01-05 12:30:00',1,4,1),(928,13,2,'2026-01-05 14:30:00',1,5,1),(929,13,2,'2026-01-05 16:30:00',1,6,1),(930,13,1,'2026-01-05 18:30:00',1,1,1),(931,13,1,'2026-01-05 20:30:00',1,2,1),(932,14,1,'2026-01-05 08:30:00',1,3,1),(933,14,2,'2026-01-05 10:30:00',1,4,1),(934,14,2,'2026-01-05 12:30:00',1,5,1),(935,14,2,'2026-01-05 14:30:00',1,6,1),(936,14,1,'2026-01-05 16:30:00',1,1,1),(937,14,1,'2026-01-05 18:30:00',1,2,1),(938,14,1,'2026-01-05 20:30:00',1,3,1),(939,15,2,'2026-01-05 08:30:00',1,4,1),(940,15,2,'2026-01-05 10:30:00',1,5,1),(941,15,2,'2026-01-05 12:30:00',1,6,1),(942,15,1,'2026-01-05 14:30:00',1,1,1),(943,15,1,'2026-01-05 16:30:00',1,2,1),(944,15,1,'2026-01-05 18:30:00',1,3,1),(945,15,2,'2026-01-05 20:30:00',1,4,1),(946,1,1,'2026-01-06 08:30:00',1,2,1),(947,1,1,'2026-01-06 10:30:00',1,3,1),(948,1,2,'2026-01-06 12:30:00',1,4,1),(949,1,2,'2026-01-06 14:30:00',1,5,1),(950,1,2,'2026-01-06 16:30:00',1,6,1),(951,1,1,'2026-01-06 18:30:00',1,1,1),(952,1,1,'2026-01-06 20:30:00',1,2,1),(953,2,1,'2026-01-06 08:30:00',1,3,1),(954,2,2,'2026-01-06 10:30:00',1,4,1),(955,2,2,'2026-01-06 12:30:00',1,5,1),(956,2,2,'2026-01-06 14:30:00',1,6,1),(957,2,1,'2026-01-06 16:30:00',1,1,1),(958,2,1,'2026-01-06 18:30:00',1,2,1),(959,2,1,'2026-01-06 20:30:00',1,3,1),(960,3,2,'2026-01-06 08:30:00',1,4,1),(961,3,2,'2026-01-06 10:30:00',1,5,1),(962,3,2,'2026-01-06 12:30:00',1,6,1),(963,3,1,'2026-01-06 14:30:00',1,1,1),(964,3,1,'2026-01-06 16:30:00',1,2,1),(965,3,1,'2026-01-06 18:30:00',1,3,1),(966,3,2,'2026-01-06 20:30:00',1,4,1),(967,4,2,'2026-01-06 08:30:00',1,5,1),(968,4,2,'2026-01-06 10:30:00',1,6,1),(969,4,1,'2026-01-06 12:30:00',1,1,1),(970,4,1,'2026-01-06 14:30:00',1,2,1),(971,4,1,'2026-01-06 16:30:00',1,3,1),(972,4,2,'2026-01-06 18:30:00',1,4,1),(973,4,2,'2026-01-06 20:30:00',1,5,1),(974,5,2,'2026-01-06 08:30:00',1,6,1),(975,5,1,'2026-01-06 10:30:00',1,1,1),(976,5,1,'2026-01-06 12:30:00',1,2,1),(977,5,1,'2026-01-06 14:30:00',1,3,1),(978,5,2,'2026-01-06 16:30:00',1,4,1),(979,5,2,'2026-01-06 18:30:00',1,5,1),(980,5,2,'2026-01-06 20:30:00',1,6,1),(981,6,1,'2026-01-06 08:30:00',1,1,1),(982,6,1,'2026-01-06 10:30:00',1,2,1),(983,6,1,'2026-01-06 12:30:00',1,3,1),(984,6,2,'2026-01-06 14:30:00',1,4,1),(985,6,2,'2026-01-06 16:30:00',1,5,1),(986,6,2,'2026-01-06 18:30:00',1,6,1),(987,6,1,'2026-01-06 20:30:00',1,1,1),(988,7,1,'2026-01-06 08:30:00',1,2,1),(989,7,1,'2026-01-06 10:30:00',1,3,1),(990,7,2,'2026-01-06 12:30:00',1,4,1),(991,7,2,'2026-01-06 14:30:00',1,5,1),(992,7,2,'2026-01-06 16:30:00',1,6,1),(993,7,1,'2026-01-06 18:30:00',1,1,1),(994,7,1,'2026-01-06 20:30:00',1,2,1),(995,8,1,'2026-01-06 08:30:00',1,3,1),(996,8,2,'2026-01-06 10:30:00',1,4,1),(997,8,2,'2026-01-06 12:30:00',1,5,1),(998,8,2,'2026-01-06 14:30:00',1,6,1),(999,8,1,'2026-01-06 16:30:00',1,1,1),(1000,8,1,'2026-01-06 18:30:00',1,2,1),(1001,8,1,'2026-01-06 20:30:00',1,3,1),(1002,9,2,'2026-01-06 08:30:00',1,4,1),(1003,9,2,'2026-01-06 10:30:00',1,5,1),(1004,9,2,'2026-01-06 12:30:00',1,6,1),(1005,9,1,'2026-01-06 14:30:00',1,1,1),(1006,9,1,'2026-01-06 16:30:00',1,2,1),(1007,9,1,'2026-01-06 18:30:00',1,3,1),(1008,9,2,'2026-01-06 20:30:00',1,4,1),(1009,10,2,'2026-01-06 08:30:00',1,5,1),(1010,10,2,'2026-01-06 10:30:00',1,6,1),(1011,10,1,'2026-01-06 12:30:00',1,1,1),(1012,10,1,'2026-01-06 14:30:00',1,2,1),(1013,10,1,'2026-01-06 16:30:00',1,3,1),(1014,10,2,'2026-01-06 18:30:00',1,4,1),(1015,10,2,'2026-01-06 20:30:00',1,5,1),(1016,11,2,'2026-01-06 08:30:00',1,6,1),(1017,11,1,'2026-01-06 10:30:00',1,1,1),(1018,11,1,'2026-01-06 12:30:00',1,2,1),(1019,11,1,'2026-01-06 14:30:00',1,3,1),(1020,11,2,'2026-01-06 16:30:00',1,4,1),(1021,11,2,'2026-01-06 18:30:00',1,5,1),(1022,11,2,'2026-01-06 20:30:00',1,6,1),(1023,12,1,'2026-01-06 08:30:00',1,1,1),(1024,12,1,'2026-01-06 10:30:00',1,2,1),(1025,12,1,'2026-01-06 12:30:00',1,3,1),(1026,12,2,'2026-01-06 14:30:00',1,4,1),(1027,12,2,'2026-01-06 16:30:00',1,5,1),(1028,12,2,'2026-01-06 18:30:00',1,6,1),(1029,12,1,'2026-01-06 20:30:00',1,1,1),(1030,13,1,'2026-01-06 08:30:00',1,2,1),(1031,13,1,'2026-01-06 10:30:00',1,3,1),(1032,13,2,'2026-01-06 12:30:00',1,4,1),(1033,13,2,'2026-01-06 14:30:00',1,5,1),(1034,13,2,'2026-01-06 16:30:00',1,6,1),(1035,13,1,'2026-01-06 18:30:00',1,1,1),(1036,13,1,'2026-01-06 20:30:00',1,2,1),(1037,14,1,'2026-01-06 08:30:00',1,3,1),(1038,14,2,'2026-01-06 10:30:00',1,4,1),(1039,14,2,'2026-01-06 12:30:00',1,5,1),(1040,14,2,'2026-01-06 14:30:00',1,6,1),(1041,14,1,'2026-01-06 16:30:00',1,1,1),(1042,14,1,'2026-01-06 18:30:00',1,2,1),(1043,14,1,'2026-01-06 20:30:00',1,3,1),(1044,15,2,'2026-01-06 08:30:00',1,4,1),(1045,15,2,'2026-01-06 10:30:00',1,5,1),(1046,15,2,'2026-01-06 12:30:00',1,6,1),(1047,15,1,'2026-01-06 14:30:00',1,1,1),(1048,15,1,'2026-01-06 16:30:00',1,2,1),(1049,15,1,'2026-01-06 18:30:00',1,3,1),(1050,15,2,'2026-01-06 20:30:00',1,4,1),(1051,1,1,'2026-01-07 08:30:00',1,2,1),(1052,1,1,'2026-01-07 10:30:00',1,3,1),(1053,1,2,'2026-01-07 12:30:00',1,4,1),(1054,1,2,'2026-01-07 14:30:00',1,5,1),(1055,1,2,'2026-01-07 16:30:00',1,6,1),(1056,1,1,'2026-01-07 18:30:00',1,1,1),(1057,1,1,'2026-01-07 20:30:00',1,2,1),(1058,2,1,'2026-01-07 08:30:00',1,3,1),(1059,2,2,'2026-01-07 10:30:00',1,4,1),(1060,2,2,'2026-01-07 12:30:00',1,5,1),(1061,2,2,'2026-01-07 14:30:00',1,6,1),(1062,2,1,'2026-01-07 16:30:00',1,1,1),(1063,2,1,'2026-01-07 18:30:00',1,2,1),(1064,2,1,'2026-01-07 20:30:00',1,3,1),(1065,3,2,'2026-01-07 08:30:00',1,4,1),(1066,3,2,'2026-01-07 10:30:00',1,5,1),(1067,3,2,'2026-01-07 12:30:00',1,6,1),(1068,3,1,'2026-01-07 14:30:00',1,1,1),(1069,3,1,'2026-01-07 16:30:00',1,2,1),(1070,3,1,'2026-01-07 18:30:00',1,3,1),(1071,3,2,'2026-01-07 20:30:00',1,4,1),(1072,4,2,'2026-01-07 08:30:00',1,5,1),(1073,4,2,'2026-01-07 10:30:00',1,6,1),(1074,4,1,'2026-01-07 12:30:00',1,1,1),(1075,4,1,'2026-01-07 14:30:00',1,2,1),(1076,4,1,'2026-01-07 16:30:00',1,3,1),(1077,4,2,'2026-01-07 18:30:00',1,4,1),(1078,4,2,'2026-01-07 20:30:00',1,5,1),(1079,5,2,'2026-01-07 08:30:00',1,6,1),(1080,5,1,'2026-01-07 10:30:00',1,1,1),(1081,5,1,'2026-01-07 12:30:00',1,2,1),(1082,5,1,'2026-01-07 14:30:00',1,3,1),(1083,5,2,'2026-01-07 16:30:00',1,4,1),(1084,5,2,'2026-01-07 18:30:00',1,5,1),(1085,5,2,'2026-01-07 20:30:00',1,6,1),(1086,6,1,'2026-01-07 08:30:00',1,1,1),(1087,6,1,'2026-01-07 10:30:00',1,2,1),(1088,6,1,'2026-01-07 12:30:00',1,3,1),(1089,6,2,'2026-01-07 14:30:00',1,4,1),(1090,6,2,'2026-01-07 16:30:00',1,5,1),(1091,6,2,'2026-01-07 18:30:00',1,6,1),(1092,6,1,'2026-01-07 20:30:00',1,1,1),(1093,7,1,'2026-01-07 08:30:00',1,2,1),(1094,7,1,'2026-01-07 10:30:00',1,3,1),(1095,7,2,'2026-01-07 12:30:00',1,4,1),(1096,7,2,'2026-01-07 14:30:00',1,5,1),(1097,7,2,'2026-01-07 16:30:00',1,6,1),(1098,7,1,'2026-01-07 18:30:00',1,1,1),(1099,7,1,'2026-01-07 20:30:00',1,2,1),(1100,8,1,'2026-01-07 08:30:00',1,3,1),(1101,8,2,'2026-01-07 10:30:00',1,4,1),(1102,8,2,'2026-01-07 12:30:00',1,5,1),(1103,8,2,'2026-01-07 14:30:00',1,6,1),(1104,8,1,'2026-01-07 16:30:00',1,1,1),(1105,8,1,'2026-01-07 18:30:00',1,2,1),(1106,8,1,'2026-01-07 20:30:00',1,3,1),(1107,9,2,'2026-01-07 08:30:00',1,4,1),(1108,9,2,'2026-01-07 10:30:00',1,5,1),(1109,9,2,'2026-01-07 12:30:00',1,6,1),(1110,9,1,'2026-01-07 14:30:00',1,1,1),(1111,9,1,'2026-01-07 16:30:00',1,2,1),(1112,9,1,'2026-01-07 18:30:00',1,3,1),(1113,9,2,'2026-01-07 20:30:00',1,4,1),(1114,10,2,'2026-01-07 08:30:00',1,5,1),(1115,10,2,'2026-01-07 10:30:00',1,6,1),(1116,10,1,'2026-01-07 12:30:00',1,1,1),(1117,10,1,'2026-01-07 14:30:00',1,2,1),(1118,10,1,'2026-01-07 16:30:00',1,3,1),(1119,10,2,'2026-01-07 18:30:00',1,4,1),(1120,10,2,'2026-01-07 20:30:00',1,5,1),(1121,11,2,'2026-01-07 08:30:00',1,6,1),(1122,11,1,'2026-01-07 10:30:00',1,1,1),(1123,11,1,'2026-01-07 12:30:00',1,2,1),(1124,11,1,'2026-01-07 14:30:00',1,3,1),(1125,11,2,'2026-01-07 16:30:00',1,4,1),(1126,11,2,'2026-01-07 18:30:00',1,5,1),(1127,11,2,'2026-01-07 20:30:00',1,6,1),(1128,12,1,'2026-01-07 08:30:00',1,1,1),(1129,12,1,'2026-01-07 10:30:00',1,2,1),(1130,12,1,'2026-01-07 12:30:00',1,3,1),(1131,12,2,'2026-01-07 14:30:00',1,4,1),(1132,12,2,'2026-01-07 16:30:00',1,5,1),(1133,12,2,'2026-01-07 18:30:00',1,6,1),(1134,12,1,'2026-01-07 20:30:00',1,1,1),(1135,13,1,'2026-01-07 08:30:00',1,2,1),(1136,13,1,'2026-01-07 10:30:00',1,3,1),(1137,13,2,'2026-01-07 12:30:00',1,4,1),(1138,13,2,'2026-01-07 14:30:00',1,5,1),(1139,13,2,'2026-01-07 16:30:00',1,6,1),(1140,13,1,'2026-01-07 18:30:00',1,1,1),(1141,13,1,'2026-01-07 20:30:00',1,2,1),(1142,14,1,'2026-01-07 08:30:00',1,3,1),(1143,14,2,'2026-01-07 10:30:00',1,4,1),(1144,14,2,'2026-01-07 12:30:00',1,5,1),(1145,14,2,'2026-01-07 14:30:00',1,6,1),(1146,14,1,'2026-01-07 16:30:00',1,1,1),(1147,14,1,'2026-01-07 18:30:00',1,2,1),(1148,14,1,'2026-01-07 20:30:00',1,3,1),(1149,15,2,'2026-01-07 08:30:00',1,4,1),(1150,15,2,'2026-01-07 10:30:00',1,5,1),(1151,15,2,'2026-01-07 12:30:00',1,6,1),(1152,15,1,'2026-01-07 14:30:00',1,1,1),(1153,15,1,'2026-01-07 16:30:00',1,2,1),(1154,15,1,'2026-01-07 18:30:00',1,3,1),(1155,15,2,'2026-01-07 20:30:00',1,4,1),(1156,1,1,'2026-01-08 08:30:00',1,2,1),(1157,1,1,'2026-01-08 10:30:00',1,3,1),(1158,1,2,'2026-01-08 12:30:00',1,4,1),(1159,1,2,'2026-01-08 14:30:00',1,5,1),(1160,1,2,'2026-01-08 16:30:00',1,6,1),(1161,1,1,'2026-01-08 18:30:00',1,1,1),(1162,1,1,'2026-01-08 20:30:00',1,2,1),(1163,2,1,'2026-01-08 08:30:00',1,3,1),(1164,2,2,'2026-01-08 10:30:00',1,4,1),(1165,2,2,'2026-01-08 12:30:00',1,5,1),(1166,2,2,'2026-01-08 14:30:00',1,6,1),(1167,2,1,'2026-01-08 16:30:00',1,1,1),(1168,2,1,'2026-01-08 18:30:00',1,2,1),(1169,2,1,'2026-01-08 20:30:00',1,3,1),(1170,3,2,'2026-01-08 08:30:00',1,4,1),(1171,3,2,'2026-01-08 10:30:00',1,5,1),(1172,3,2,'2026-01-08 12:30:00',1,6,1),(1173,3,1,'2026-01-08 14:30:00',1,1,1),(1174,3,1,'2026-01-08 16:30:00',1,2,1),(1175,3,1,'2026-01-08 18:30:00',1,3,1),(1176,3,2,'2026-01-08 20:30:00',1,4,1),(1177,4,2,'2026-01-08 08:30:00',1,5,1),(1178,4,2,'2026-01-08 10:30:00',1,6,1),(1179,4,1,'2026-01-08 12:30:00',1,1,1),(1180,4,1,'2026-01-08 14:30:00',1,2,1),(1181,4,1,'2026-01-08 16:30:00',1,3,1),(1182,4,2,'2026-01-08 18:30:00',1,4,1),(1183,4,2,'2026-01-08 20:30:00',1,5,1),(1184,5,2,'2026-01-08 08:30:00',1,6,1),(1185,5,1,'2026-01-08 10:30:00',1,1,1),(1186,5,1,'2026-01-08 12:30:00',1,2,1),(1187,5,1,'2026-01-08 14:30:00',1,3,1),(1188,5,2,'2026-01-08 16:30:00',1,4,1),(1189,5,2,'2026-01-08 18:30:00',1,5,1),(1190,5,2,'2026-01-08 20:30:00',1,6,1),(1191,6,1,'2026-01-08 08:30:00',1,1,1),(1192,6,1,'2026-01-08 10:30:00',1,2,1),(1193,6,1,'2026-01-08 12:30:00',1,3,1),(1194,6,2,'2026-01-08 14:30:00',1,4,1),(1195,6,2,'2026-01-08 16:30:00',1,5,1),(1196,6,2,'2026-01-08 18:30:00',1,6,1),(1197,6,1,'2026-01-08 20:30:00',1,1,1),(1198,7,1,'2026-01-08 08:30:00',1,2,1),(1199,7,1,'2026-01-08 10:30:00',1,3,1),(1200,7,2,'2026-01-08 12:30:00',1,4,1),(1201,7,2,'2026-01-08 14:30:00',1,5,1),(1202,7,2,'2026-01-08 16:30:00',1,6,1),(1203,7,1,'2026-01-08 18:30:00',1,1,1),(1204,7,1,'2026-01-08 20:30:00',1,2,1),(1205,8,1,'2026-01-08 08:30:00',1,3,1),(1206,8,2,'2026-01-08 10:30:00',1,4,1),(1207,8,2,'2026-01-08 12:30:00',1,5,1),(1208,8,2,'2026-01-08 14:30:00',1,6,1),(1209,8,1,'2026-01-08 16:30:00',1,1,1),(1210,8,1,'2026-01-08 18:30:00',1,2,1),(1211,8,1,'2026-01-08 20:30:00',1,3,1),(1212,9,2,'2026-01-08 08:30:00',1,4,1),(1213,9,2,'2026-01-08 10:30:00',1,5,1),(1214,9,2,'2026-01-08 12:30:00',1,6,1),(1215,9,1,'2026-01-08 14:30:00',1,1,1),(1216,9,1,'2026-01-08 16:30:00',1,2,1),(1217,9,1,'2026-01-08 18:30:00',1,3,1),(1218,9,2,'2026-01-08 20:30:00',1,4,1),(1219,10,2,'2026-01-08 08:30:00',1,5,1),(1220,10,2,'2026-01-08 10:30:00',1,6,1),(1221,10,1,'2026-01-08 12:30:00',1,1,1),(1222,10,1,'2026-01-08 14:30:00',1,2,1),(1223,10,1,'2026-01-08 16:30:00',1,3,1),(1224,10,2,'2026-01-08 18:30:00',1,4,1),(1225,10,2,'2026-01-08 20:30:00',1,5,1),(1226,11,2,'2026-01-08 08:30:00',1,6,1),(1227,11,1,'2026-01-08 10:30:00',1,1,1),(1228,11,1,'2026-01-08 12:30:00',1,2,1),(1229,11,1,'2026-01-08 14:30:00',1,3,1),(1230,11,2,'2026-01-08 16:30:00',1,4,1),(1231,11,2,'2026-01-08 18:30:00',1,5,1),(1232,11,2,'2026-01-08 20:30:00',1,6,1),(1233,12,1,'2026-01-08 08:30:00',1,1,1),(1234,12,1,'2026-01-08 10:30:00',1,2,1),(1235,12,1,'2026-01-08 12:30:00',1,3,1),(1236,12,2,'2026-01-08 14:30:00',1,4,1),(1237,12,2,'2026-01-08 16:30:00',1,5,1),(1238,12,2,'2026-01-08 18:30:00',1,6,1),(1239,12,1,'2026-01-08 20:30:00',1,1,1),(1240,13,1,'2026-01-08 08:30:00',1,2,1),(1241,13,1,'2026-01-08 10:30:00',1,3,1),(1242,13,2,'2026-01-08 12:30:00',1,4,1),(1243,13,2,'2026-01-08 14:30:00',1,5,1),(1244,13,2,'2026-01-08 16:30:00',1,6,1),(1245,13,1,'2026-01-08 18:30:00',1,1,1),(1246,13,1,'2026-01-08 20:30:00',1,2,1),(1247,14,1,'2026-01-08 08:30:00',1,3,1),(1248,14,2,'2026-01-08 10:30:00',1,4,1),(1249,14,2,'2026-01-08 12:30:00',1,5,1),(1250,14,2,'2026-01-08 14:30:00',1,6,1),(1251,14,1,'2026-01-08 16:30:00',1,1,1),(1252,14,1,'2026-01-08 18:30:00',1,2,1),(1253,14,1,'2026-01-08 20:30:00',1,3,1),(1254,15,2,'2026-01-08 08:30:00',1,4,1),(1255,15,2,'2026-01-08 10:30:00',1,5,1),(1256,15,2,'2026-01-08 12:30:00',1,6,1),(1257,15,1,'2026-01-08 14:30:00',1,1,1),(1258,15,1,'2026-01-08 16:30:00',1,2,1),(1259,15,1,'2026-01-08 18:30:00',1,3,1),(1260,15,2,'2026-01-08 20:30:00',1,4,1),(1261,1,1,'2026-01-09 08:30:00',1,2,1),(1262,1,1,'2026-01-09 10:30:00',1,3,1),(1263,1,2,'2026-01-09 12:30:00',1,4,1),(1264,1,2,'2026-01-09 14:30:00',1,5,1),(1265,1,2,'2026-01-09 16:30:00',1,6,1),(1266,1,1,'2026-01-09 18:30:00',1,1,1),(1267,1,1,'2026-01-09 20:30:00',1,2,1),(1268,2,1,'2026-01-09 08:30:00',1,3,1),(1269,2,2,'2026-01-09 10:30:00',1,4,1),(1270,2,2,'2026-01-09 12:30:00',1,5,1),(1271,2,2,'2026-01-09 14:30:00',1,6,1),(1272,2,1,'2026-01-09 16:30:00',1,1,1),(1273,2,1,'2026-01-09 18:30:00',1,2,1),(1274,2,1,'2026-01-09 20:30:00',1,3,1),(1275,3,2,'2026-01-09 08:30:00',1,4,1),(1276,3,2,'2026-01-09 10:30:00',1,5,1),(1277,3,2,'2026-01-09 12:30:00',1,6,1),(1278,3,1,'2026-01-09 14:30:00',1,1,1),(1279,3,1,'2026-01-09 16:30:00',1,2,1),(1280,3,1,'2026-01-09 18:30:00',1,3,1),(1281,3,2,'2026-01-09 20:30:00',1,4,1),(1282,4,2,'2026-01-09 08:30:00',1,5,1),(1283,4,2,'2026-01-09 10:30:00',1,6,1),(1284,4,1,'2026-01-09 12:30:00',1,1,1),(1285,4,1,'2026-01-09 14:30:00',1,2,1),(1286,4,1,'2026-01-09 16:30:00',1,3,1),(1287,4,2,'2026-01-09 18:30:00',1,4,1),(1288,4,2,'2026-01-09 20:30:00',1,5,1),(1289,5,2,'2026-01-09 08:30:00',1,6,1),(1290,5,1,'2026-01-09 10:30:00',1,1,1),(1291,5,1,'2026-01-09 12:30:00',1,2,1),(1292,5,1,'2026-01-09 14:30:00',1,3,1),(1293,5,2,'2026-01-09 16:30:00',1,4,1),(1294,5,2,'2026-01-09 18:30:00',1,5,1),(1295,5,2,'2026-01-09 20:30:00',1,6,1),(1296,6,1,'2026-01-09 08:30:00',1,1,1),(1297,6,1,'2026-01-09 10:30:00',1,2,1),(1298,6,1,'2026-01-09 12:30:00',1,3,1),(1299,6,2,'2026-01-09 14:30:00',1,4,1),(1300,6,2,'2026-01-09 16:30:00',1,5,1),(1301,6,2,'2026-01-09 18:30:00',1,6,1),(1302,6,1,'2026-01-09 20:30:00',1,1,1),(1303,7,1,'2026-01-09 08:30:00',1,2,1),(1304,7,1,'2026-01-09 10:30:00',1,3,1),(1305,7,2,'2026-01-09 12:30:00',1,4,1),(1306,7,2,'2026-01-09 14:30:00',1,5,1),(1307,7,2,'2026-01-09 16:30:00',1,6,1),(1308,7,1,'2026-01-09 18:30:00',1,1,1),(1309,7,1,'2026-01-09 20:30:00',1,2,1),(1310,8,1,'2026-01-09 08:30:00',1,3,1),(1311,8,2,'2026-01-09 10:30:00',1,4,1),(1312,8,2,'2026-01-09 12:30:00',1,5,1),(1313,8,2,'2026-01-09 14:30:00',1,6,1),(1314,8,1,'2026-01-09 16:30:00',1,1,1),(1315,8,1,'2026-01-09 18:30:00',1,2,1),(1316,8,1,'2026-01-09 20:30:00',1,3,1),(1317,9,2,'2026-01-09 08:30:00',1,4,1),(1318,9,2,'2026-01-09 10:30:00',1,5,1),(1319,9,2,'2026-01-09 12:30:00',1,6,1),(1320,9,1,'2026-01-09 14:30:00',1,1,1),(1321,9,1,'2026-01-09 16:30:00',1,2,1),(1322,9,1,'2026-01-09 18:30:00',1,3,1),(1323,9,2,'2026-01-09 20:30:00',1,4,1),(1324,10,2,'2026-01-09 08:30:00',1,5,1),(1325,10,2,'2026-01-09 10:30:00',1,6,1),(1326,10,1,'2026-01-09 12:30:00',1,1,1),(1327,10,1,'2026-01-09 14:30:00',1,2,1),(1328,10,1,'2026-01-09 16:30:00',1,3,1),(1329,10,2,'2026-01-09 18:30:00',1,4,1),(1330,10,2,'2026-01-09 20:30:00',1,5,1),(1331,11,2,'2026-01-09 08:30:00',1,6,1),(1332,11,1,'2026-01-09 10:30:00',1,1,1),(1333,11,1,'2026-01-09 12:30:00',1,2,1),(1334,11,1,'2026-01-09 14:30:00',1,3,1),(1335,11,2,'2026-01-09 16:30:00',1,4,1),(1336,11,2,'2026-01-09 18:30:00',1,5,1),(1337,11,2,'2026-01-09 20:30:00',1,6,1),(1338,12,1,'2026-01-09 08:30:00',1,1,1),(1339,12,1,'2026-01-09 10:30:00',1,2,1),(1340,12,1,'2026-01-09 12:30:00',1,3,1),(1341,12,2,'2026-01-09 14:30:00',1,4,1),(1342,12,2,'2026-01-09 16:30:00',1,5,1),(1343,12,2,'2026-01-09 18:30:00',1,6,1),(1344,12,1,'2026-01-09 20:30:00',1,1,1),(1345,13,1,'2026-01-09 08:30:00',1,2,1),(1346,13,1,'2026-01-09 10:30:00',1,3,1),(1347,13,2,'2026-01-09 12:30:00',1,4,1),(1348,13,2,'2026-01-09 14:30:00',1,5,1),(1349,13,2,'2026-01-09 16:30:00',1,6,1),(1350,13,1,'2026-01-09 18:30:00',1,1,1),(1351,13,1,'2026-01-09 20:30:00',1,2,1),(1352,14,1,'2026-01-09 08:30:00',1,3,1),(1353,14,2,'2026-01-09 10:30:00',1,4,1),(1354,14,2,'2026-01-09 12:30:00',1,5,1),(1355,14,2,'2026-01-09 14:30:00',1,6,1),(1356,14,1,'2026-01-09 16:30:00',1,1,1),(1357,14,1,'2026-01-09 18:30:00',1,2,1),(1358,14,1,'2026-01-09 20:30:00',1,3,1),(1359,15,2,'2026-01-09 08:30:00',1,4,1),(1360,15,2,'2026-01-09 10:30:00',1,5,1),(1361,15,2,'2026-01-09 12:30:00',1,6,1),(1362,15,1,'2026-01-09 14:30:00',1,1,1),(1363,15,1,'2026-01-09 16:30:00',1,2,1),(1364,15,1,'2026-01-09 18:30:00',1,3,1),(1365,15,2,'2026-01-09 20:30:00',1,4,1),(1366,1,1,'2026-01-10 08:30:00',1,2,1),(1367,1,1,'2026-01-10 10:30:00',1,3,1),(1368,1,2,'2026-01-10 12:30:00',1,4,1),(1369,1,2,'2026-01-10 14:30:00',1,5,1),(1370,1,2,'2026-01-10 16:30:00',1,6,1),(1371,1,1,'2026-01-10 18:30:00',1,1,1),(1372,1,1,'2026-01-10 20:30:00',1,2,1),(1373,2,1,'2026-01-10 08:30:00',1,3,1),(1374,2,2,'2026-01-10 10:30:00',1,4,1),(1375,2,2,'2026-01-10 12:30:00',1,5,1),(1376,2,2,'2026-01-10 14:30:00',1,6,1),(1377,2,1,'2026-01-10 16:30:00',1,1,1),(1378,2,1,'2026-01-10 18:30:00',1,2,1),(1379,2,1,'2026-01-10 20:30:00',1,3,1),(1380,3,2,'2026-01-10 08:30:00',1,4,1),(1381,3,2,'2026-01-10 10:30:00',1,5,1),(1382,3,2,'2026-01-10 12:30:00',1,6,1),(1383,3,1,'2026-01-10 14:30:00',1,1,1),(1384,3,1,'2026-01-10 16:30:00',1,2,1),(1385,3,1,'2026-01-10 18:30:00',1,3,1),(1386,3,2,'2026-01-10 20:30:00',1,4,1),(1387,4,2,'2026-01-10 08:30:00',1,5,1),(1388,4,2,'2026-01-10 10:30:00',1,6,1),(1389,4,1,'2026-01-10 12:30:00',1,1,1),(1390,4,1,'2026-01-10 14:30:00',1,2,1),(1391,4,1,'2026-01-10 16:30:00',1,3,1),(1392,4,2,'2026-01-10 18:30:00',1,4,1),(1393,4,2,'2026-01-10 20:30:00',1,5,1),(1394,5,2,'2026-01-10 08:30:00',1,6,1),(1395,5,1,'2026-01-10 10:30:00',1,1,1),(1396,5,1,'2026-01-10 12:30:00',1,2,1),(1397,5,1,'2026-01-10 14:30:00',1,3,1),(1398,5,2,'2026-01-10 16:30:00',1,4,1),(1399,5,2,'2026-01-10 18:30:00',1,5,1),(1400,5,2,'2026-01-10 20:30:00',1,6,1),(1401,6,1,'2026-01-10 08:30:00',1,1,1),(1402,6,1,'2026-01-10 10:30:00',1,2,1),(1403,6,1,'2026-01-10 12:30:00',1,3,1),(1404,6,2,'2026-01-10 14:30:00',1,4,1),(1405,6,2,'2026-01-10 16:30:00',1,5,1),(1406,6,2,'2026-01-10 18:30:00',1,6,1),(1407,6,1,'2026-01-10 20:30:00',1,1,1),(1408,7,1,'2026-01-10 08:30:00',1,2,1),(1409,7,1,'2026-01-10 10:30:00',1,3,1),(1410,7,2,'2026-01-10 12:30:00',1,4,1),(1411,7,2,'2026-01-10 14:30:00',1,5,1),(1412,7,2,'2026-01-10 16:30:00',1,6,1),(1413,7,1,'2026-01-10 18:30:00',1,1,1),(1414,7,1,'2026-01-10 20:30:00',1,2,1),(1415,8,1,'2026-01-10 08:30:00',1,3,1),(1416,8,2,'2026-01-10 10:30:00',1,4,1),(1417,8,2,'2026-01-10 12:30:00',1,5,1),(1418,8,2,'2026-01-10 14:30:00',1,6,1),(1419,8,1,'2026-01-10 16:30:00',1,1,1),(1420,8,1,'2026-01-10 18:30:00',1,2,1),(1421,8,1,'2026-01-10 20:30:00',1,3,1),(1422,9,2,'2026-01-10 08:30:00',1,4,1),(1423,9,2,'2026-01-10 10:30:00',1,5,1),(1424,9,2,'2026-01-10 12:30:00',1,6,1),(1425,9,1,'2026-01-10 14:30:00',1,1,1),(1426,9,1,'2026-01-10 16:30:00',1,2,1),(1427,9,1,'2026-01-10 18:30:00',1,3,1),(1428,9,2,'2026-01-10 20:30:00',1,4,1),(1429,10,2,'2026-01-10 08:30:00',1,5,1),(1430,10,2,'2026-01-10 10:30:00',1,6,1),(1431,10,1,'2026-01-10 12:30:00',1,1,1),(1432,10,1,'2026-01-10 14:30:00',1,2,1),(1433,10,1,'2026-01-10 16:30:00',1,3,1),(1434,10,2,'2026-01-10 18:30:00',1,4,1),(1435,10,2,'2026-01-10 20:30:00',1,5,1),(1436,11,2,'2026-01-10 08:30:00',1,6,1),(1437,11,1,'2026-01-10 10:30:00',1,1,1),(1438,11,1,'2026-01-10 12:30:00',1,2,1),(1439,11,1,'2026-01-10 14:30:00',1,3,1),(1440,11,2,'2026-01-10 16:30:00',1,4,1),(1441,11,2,'2026-01-10 18:30:00',1,5,1),(1442,11,2,'2026-01-10 20:30:00',1,6,1),(1443,12,1,'2026-01-10 08:30:00',1,1,1),(1444,12,1,'2026-01-10 10:30:00',1,2,1),(1445,12,1,'2026-01-10 12:30:00',1,3,1),(1446,12,2,'2026-01-10 14:30:00',1,4,1),(1447,12,2,'2026-01-10 16:30:00',1,5,1),(1448,12,2,'2026-01-10 18:30:00',1,6,1),(1449,12,1,'2026-01-10 20:30:00',1,1,1),(1450,13,1,'2026-01-10 08:30:00',1,2,1),(1451,13,1,'2026-01-10 10:30:00',1,3,1),(1452,13,2,'2026-01-10 12:30:00',1,4,1),(1453,13,2,'2026-01-10 14:30:00',1,5,1),(1454,13,2,'2026-01-10 16:30:00',1,6,1),(1455,13,1,'2026-01-10 18:30:00',1,1,1),(1456,13,1,'2026-01-10 20:30:00',1,2,1),(1457,14,1,'2026-01-10 08:30:00',1,3,1),(1458,14,2,'2026-01-10 10:30:00',1,4,1),(1459,14,2,'2026-01-10 12:30:00',1,5,1),(1460,14,2,'2026-01-10 14:30:00',1,6,1),(1461,14,1,'2026-01-10 16:30:00',1,1,1),(1462,14,1,'2026-01-10 18:30:00',1,2,1),(1463,14,1,'2026-01-10 20:30:00',1,3,1),(1464,15,2,'2026-01-10 08:30:00',1,4,1),(1465,15,2,'2026-01-10 10:30:00',1,5,1),(1466,15,2,'2026-01-10 12:30:00',1,6,1),(1467,15,1,'2026-01-10 14:30:00',1,1,1),(1468,15,1,'2026-01-10 16:30:00',1,2,1),(1469,15,1,'2026-01-10 18:30:00',1,3,1),(1470,15,2,'2026-01-10 20:30:00',1,4,1);
/*!40000 ALTER TABLE `showtime` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sub`
--

DROP TABLE IF EXISTS `sub`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sub` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `created` date NOT NULL,
  `status` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sub`
--

LOCK TABLES `sub` WRITE;
/*!40000 ALTER TABLE `sub` DISABLE KEYS */;
INSERT INTO `sub` VALUES (1,'2D Phụ Đề Việt','2024-08-05',1),(2,'3D Phụ Đề Việt','2024-08-05',1),(3,'2D Lồng Tiếng','2024-08-05',1),(4,'3D Lồng Tiếng','2024-08-05',1),(5,'2D Phụ Đề Anh','2024-10-20',1);
/*!40000 ALTER TABLE `sub` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-29  3:11:41
