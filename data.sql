-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: ecom_data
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
-- Table structure for table `admindata`
--

DROP TABLE IF EXISTS `admindata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admindata` (
  `adminid` binary(16) NOT NULL,
  `admin_username` varchar(50) NOT NULL,
  `admin_email` varchar(50) NOT NULL,
  `admin_address` tinytext,
  `admin_phone` char(10) NOT NULL,
  `admin_password` varbinary(255) NOT NULL,
  `admin_profilepic` varchar(20) DEFAULT NULL,
  `agree` enum('on','off') DEFAULT NULL,
  PRIMARY KEY (`adminid`),
  UNIQUE KEY `admin_email` (`admin_email`),
  UNIQUE KEY `admin_phone` (`admin_phone`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admindata`
--

LOCK TABLES `admindata` WRITE;
/*!40000 ALTER TABLE `admindata` DISABLE KEYS */;
INSERT INTO `admindata` VALUES (_binary 'Á7-Æ»\ð—ˆ\0ÿFºˆ§','uma','umamunakala923@gmail.com','Near sivalayam street,Enikepadu','7013693599',_binary '$2b$12$lE.SjtaNLHQsfFTlObx6Yety0WhuR2odBSXffbyfUTAMmwgbqC7Zy','M8gS4f.jpg','on'),(_binary '\æ6\×8\ðƒ·`éª¢?\"','Vijju','vijayajampana145@gmail.com','Ramalingeswara Nagar, Vijayawada','9949123249',_binary '$2b$12$Rk/TZW0LVCYyS3kLXqqb6e0mq3U6lNm.1D1b.JUtlf.7YRRKT1EDy',NULL,'on');
/*!40000 ALTER TABLE `admindata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `itemreviews`
--

DROP TABLE IF EXISTS `itemreviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `itemreviews` (
  `reviewid` int unsigned NOT NULL AUTO_INCREMENT,
  `rating` enum('1','2','3','4','5') NOT NULL,
  `reviewtext` longtext NOT NULL,
  `itemid` binary(16) NOT NULL,
  `userid` binary(16) NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`reviewid`),
  KEY `itemid` (`itemid`),
  KEY `userid` (`userid`),
  CONSTRAINT `itemreviews_ibfk_1` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`),
  CONSTRAINT `itemreviews_ibfk_2` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `itemreviews`
--

LOCK TABLES `itemreviews` WRITE;
/*!40000 ALTER TABLE `itemreviews` DISABLE KEYS */;
INSERT INTO `itemreviews` VALUES (1,'4','good',_binary '\ï\õ\×;\ðƒ·`éª¢?\"',_binary 'dwý\Ê\Ös\ðŠz`éª¢?\"','2025-12-16 14:43:09'),(2,'5','good quality',_binary '+{a3\Û\ð­x`éª¢?\"',_binary 'dwý\Ê\Ös\ðŠz`éª¢?\"','2025-12-17 14:25:55');
/*!40000 ALTER TABLE `itemreviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `itemid` binary(16) NOT NULL,
  `item_name` longtext NOT NULL,
  `description` longtext,
  `about` longtext,
  `item_price` decimal(20,4) DEFAULT NULL,
  `item_quantity` bigint DEFAULT NULL,
  `item_category` enum('Home_appliences','electronics','fashion','grocery','toys','sport') DEFAULT NULL,
  `item_imgname` varchar(15) DEFAULT NULL,
  `added_by` binary(16) DEFAULT NULL,
  PRIMARY KEY (`itemid`),
  KEY `added_by` (`added_by`),
  CONSTRAINT `items_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `admindata` (`adminid`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES (_binary '\ï\õ\×;\ðƒ·`éª¢?\"','Mysore Sandal Soap,450g (150x3) (Pack Of 3)','Brand	Mysore Sandal\r\nItem Weight	450 Grams\r\nItem dimensions L x W x H	22.5 x 6.5 x 4.5 Centimeters\r\nScent	Sandalwood\r\nSkin Type	Normal\r\nItem Package Quantity	1\r\nProduct Benefits	Moisturizing,Nourishing\r\nSpecial Feature	Nourishing,Scented,Moisturizing\r\nActive Ingredients	Sandalwood Oil\r\nItem Form	Bar','Proven for long term skin benefits\r\nDecreases the chances of skin ailments, including skin cancer\r\nApart from cleaning action, excellent moisturizing, nourishing, with enthralling aroma of natural sandalwood oil based fragrance\r\nFeatures: Decreases the chances of skin ailments, Proven for long term skin benefits\r\nTarget Audience: Men & Women\r\nPackage Content: 450g (150x3) Pack of 3 Soaps',190.0000,1,'grocery','I1bB4r.jpg',_binary '\æ6\×8\ðƒ·`éª¢?\"'),(_binary '+{a3\Û\ð­x`éª¢?\"','Shasmi Girl\'s & Women\'s Solid Color V-Neck A-Line Maxi Dress for Women | New Year Party Outfit | Waist Cinched Puff Sleeve Western | Elegant Casual Wear (Dress 246)','Material typePolyester\r\nLengthMidi\r\nOccasion typeCeremony\r\nSleeve typeShort Sleeve\r\nPatternSolid Midi Dress\r\nStyleV Neckline Waist Cinched Short Sleeve Dress\r\nCountry of OriginIndia','western dress for women stylish | midi dress for women | pleated dress for girls | v neck button down dress | office wear dresses for women | brunch outfit | trendy dresses 2025 | dresses with sleeves for women | casual western dress\r\nELEGANT DESIGN: V-neck maxi dress featuring puff sleeves and cinched waist detail, crafted in a flattering A-line silhouette that extends to mid-calf length\r\nPREMIUM FABRIC: Made from a luxurious blend of 95% Polyester and 5% Spandex, offering comfortable stretch and excellent drape for all-day wear\r\nVERSATILE STYLE: Perfect for various occasions including formal events, parties, and celebrations with its timeless black colour and sophisticated design\r\nFLATTERING FIT: Ruched waistband creates a defined silhouette, while the flowing A-line skirt provides graceful movement and comfort\r\nTHOUGHTFUL DETAILS: Features short puff sleeves, a V-neckline that frames the dÃ©colletage, and a strecheble fabrics so easy wearing',599.0000,1,'fashion','S6gV4n.jpg',_binary '\æ6\×8\ðƒ·`éª¢?\"'),(_binary 'GsD	\Û\ð­x`éª¢?\"','6 Fridge Storage Boxes Fridge Organizer With Removable Drain Plate&Lid Stackable Fridge Storage Containers Plastic Freezer Storage Containers For Fish,Meat,Vegetables,Fruits(1500Ml),Transparent','Brand	Xiran\r\nColour	Transparent\r\nMaterial	Polypropylene\r\nMaterial Feature	Freezer Safe\r\nCapacity	1500 Milliliters','MULTIPURPOSE USE: Fridge storage boxes can be used for storing vegetables fruits meat fish left over food etc. Or can be used to store dry ingredients in the kitchen in the storing racks. Fridge organizer lid prevent from various odor in the refrigerator.\r\nSTACKABLE FRIDGE ORGANIZERS: Xiran fridge storage containers helps in the organizing the fridge giving a lot of space to keep other items; Reuse this fridge side storage rack to store other items in the kitchen and it is also very easy to clean.\r\nWITH DRAIN PLATE AT BOTTOM: Fridge containers for storage comes with a drain plate below, which drains the moisture from the food which helps in keeping the fruits & vegetables fresh all over the long durations. Effective to prevent bacterial growth.\r\nDURABLE & FOOD GRADE: Xiran freezer storage containers are made of high food grade plastic which is highly durable; fridge storage containers for vegetables acts as a multipurpose unit storing cutlery ingredients and more.\r\nTRANSPARENT & ELEGANT DESIGN: Easy to find your food. Refrigerator storage containers set is designed and crafted with beautiful design and outer edges with high grade plastic which gives a beauty to your modular kitchen.',399.0000,1,'Home_appliences','C5bB4x.jpg',_binary '\æ6\×8\ðƒ·`éª¢?\"'),(_binary 'M˜‰|\×;\ðƒ·`éª¢?\"','Global Grabbers New 25 Centimetre Meditating Sitting Buddha Statue showpiece Idol Home Decor Items for Living Room and Gifts (1, Orange Black)','Theme	Home decor and Gifts\r\nBrand	Global Grabbers\r\nColour	Multicolour\r\nStyle	Meditation\r\nMaterial	polyresin\r\nOccasion	Anniversary, Birthday, Diwali, Thanksgiving, Wedding And Engagement\r\nProduct Dimensions	18.5L x 8W x 25H Centimeters\r\nCartoon Character	LORD BUDDHA\r\nSpecific Uses For Product	Indoor\r\nProduct Dimensions	8D x 18.5W x 25H Centimeters','Material : Made from best in market highest grade Polyresin material which is light in weight and gives beautiful finish\r\nAppearance and benifits : This Buddha statue in meditating pose catches everyone\'s eyes with its peaceful expressions and unique design do not miss the chance to give a space to this beautiful Buddha statue in your house or office it will make you feel peaceful and relaxed placing this Buddha statue relieves stress and anxiety and increases your productivity\r\nColour - The colours used to paint this statue are handpicked by the experts they provide a vibrant look to the statue and are long lasting making your space look beautiful\r\nSize - The size of this Buddha statue is (L x W x H): 18.5 cm x 8 cm x 25 cm best suited for gift or placing as a home decor piece in home, office, shop or garden\r\nWhy Global Grabbers : As a brand Global Grabbers Aim is to make your space Beautiful with its home decor collection using quality driven approach which can be seen in the reviews and ratings itself so if you are looking for Quality and Orignality then choose only Global Grabbers',379.0000,1,'Home_appliences','V3fM6i.jpg',_binary '\æ6\×8\ðƒ·`éª¢?\"'),(_binary 'i[t\×9\ðƒ·`éª¢?\"','Marvel Spider-Man 6-in Basic Superhero Action Figure, for Kids Ages 4 and up | Birthday & Return Gift Toy for Kids','89% positive ratings from 10K+ customers\r\n10K+ recent orders from this brand\r\n12+ years on Amazon','Marvel Super Heroes and Super Villains\r\nIconic figure and classic design\r\nCreate scenes and adventures from the Marvel Universe',313.0000,1,'toys','B5jC5r.jpg',_binary '\æ6\×8\ðƒ·`éª¢?\"'),(_binary 'o²’\ï\×:\ðƒ·`éª¢?\"','Longway Sage 500 Watt Juicer Mixer Grinder with 2 Jars for Grinding, Mixing, Juicing with Powerful Motor | 1 Year Warranty | (Gray & Black, 2 Jars)','Brand	LONGWAY\r\nColour	Gray\r\nSpecial Feature	Adjustable Speed Control\r\nCapacity	0.6 litres\r\nProduct Dimensions	26D x 18W x 23H Centimeters\r\nIncluded Components	Mixer Grinder including Mixer Motor, Jars Set, Jars Lids Set, Instruction Manual\r\nStyle	Sage\r\nRecommended Uses For Product	Blending, Grinding, Mixing\r\nPower Source	Corded Electric\r\nNumber of Speeds	3','Super Energy Efficient Motor : Elegant Design Comprises the energy efficient technology from Longway. Powerful Motor - 500 Watt, Gloss Finish with superb performance.\r\nBody Design/Features : Rust Proof ABS Plastic Body and Wide Jars set. Also, comes with the glossy finish and rust proof technology. Helps to enhance the consumer experience.\r\nProduct Features : 21000 RPM High Speed, Number of Speed setting - 3.\r\nPackage Content : Mixer Grinder including Mixer Motor, Jars Set, Jars Lids Set, Instruction Manual\r\nWarranty Period : 1 Years Limited Domestic Brand Warranty. Enjoy the hassle free warranty by Longway on your product.',1099.0000,1,'electronics','D6eI6h.jpg',_binary '\æ6\×8\ðƒ·`éª¢?\"'),(_binary '†Ë³¶\Û!\ð­x`éª¢?\"','Fresh Onion, 1kg','Diet Type	Vegan\r\nItem Form	Whole\r\nBrand	Fresh\r\nItem Weight	1 Kilograms\r\nNet Quantity	1000.0 Grams','Rich in antioxidants\r\nGood source of manganese, copper, Vitamin B6, Vitamin C and Dietary Fibers\r\nCan be used in curries, snacks and salads\r\nStore at room temperature, away from direct sunlight\r\nmaterial_features:vegetarian\r\nitem_form:whole\r\ningredients:fresh onions',39.0000,1,'grocery','D0cY2x.jpg',_binary '\æ6\×8\ðƒ·`éª¢?\"'),(_binary 'ˆ\ì,:\×8\ðƒ·`éª¢?\"','KLOSIA Women Embroidery Straight Kurta and Pant Set with Dupataa','Material compositionSilk\r\nLengthCalf Length\r\nSleeve type3/4 Sleeve\r\nNeck styleV Neck\r\nStyleAnarkali\r\nMaterial typeSilk','Fit Type: Straight Kurta; Straight Kurta set for women: Straight Kurta Pant and printed Dupatta Set\r\nStyle :- Straight Kurta | Sleeve Length:- 3/4 Sleeve | Bottom :- Pant Includes a coordinated Straight kurta, ankle-length pants, and a stunning printed dupatta, offering a complete traditional look with minimal styling effort.\r\nShowcase timeless elegance with this beautifully crafted Pink kurta set featuring intricate ethnic sequence and a contrasting goldern threads patti lace border â€” perfect for festive, casual, and semi-formal occasions.\r\nSizes :- S,M,L,XL,XXL, 3XL, 4XL , 5XL (All Regular Size Available ) Size Chart- Kurta-S-36 in, M-38 in , L-40 in , XL-42 in , XXL-44 , 3XL-46 , 4XL-48 , 5XL- 50 in,Pant :- S-28 in, M-30 in , L-32 in, XL- 34 in , XXL- 36 , 3XL - 38 , 4XL- 40, 5XL-42 in,For More Please refer to the size Chart below.\r\nOcassion: Traditional wear, Casual Wear, party wear, evening wear,Please Click On Brand Name \" Klosia \" For More Products.',800.0000,1,'fashion','K8mU0g.jpg',_binary '\æ6\×8\ðƒ·`éª¢?\"'),(_binary '›\Ä=)\×9\ðƒ·`éª¢?\"','VRB Dec Miniature Decor Items Set for Unique Gift,Home,Living Room,Office,Restaurant Decor,Military Showpiece,Perfect Valentine Decoration Items ((Panda Miniature Toys Design 2))','Theme	Cartoon\r\nBrand	VRB Dec\r\nColour	(Panda Miniature Toys Design 2)\r\nStyle	realistic\r\nMaterial	Resin\r\nOccasion	Valentine\'s Day, Decorative\r\nProduct Dimensions	10L x 4W x 5H Centimeters\r\nAge Range (Description)	All Ages\r\nItem Weight	0.2 Kilograms\r\nNumber of Items	1','PACKAGE: Pack of 1 Set AVAILABLE in Wide Range\r\nMaterial: Poly Rasin Washable: NO\r\nApplicable to kindergarten hand-made, doll house accessories, scene decorations, desktop mini ornaments. Can be placed at home, as a small decoration, can also be given to girlfriend on Valentine\'s Day, give her a surprise romantic gift. Used as a wedding decoration is a good choice, both as a lovely decoration, but also add a romantic atmosphere\r\nPerfect For : Cute and amazing ornaments for doll house, decorating your small garden or bonsai, decoration, art collection, festival, birthday, gift, souvenir and activities celebrating, panda lover, jungle theme, craft work, water proof miniature... etc Ideal For :show pieces for home decor, show pieces for home decor, car accessories interior, idols, home decor items for living room, home decor, decorative items for home, home decor items, gifts for women, gifts for women\r\nIDEAL FOR : home decor items, decorative items for home, home decor items for living room, show pieces for home decor, living room decorative items, decoration items for home, buddha statue, buddha statues for living room, laughing buddha for good luck, buddha idol for home, laughing buddha for home dÃ©cor, gautam buddha statue, decorative showpiece for home, kitchen, hall, dining center table top, kids room, office, centerpiece, statue for car dashboard, gift items for home decoration',279.0000,1,'toys','B4lI3y.jpg',_binary '\æ6\×8\ðƒ·`éª¢?\"'),(_binary '­—\Þ\Û \ð­x`éª¢?\"','Boldfit Skipping Rope for Men and Women Jumping Rope With Adjustable Height Speed Skipping Rope for Exercise, Gym, Sports Fitness Adjustable Jump Rope Black','Brand	Boldfit\r\nTarget Audience	Men\r\nSpecial Feature	Adjustable Length, Lightweight\r\nRecommended Uses For Product	Boxing, Exercise and Fitness\r\nMaterial	pvc','MADE FOR BOLD: Made of bold wire skipping ropes, the cable features durable and smooth, ensures the maximum service life and avoids cracking or breaking. The PVC coating provides better protection for the rope and avoids wearing-out. This jumping rope for men is not only fast but also creates a very stable rope swing so you can easily recover from inaccurate swings.\r\nHEALTH AND FITNESS ROPE: This kind of skipping rope for women is great for cardio training and a fun way to get in shape fast. Improves your balance and quickness/coordination by making your mind focus on your feet for sustained periods of time, improving the muscle tension of your whole body. Itâ€™s an excellent workout and also builds shoulder strength and is great for your legs. This skipping rope is really all you need to stay fit and healthy when working out at home.\r\nADJUSTABLE LENGTH & COMFORTABLE HANDLES: The Jump rope for men is design with 2.8 meter long of the rope, it can be adjusted quickly according to your height, suitable for men women and kids. 2 handles are light and grip shaped on the surface and feel exceptionally comfortable. Do skipping rope together with your family and enjoy a happy exercise time.',149.0000,1,'sport','N7pG5b.jpg',_binary '\æ6\×8\ðƒ·`éª¢?\"'),(_binary 'À0©\ê\Û\ð­x`éª¢?\"','MILTON Express 800 Watt Grill Sandwich Maker | Electric Toaster Griller Sandwich Maker | Non Stick Coating Grill Plates | Power Indicators | 1 Year Warranty | Black','Special Feature	Non Stick Coating\r\nColour	Black\r\nMaterial	Aluminium\r\nBrand	MILTON\r\nProduct Dimensions	22D x 19W x 7H Centimeters\r\nWattage	800.00\r\nItem Weight	1.2 Milligrams\r\nIncluded Components	Griller, Instruction Manual, Warranty card\r\nStyle	Griller\r\nVoltage	230 Volts','âœ… HOT SANDWICHES IN MINUTES â€“ Save your time in the morning and make healthy and perfectly toasted, gourmet pressed sandwiches. You can also quickly cook other meals like omelets and French toast.\r\nâœ…SIMPLE YET POWERFUL & EFFICIENT â€“ Made with durable die cast Aluminium grill plates with a fast-heating element that provides even toasting, this 800Watt sandwich maker comes with power indicator light that will let you know when the unit is on, while the preheat light lets you know when itâ€™s ready to cook.\r\nâœ…HASSLE-FREE CLEANING â€“ The non-stick coating ensures effortless food release without bruising the bread and easier cleanup. Simply wipe with a clean damp cloth once they\'ve cooled.\r\nâœ… SPACE-SAVER â€“ Features a compact and lightweight design making it the perfect option for dorm rooms, small apartments and all sized kitchens. This item will be a great addition to your kitchen countertop and it stands upright for storage taking up minimal cabinet space.\r\nâœ… MAXIMUM SAFETY â€“ The cool-touch locking handle allows heat to dissipate, preventing heating up and ensuring safe operation. Has anti-skid feet to prevent accidents.\r\nâœ… A PERFECT GIFT- Suitable for gifting on multiple occasions.\r\nâœ… STAY-COOL EXTERIOR: The toaster\'s exterior remains cool to the touch, providing safe operation in a busy kitchen.\r\nâœ… WARRANTY- 1 year warranty provided by the manufacturer from the date of purchase.',978.0000,1,'electronics','U9bH8n.jpg',_binary '\æ6\×8\ðƒ·`éª¢?\"'),(_binary '\ífk\Ú`\ð­x`éª¢?\"','Ske Solid Popular Willow Cricket Bat for All Tennis Balls (Natural, Full Size), Wood, Multicolour (Cricket Bat with Tennis Ball and Cover)','Size	Full\r\nSport	Cricket\r\nBrand	SKE\r\nMaterial	Wood\r\nColour	Natural','Used to hit a Tennis ball, this cricket bat is expertly crafted using Popular willow to provide long-lasting performance on the pitch.\r\nMade of handcrafted wood, this cricket bat is designed to be used with a tennis cricket ball only (not recommended for leather balls). The handle is reinforced with firmly wound string and a rubber sleeve for increased durability.\r\nThe cricket bat is easy to grip and hold, thanks to a high-quality rubber sleeve. Offering extra comfort when holding the bat, this handle allows for longer practice sessions time and time again.\r\nFor optimal performance, the cricket bat boasts a unique shape which delivers superb pick-up. As such, the bat feels lighter than it actually is, allowing for better control when swinging and hitting.\r\nWeighing in at only 1100 gm, this Cricket Bat is lightweight yet durable. The bat come in a full adult size, making it perfect for club usage or individual practice.',474.0000,1,'sport','Z5oO2g.jpg',_binary '\æ6\×8\ðƒ·`éª¢?\"');
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `order_id` int unsigned DEFAULT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `item_name` longtext,
  `item_price` decimal(20,4) DEFAULT NULL,
  `quantity` int unsigned DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT NULL,
  `category` enum('Home_appliences','electronics','fashion','grocery','toys','sports') DEFAULT NULL,
  `img_name` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `itemid` (`itemid`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (5,8,_binary '\ï\õ\×;\ðƒ·`éª¢?\"','Mysore Sandal Soap,450g (150x3) (Pack Of 3)',190.0000,1,190.00,'grocery','I1bB4r.jpg'),(6,8,_binary 'M˜‰|\×;\ðƒ·`éª¢?\"','Global Grabbers New 25 Centimetre Meditating Sitting Buddha Statue showpiece Idol Home Decor Items for Living Room and Gifts (1, Orange Black)',379.0000,1,379.00,'Home_appliences','V3fM6i.jpg'),(7,9,_binary '+{a3\Û\ð­x`éª¢?\"','Shasmi Girl\'s & Women\'s Solid Color V-Neck A-Line Maxi Dress for Women | New Year Party Outfit | Waist Cinched Puff Sleeve Western | Elegant Casual Wear (Dress 246)',599.0000,1,599.00,'fashion','S6gV4n.jpg');
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `razorpay_orderid` varchar(100) NOT NULL,
  `razorpay_paymentid` varchar(100) NOT NULL,
  `user` binary(16) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `delivery` decimal(10,2) DEFAULT NULL,
  `tax` decimal(10,2) DEFAULT NULL,
  `grand_total` decimal(10,2) DEFAULT NULL,
  `status` varchar(30) DEFAULT 'paid',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user` (`user`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user`) REFERENCES `userdata` (`userid`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (8,'order_Rrq0h4BMsgzYYh','pay_Rrq0tZtAZNKtN0',_binary 'dwý\Ê\Ös\ðŠz`éª¢?\"',569.00,40.00,28.45,637.45,'paid','2025-12-15 14:59:08'),(9,'order_RsbxaLRqI2DMZQ','pay_Rsbxvr0OGo3hrd',_binary 'dwý\Ê\Ös\ðŠz`éª¢?\"',599.00,40.00,29.95,668.95,'paid','2025-12-17 13:53:42');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userdata`
--

DROP TABLE IF EXISTS `userdata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userdata` (
  `userid` binary(16) NOT NULL,
  `username` varchar(50) NOT NULL,
  `useremail` varchar(50) NOT NULL,
  `userphone_no` varchar(20) NOT NULL,
  `usergender` enum('Male','Female','Other') DEFAULT NULL,
  `useraddress` text,
  `userpassword` varbinary(255) NOT NULL,
  PRIMARY KEY (`userid`),
  UNIQUE KEY `useremail` (`useremail`),
  UNIQUE KEY `userphone_no` (`userphone_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userdata`
--

LOCK TABLES `userdata` WRITE;
/*!40000 ALTER TABLE `userdata` DISABLE KEYS */;
INSERT INTO `userdata` VALUES (_binary 'Ù¨\ß\Ök\ðž>\0ÿFºˆ§','Neelima','kollineelima889@gmail.com','07013693599','Female','Enikepadu',_binary '$2b$12$zKd5/V8Y8OgIErHc4jj0h.VicEMolStVbdD7Q55xXl4Df2ts9e53K'),(_binary 'Kj©\Ïa\ðž>\0ÿFºˆ§','Munakala','munakalauma73@gmail.com','9505557679','Female','Enikepadu',_binary 'POI@12345'),(_binary 'dwý\Ê\Ös\ðŠz`éª¢?\"','Jampana Vijayakumari','vijayajampana145@gmail.com','9949123249','Female','Ramalingeswara Nagar, Vijayawada',_binary '$2b$12$44cbr8g.yfQ52BSkDN0Vbu7eEuktwPBFqT.umXYQW1p0/N6gF9gUK');
/*!40000 ALTER TABLE `userdata` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-17 14:48:14
