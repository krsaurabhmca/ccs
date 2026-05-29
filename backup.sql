DROP TABLE account_head;

CREATE TABLE `account_head` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `account_type` varchar(255) DEFAULT NULL,
  `account_name` varchar(255) DEFAULT NULL,
  `status` varchar(25) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `updated_by` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=98 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO account_head VALUES("95","","","AUTO","2022-07-08 07:43:17","0","2022-07-08 07:43:17","");
INSERT INTO account_head VALUES("96","","","AUTO","2022-07-11 20:22:12","19","2022-07-11 20:22:12","");
INSERT INTO account_head VALUES("97","","","AUTO","2023-12-25 04:01:28","26","2023-12-24 14:31:28","");



DROP TABLE account_txn;

CREATE TABLE `account_txn` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `account_id` int(11) DEFAULT NULL,
  `txn_date` date NOT NULL,
  `txn_type` varchar(25) DEFAULT NULL,
  `txn_by` varchar(255) DEFAULT NULL,
  `txn_amount` float(12,2) NOT NULL DEFAULT 0.00,
  `txn_mode` varchar(255) NOT NULL DEFAULT 'CASH',
  `txn_remarks` varchar(255) DEFAULT NULL,
  `status` varchar(25) NOT NULL DEFAULT 'ACTIVE',
  `created_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `cancel_at` timestamp NULL DEFAULT current_timestamp(),
  `cancel_by` int(11) DEFAULT NULL,
  `cancel_remarks` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci COMMENT='Contain Account expense Details';




DROP TABLE admin_txn;

CREATE TABLE `admin_txn` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `account_id` int(11) DEFAULT NULL,
  `account_name` varchar(255) DEFAULT NULL,
  `txn_date` date NOT NULL,
  `txn_type` varchar(25) DEFAULT NULL,
  `txn_amount` float(12,2) NOT NULL DEFAULT 0.00,
  `txn_mode` varchar(255) NOT NULL DEFAULT 'CASH',
  `txn_remarks` varchar(255) DEFAULT NULL,
  `status` varchar(25) NOT NULL DEFAULT 'ACTIVE',
  `created_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `cancel_at` timestamp NULL DEFAULT current_timestamp(),
  `cancel_by` int(11) DEFAULT NULL,
  `cancel_remarks` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci COMMENT='Contain Account expense Details';




DROP TABLE admit_card;

CREATE TABLE `admit_card` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `student_class` varchar(25) DEFAULT NULL,
  `exam_date` date DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `timing` varchar(255) DEFAULT NULL,
  `status` varchar(25) NOT NULL DEFAULT 'ACTIVE',
  `exam_name` varchar(255) DEFAULT NULL,
  `instruction` varchar(1000) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `updated_by` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `student_class` (`student_class`,`subject`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;




DROP TABLE allow_user;

CREATE TABLE `allow_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `table_name` varchar(255) NOT NULL,
  `can_view` char(5) NOT NULL DEFAULT 'YES',
  `can_add` char(5) NOT NULL DEFAULT 'NO',
  `can_edit` char(5) NOT NULL DEFAULT 'NO',
  `can_delete` char(5) NOT NULL DEFAULT 'NO',
  `in_menu` char(5) NOT NULL DEFAULT 'NO',
  `status` varchar(25) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `updated_by` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;




DROP TABLE book_cat;

CREATE TABLE `book_cat` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `cat_name` varchar(255) DEFAULT NULL,
  `status` varchar(25) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `updated_by` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO book_cat VALUES("1","","AUTO","2022-02-12 15:33:23","0","2022-02-12 15:33:23","");
INSERT INTO book_cat VALUES("2","","AUTO","2022-02-13 09:03:52","19","2022-02-13 09:03:52","");
INSERT INTO book_cat VALUES("3","","AUTO","2022-03-28 18:11:55","22","2022-03-28 18:11:55","");
INSERT INTO book_cat VALUES("4","","AUTO","2022-04-07 23:12:13","2","2022-04-07 23:12:13","");



DROP TABLE book_list;

CREATE TABLE `book_list` (
  `id` int(11) NOT NULL,
  `accession_no` int(20) NOT NULL,
  `book_name` varchar(255) DEFAULT NULL,
  `isbn_no` varchar(255) NOT NULL,
  `edition` varchar(25) DEFAULT NULL,
  `publish_year` varchar(25) DEFAULT NULL,
  `author_name` varchar(255) DEFAULT NULL,
  `publisher_name` varchar(255) DEFAULT NULL,
  `pub_id` int(11) DEFAULT NULL,
  `book_no` varchar(255) DEFAULT NULL,
  `book_price` varchar(25) DEFAULT NULL,
  `category` varchar(25) DEFAULT NULL,
  `cat_id` int(11) DEFAULT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_by` int(11) NOT NULL,
  `created_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `status` varchar(25) NOT NULL DEFAULT 'ACTIVE'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;




DROP TABLE book_pub;

CREATE TABLE `book_pub` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `pub_name` varchar(255) DEFAULT NULL,
  `status` varchar(25) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `updated_by` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO book_pub VALUES("1","","AUTO","2022-03-28 18:11:44","22","2022-03-28 18:11:44","");



DROP TABLE book_txn;

CREATE TABLE `book_txn` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `student_id` int(11) NOT NULL,
  `book_id` int(11) NOT NULL,
  `issue_date` date NOT NULL,
  `valid_till` date DEFAULT NULL,
  `return_date` date DEFAULT NULL,
  `book_fee` float(12,2) DEFAULT NULL,
  `book_fine` float(12,2) DEFAULT NULL,
  `fine_date` date DEFAULT NULL,
  `issue_by` int(11) DEFAULT NULL,
  `status` varchar(25) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `updated_by` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;




DROP TABLE co_scholastic;

CREATE TABLE `co_scholastic` (
  `id` int(11) NOT NULL DEFAULT 0,
  `student_id` int(11) NOT NULL,
  `session_year` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `exam_name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `student_admission` int(11) NOT NULL,
  `work_education` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `art_craft_education` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `health_physical_education` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `moral` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `discipline` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` int(11) NOT NULL,
  `status` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT 'ACTIVE',
  `english` varchar(255) DEFAULT NULL,
  `gk` varchar(255) DEFAULT NULL,
  `pk` varchar(255) DEFAULT NULL,
  `ghhjh` varchar(255) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;




DROP TABLE district;

CREATE TABLE `district` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `code` varchar(5) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `name` varchar(31) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `state_code` varchar(2) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` varchar(255) NOT NULL DEFAULT 'ACTIVE',
  `created_by` int(11) NOT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=697 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO district VALUES("1","ANNIC","Nicobar","AN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("2","ANNOR","North and Middle Andaman","AN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("3","ANSOU","South Andaman","AN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("4","APANA","Anantapur","AP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("5","APCHI","Chittoor","AP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("6","APEAS","East Godavari","AP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("7","APGUN","Guntur","AP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("8","APKAD","YSR District  Kadapa Cuddapah","AP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("9","APKRI","Krishna","AP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("10","APKUR","Kurnool","AP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("11","APNEL","Sri Potti Sriramulu Nellore","AP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("12","APPRA","Prakasam","AP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("13","APSRI","Srikakulam","AP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("14","APVIS","Visakhapatnam","AP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("15","APVIZ","Vizianagaram","AP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("16","APWES","West Godavari","AP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("17","ARANJ","Anjaw","AR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("18","ARCHA","Changlang","AR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("19","ARDIB","Dibang Valley","AR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("20","AREAK","East Kameng","AR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("21","AREAS","East Siang","AR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("22","ARKUR","Kurung Kumey","AR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("23","ARLDV","Lower Dibang Valley","AR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("24","ARLOH","Lohit","AR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("25","ARLON","Longding","AR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("26","ARLOS","Lower Subansiri","AR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("27","ARPAP","Papum Pare","AR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("28","ARTAW","Tawang","AR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("29","ARTIR","Tirap","AR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("30","ARUPS","Upper Siang","AR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("31","ARUSU","Upper Subansiri","AR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("32","ARWEK","West Kameng","AR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("33","ARWES","West Siang","AR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("34","ASBAK","Baksa","AS","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("35","ASBAR","Barpeta","AS","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("36","ASBON","Bongaigaon","AS","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("37","ASCAC","Cachar","AS","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("38","ASCHI","Chirang","AS","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("39","ASDAR","Darrang","AS","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("40","ASDHE","Dhemaji","AS","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("41","ASDHU","Dhubri","AS","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("42","ASDIB","Dibrugarh","AS","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("43","ASGOA","Goalpara","AS","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("44","ASGOL","Golaghat","AS","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("45","ASHAI","Hailakandi","AS","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("46","ASJOR","Jorhat","AS","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("47","ASKAA","Karbi Anglong","AS","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("48","ASKAM","Kamrup","AS","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("49","ASKAN","Kamrup Metropolitan","AS","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("50","ASKAR","Karimganj","AS","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("51","ASKOK","Kokrajhar","AS","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("52","ASLAK","Lakhimpur","AS","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("53","ASMOR","Morigaon","AS","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("54","ASNAG","Nagaon","AS","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("55","ASNAL","Nalbari","AS","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("56","ASNOR","Dima Hasao (North Cachar Hills)","AS","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("57","ASSIV","Sivasagar","AS","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("58","ASSON","Sonitpur","AS","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("59","ASTIN","Tinsukia","AS","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("60","ASUDA","Udalguri","AS","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("61","BRARA","Araria","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("62","BRARW","Arwal","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("63","BRAUR","Aurangabad","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("64","BRBAN","Banka","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("65","BRBEG","Begusarai","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("66","BRBHA","Bhagalpur","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("67","BRBHO","Bhojpur","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("68","BRBUX","Buxar","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("69","BRDAR","Darbhanga","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("70","BREAC","East Champaran","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("71","BRGAY","Gaya","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("72","BRGOP","Gopalganj","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("73","BRJAM","Jamui","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("74","BRJEH","Jehanabad","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("75","BRKAI","Kaimur (Bhabua)","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("76","BRKAT","Katihar","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("77","BRKHA","Khagaria","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("78","BRKIS","Kishanganj","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("79","BRLAK","Lakhisarai","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("80","BRMAB","Madhubani","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("81","BRMAP","Madhepura","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("82","BRMUN","Munger","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("83","BRMUZ","Muzaffarpur","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("84","BRNAL","Nalanda","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("85","BRNAW","Nawada","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("86","BRPAT","Patna","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("87","BRPUR","Purnea","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("88","BRROH","Rohtas","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("89","BRSAH","Saharsa","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("90","BRSAM","Samastipur","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("91","BRSAR","Saran","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("92","BRSHE","Sheohar","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("93","BRSHP","Sheikhpura","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("94","BRSIT","Sitamarhi","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("95","BRSIW","Siwan","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("96","BRSUP","Supaul","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("97","BRVAI","Vaishali","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("98","BRWES","West Champaran","BR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("99","CHCHA","Chandigarh","CH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("100","CTBAB","Baloda Bazar","CT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("101","CTBAL","Balod","CT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("102","CTBAP","Balrampur","CT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("103","CTBAS","Bastar","CT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("104","CTBEM","Bemetara","CT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("105","CTBIJ","Bijapur","CT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("106","CTBIL","Bilaspur","CT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("107","CTDHA","Dhamtari","CT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("108","CTDUR","Durg","CT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("109","CTGAR","Gariaband","CT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("110","CTJAN","Janjgir-Champa","CT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("111","CTJAS","Jashpur","CT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("112","CTKAB","Kabirdham-Kawardha","CT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("113","CTKOB","Korba","CT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("114","CTKOE","Korea","CT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("115","CTKON","Kondagaon","CT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("116","CTMAH","Mahasamund","CT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("117","CTMUN","Mungeli","CT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("118","CTNAR","Narayanpur","CT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("119","CTNOR","North Bastar-Kanker","CT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("120","CTRAG","Raigarh","CT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("121","CTRAI","Raipur","CT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("122","CTRAJ","Rajnandgaon","CT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("123","CTSOU","Dantewada (South Bastar)","CT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("124","CTSUG","Surguja","CT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("125","CTSUJ","Surajpur","CT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("126","CTSUK","Sukma","CT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("127","DNDNH","Dadra & Nagar Haveli","DN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("128","DDDAM","Daman","DD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("129","DDDIU","Diu","DD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("130","DLCEN","Central Delhi","DL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("131","DLEAS","East Delhi","DL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("132","DLNED","North East Delhi","DL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("133","DLNEW","New Delhi","DL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("134","DLNRD","North Delhi","DL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("135","DLNWD","North West Delhi","DL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("136","DLSED","South East Delhi","DL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("137","DLSHA","Shahdara","DL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("138","DLSOD","South Delhi","DL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("139","DLSWD","South West Delhi","DL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("140","DLWED","West Delhi","DL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("141","GANRG","North Goa","GA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("142","GASUG","South Goa","GA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("143","GJAHM","Ahmedabad","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("144","GJAMR","Amreli","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("145","GJANA","Anand","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("146","GJARA","Aravalli","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("147","GJBAN","Banaskantha","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("148","GJBHA","Bhavnagar","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("149","GJBHR","Bharuch","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("150","GJBOT","Botad","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("151","GJCHH","Chhota Udepur","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("152","GJDAH","Dahod","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("153","GJDAN","Dangs","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("154","GJDEV","Devbhoomi Dwarka","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("155","GJGAN","Gandhinagar","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("156","GJGIR","Gir Somnath","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("157","GJJAM","Jamnagar","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("158","GJJUN","Junagadh","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("159","GJKAC","Kachchh","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("160","GJKHE","Kheda","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("161","GJMAH","Mahisagar","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("162","GJMEH","Mehsana","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("163","GJMOR","Morbi","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("164","GJNAR","Narmada","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("165","GJNAV","Navsari","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("166","GJPAN","Panchmahals","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("167","GJPAT","Patan","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("168","GJPOR","Porbandar","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("169","GJRAJ","Rajkot","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("170","GJSAB","Sabarkantha","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("171","GJSUN","Surendranagar","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("172","GJSUT","Surat","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("173","GJTAP","Tapi","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("174","GJVAD","Vadodara","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("175","GJVAL","Valsad","GJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("176","HRAMB","Ambala","HR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("177","HRBHI","Bhiwani","HR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("178","HRFAR","Faridabad","HR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("179","HRFAT","Fatehabad","HR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("180","HRGUR","Gurgaon","HR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("181","HRHIS","Hisar","HR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("182","HRJHA","Jhajjar","HR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("183","HRJIN","Jind","HR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("184","HRKAI","Kaithal","HR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("185","HRKAR","Karnal","HR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("186","HRKUR","Kurukshetra","HR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("187","HRMAH","Mahendragarh","HR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("188","HRMEW","Mewat","HR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("189","HRPAK","Panchkula","HR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("190","HRPAL","Palwal","HR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("191","HRPAP","Panipat","HR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("192","HRREW","Rewari","HR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("193","HRROH","Rohtak","HR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("194","HRSIR","Sirsa","HR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("195","HRSON","Sonipat","HR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("196","HRYAM","Yamunanagar","HR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("197","HPBIL","Bilaspur","HP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("198","HPCHA","Chamba","HP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("199","HPHAM","Hamirpur","HP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("200","HPKAN","Kangra","HP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("201","HPKIN","Kinnaur","HP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("202","HPKUL","Kullu","HP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("203","HPLAH","Lahaul & Spiti","HP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("204","HPMAN","Mandi","HP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("205","HPSHI","Shimla","HP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("206","HPSIR","Sirmaur","HP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("207","HPSOL","Solan","HP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("208","HPUNA","Una","HP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("209","JKANA","Anantnag","JK","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("210","JKBAN","Bandipore","JK","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("211","JKBAR","Baramulla","JK","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("212","JKBUD","Budgam","JK","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("213","JKDOD","Doda","JK","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("214","JKGAN","Ganderbal","JK","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("215","JKJAM","Jammu","JK","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("216","JKKAR","Kargil","JK","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("217","JKKAT","Kathua","JK","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("218","JKKIS","Kishtwar","JK","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("219","JKKUL","Kulgam","JK","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("220","JKKUP","Kupwara","JK","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("221","JKLEH","Leh","JK","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("222","JKPOO","Poonch","JK","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("223","JKPUL","Pulwama","JK","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("224","JKRAJ","Rajouri","JK","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("225","JKRAM","Ramban","JK","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("226","JKREA","Reasi","JK","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("227","JKSAM","Samba","JK","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("228","JKSHO","Shopian","JK","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("229","JKSRI","Srinagar","JK","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("230","JKUDH","Udhampur","JK","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("231","JHBOK","Bokaro","JH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("232","JHCHA","Chatra","JH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("233","JHDEO","Deoghar","JH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("234","JHDHA","Dhanbad","JH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("235","JHDUM","Dumka","JH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("236","JHEAS","East Singhbhum","JH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("237","JHGAR","Garhwa","JH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("238","JHGIR","Giridih","JH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("239","JHGOD","Godda","JH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("240","JHGUM","Gumla","JH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("241","JHHAZ","Hazaribag","JH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("242","JHJAM","Jamtara","JH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("243","JHKHU","Khunti","JH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("244","JHKOD","Koderma","JH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("245","JHLAT","Latehar","JH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("246","JHLOH","Lohardaga","JH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("247","JHPAK","Pakur","JH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("248","JHPAL","Palamu","JH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("249","JHRAM","Ramgarh","JH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("250","JHRAN","Ranchi","JH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("251","JHSAH","Sahibganj","JH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("252","JHSER","Seraikela-Kharsawan","JH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("253","JHSIM","Simdega","JH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("254","JHWES","West Singhbhum","JH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("255","KABAG","Bagalkot","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("256","KABAL","Ballari (Bellary)","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("257","KABEL","Belagavi (Belgaum)","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("258","KABID","Bidar","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("259","KABNR","Bengaluru (Bangalore) Rural","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("260","KABNU","Bengaluru (Bangalore) Urban","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("261","KACHA","Chamrajanagar","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("262","KACHB","Chikballapur","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("263","KACHI","Chitradurga","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("264","KACHM","Chikkamagaluru (Chikmagalur)","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("265","KADAK","Dakshina Kannada","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("266","KADAV","Davangere","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("267","KADHA","Dharwad","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("268","KAGAD","Gadag","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("269","KAHAS","Hassan","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("270","KAHAV","Haveri","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("271","KAKAL","Kalaburagi (Gulbarga)","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("272","KAKOD","Kodagu","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("273","KAKOL","Kolar","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("274","KAKOP","Koppal","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("275","KAMAN","Mandya","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("276","KAMYS","Mysuru (Mysore)","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("277","KARAI","Raichur","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("278","KARAM","Ramanagara","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("279","KASHI","Shivamogga (Shimoga)","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("280","KATUM","Tumakuru (Tumkur)","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("281","KAUDU","Udupi","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("282","KAUTT","Uttara Kannada","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("283","KAVIJ","Vijayapura (Bijapur)","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("284","KAYAD","Yadgir","KA","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("285","KLALA","Alappuzha","KL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("286","KLERN","Ernakulam","KL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("287","KLIDU","Idukki","KL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("288","KLKAN","Kannur","KL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("289","KLKAS","Kasaragod","KL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("290","KLKOM","Kollam","KL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("291","KLKOT","Kottayam","KL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("292","KLKOZ","Kozhikode","KL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("293","KLMAL","Malappuram","KL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("294","KLPAL","Palakkad","KL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("295","KLPAT","Pathanamthitta","KL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("296","KLTHI","Thiruvananthapuram","KL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("297","KLTHR","Thrissur","KL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("298","KLWAY","Wayanad","KL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("299","LDLAK","Lakshadweep","LD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("300","MPAGA","Agarmalwa","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("301","MPALI","Alirajpur","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("302","MPANU","Anuppur","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("303","MPASH","Ashoknagar","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("304","MPBAL","Balaghat","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("305","MPBAR","Barwani","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("306","MPBET","Betul","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("307","MPBHI","Bhind","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("308","MPBHO","Bhopal","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("309","MPBUR","Burhanpur","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("310","MPCAP","Chhatarpur","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("311","MPCHW","Chhindwara","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("312","MPDAM","Damoh","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("313","MPDAT","Datia","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("314","MPDEW","Dewas","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("315","MPDHA","Dhar","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("316","MPDIN","Dindori","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("317","MPGUN","Guna","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("318","MPGWA","Gwalior","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("319","MPHAR","Harda","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("320","MPHOS","Hoshangabad","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("321","MPIND","Indore","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("322","MPJAB","Jabalpur","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("323","MPJHA","Jhabua","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("324","MPKAT","Katni","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("325","MPKHG","Khargone","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("326","MPKHW","Khandwa","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("327","MPMAD","Mandla","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("328","MPMAS","Mandsaur","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("329","MPMOR","Morena","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("330","MPNAR","Narsinghpur","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("331","MPNEE","Neemuch","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("332","MPPAN","Panna","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("333","MPRAI","Raisen","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("334","MPRAJ","Rajgarh","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("335","MPRAT","Ratlam","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("336","MPREW","Rewa","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("337","MPSAG","Sagar","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("338","MPSAT","Satna","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("339","MPSEH","Sehore","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("340","MPSEO","Seoni","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("341","MPSHD","Shahdol","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("342","MPSHE","Sheopur","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("343","MPSHI","Shivpuri","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("344","MPSHJ","Shajapur","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("345","MPSID","Sidhi","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("346","MPSIN","Singrauli","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("347","MPTIK","Tikamgarh","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("348","MPUJJ","Ujjain","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("349","MPUMA","Umaria","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("350","MPVID","Vidisha","MP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("351","MHAHM","Ahmednagar","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("352","MHAKO","Akola","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("353","MHAMR","Amravati","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("354","MHAUR","Aurangabad","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("355","MHBEE","Beed","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("356","MHBHA","Bhandara","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("357","MHBUL","Buldhana","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("358","MHCHA","Chandrapur","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("359","MHDHU","Dhule","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("360","MHGAD","Gadchiroli","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("361","MHGON","Gondia","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("362","MHHIN","Hingoli","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("363","MHJAL","Jalna","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("364","MHJLG","Jalgaon","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("365","MHKOL","Kolhapur","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("366","MHLAT","Latur","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("367","MHMSU","Mumbai Suburban","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("368","MHMUC","Mumbai City","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("369","MHNAG","Nagpur","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("370","MHNAN","Nandurbar","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("371","MHNAS","Nashik","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("372","MHNND","Nanded","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("373","MHOSM","Osmanabad","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("374","MHPAL","Palghar","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("375","MHPAR","Parbhani","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("376","MHPUN","Pune","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("377","MHRAI","Raigad","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("378","MHRAT","Ratnagiri","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("379","MHSAN","Sangli","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("380","MHSAT","Satara","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("381","MHSIN","Sindhudurg","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("382","MHSOL","Solapur","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("383","MHTHA","Thane","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("384","MHWAR","Wardha","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("385","MHWAS","Washim","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("386","MHYAV","Yavatmal","MH","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("387","MNBIS","Bishnupur","MN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("388","MNCHA","Chandel","MN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("389","MNCHU","Churachandpur","MN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("390","MNIME","Imphal East","MN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("391","MNIMW","Imphal West","MN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("392","MNSEN","Senapati","MN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("393","MNTAM","Tamenglong","MN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("394","MNTHO","Thoubal","MN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("395","MNUKH","Ukhrul","MN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("396","MLEGH","East Garo Hills","ML","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("397","MLEJH","East Jaintia Hills","ML","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("398","MLEKH","East Khasi Hills","ML","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("399","MLNGH","North Garo Hills","ML","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("400","MLRIB","Ri Bhoi","ML","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("401","MLSGH","South Garo Hills","ML","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("402","MLSWG","South West Garo Hills","ML","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("403","MLSWK","South West Khasi Hills","ML","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("404","MLWGH","West Garo Hills","ML","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("405","MLWJH","West Jaintia Hills","ML","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("406","MLWKH","West Khasi Hills","ML","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("407","MZAIZ","Aizawl","MZ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("408","MZCHA","Champhai","MZ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("409","MZKOL","Kolasib","MZ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("410","MZLAW","Lawngtlai","MZ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("411","MZLUN","Lunglei","MZ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("412","MZMAM","Mamit","MZ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("413","MZSAI","Saiha","MZ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("414","MZSER","Serchhip","MZ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("415","NLDIM","Dimapur","NL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("416","NLKIP","Kiphire","NL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("417","NLKOH","Kohima","NL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("418","NLLON","Longleng","NL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("419","NLMOK","Mokokchung","NL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("420","NLMON","Mon","NL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("421","NLPER","Peren","NL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("422","NLPHE","Phek","NL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("423","NLTUE","Tuensang","NL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("424","NLWOK","Wokha","NL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("425","NLZUN","Zunheboto","NL","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("426","ODANG","Angul","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("427","ODBAR","Bargarh","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("428","ODBHA","Bhadrak","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("429","ODBLG","Balangir","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("430","ODBLS","Balasore","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("431","ODBOU","Boudh","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("432","ODCUT","Cuttack","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("433","ODDEO","Deogarh","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("434","ODDHE","Dhenkanal","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("435","ODGAJ","Gajapati","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("436","ODGAN","Ganjam","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("437","ODJAG","Jagatsinghapur","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("438","ODJAJ","Jajpur","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("439","ODJHA","Jharsuguda","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("440","ODKAL","Kalahandi","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("441","ODKAN","Kandhamal","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("442","ODKEN","Kendujhar","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("443","ODKHO","Khordha","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("444","ODKNP","Kendrapara","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("445","ODKOR","Koraput","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("446","ODMAL","Malkangiri","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("447","ODMAY","Mayurbhanj","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("448","ODNAB","Nabarangpur","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("449","ODNAY","Nayagarh","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("450","ODNUA","Nuapada","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("451","ODPUR","Puri","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("452","ODRAY","Rayagada","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("453","ODSAM","Sonepur","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("454","ODSLP","Sambalpur","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("455","ODSUN","Sundargarh","OD","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("456","PYKAR","Karaikal","PY","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("457","PYMAH","Mahe","PY","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("458","PYPON","Pondicherry","PY","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("459","PYYAN","Yanam","PY","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("460","PBAMR","Amritsar","PB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("461","PBBAR","Barnala","PB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("462","PBBAT","Bathinda","PB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("463","PBFAR","Faridkot","PB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("464","PBFAT","Fatehgarh Sahib","PB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("465","PBFAZ","Fazilka","PB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("466","PBFER","Ferozepur","PB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("467","PBGUR","Gurdaspur","PB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("468","PBHOS","Hoshiarpur","PB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("469","PBJAL","Jalandhar","PB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("470","PBKAP","Kapurthala","PB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("471","PBLUD","Ludhiana","PB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("472","PBMAN","Mansa","PB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("473","PBMOG","Moga","PB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("474","PBMUK","Muktsar","PB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("475","PBNAW","Nawanshahr","PB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("476","PBPAT","Patiala","PB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("477","PBPTK","Pathankot","PB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("478","PBRUP","Rupnagar","PB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("479","PBSAN","Sangrur","PB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("480","PBSAS","SAS Nagar","PB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("481","PBTAR","Tarn Taran","PB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("482","RJAJM","Ajmer","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("483","RJALW","Alwar","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("484","RJBAN","Banswara","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("485","RJBAR","Barmer","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("486","RJBHA","Bharatpur","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("487","RJBHI","Bhilwara","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("488","RJBIK","Bikaner","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("489","RJBRN","Baran","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("490","RJBUN","Bundi","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("491","RJCHI","Chittorgarh","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("492","RJCHU","Churu","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("493","RJDAU","Dausa","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("494","RJDHO","Dholpur","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("495","RJDUN","Dungarpur","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("496","RJHAN","Hanumangarh","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("497","RJJAL","Jalore","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("498","RJJHA","Jhalawar","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("499","RJJHU","Jhunjhunu","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("500","RJJIP","Jaipur","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("501","RJJIS","Jaisalmer","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("502","RJJOD","Jodhpur","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("503","RJKAR","Karauli","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("504","RJKOT","Kota","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("505","RJNAG","Nagaur","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("506","RJPAL","Pali","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("507","RJPRA","Pratapgarh","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("508","RJRAJ","Rajsamand","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("509","RJSAW","Sawai Madhopur","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("510","RJSIK","Sikar","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("511","RJSIR","Sirohi","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("512","RJSRI","Sri Ganganagar","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("513","RJTON","Tonk","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("514","RJUDA","Udaipur","RJ","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("515","SKEAS","East Sikkim","SK","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("516","SKNOS","North Sikkim","SK","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("517","SKSOS","South Sikkim","SK","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("518","SKWES","West Sikkim","SK","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("519","TNARI","Ariyalur","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("520","TNCHE","Chennai","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("521","TNCOI","Coimbatore","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("522","TNCUD","Cuddalore","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("523","TNDHA","Dharmapuri","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("524","TNDIN","Dindigul","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("525","TNERO","Erode","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("526","TNKAR","Karur","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("527","TNKNK","Kanyakumari","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("528","TNKNP","Kanchipuram","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("529","TNKRI","Krishnagiri","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("530","TNMAD","Madurai","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("531","TNNAG","Nagapattinam","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("532","TNNAM","Namakkal","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("533","TNNIL","Nilgiris","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("534","TNPER","Perambalur","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("535","TNPUD","Pudukkottai","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("536","TNRAM","Ramanathapuram","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("537","TNSAL","Salem","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("538","TNSIV","Sivaganga","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("539","TNTHA","Thanjavur","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("540","TNTHE","Theni","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("541","TNTHO","Thoothukudi","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("542","TNTIM","Tiruvannamalai","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("543","TNTIR","Tiruppur","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("544","TNTIV","Tiruvarur","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("545","TNTRL","Tirunelveli","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("546","TNTRP","Tiruchirappalli","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("547","TNTVL","Tiruvallur","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("548","TNVEL","Vellore","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("549","TNVIL","Viluppuram","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("550","TNVIR","Virudhunagar","TN","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("551","TGADI","Adilabad","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("552","TGBAD","Badradri","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("553","TGHYD","Hyderabad","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("554","TGJAG","Jagitial","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("555","TGJAN","Jangoan","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("556","TGJAY","Jayashankar","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("557","TGJOG","Jogulamba","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("558","TGKAM","Kamareddy","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("559","TGKAR","Karimnagar","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("560","TGKHA","Khammam","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("561","TGKOM","Komaram Bheem","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("562","TGMAB","Mahabubanad","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("563","TGMAH","Mahabubnagar","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("564","TGMAN","Mancherial","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("565","TGMDM","Medchal - Malkajgiri","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("566","TGMED","Medak","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("567","TGNAG","Nagarkurnool","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("568","TGNAL","Nalgonda","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("569","TGNIR","Nirmal","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("570","TGNIZ","Nizamabad","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("571","TGPED","Peddapalli","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("572","TGRAJ","Rajanna","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("573","TGRAN","Ranga Reddy","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("574","TGSAN","Sangareddy","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("575","TGSID","Siddipet","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("576","TGSUR","Suryapet","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("577","TGVIK","Vikarabad","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("578","TGWAN","Wanaparthy","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("579","TGWRR","Warangal Rural","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("580","TGWRU","Warangal Urban","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("581","TGYAD","Yadadri","TG","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("582","TRDHA","Dhalai","TR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("583","TRGOM","Gomati","TR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("584","TRKHO","Khowai","TR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("585","TRNOR","North Tripura","TR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("586","TRSEP","Sepahijala","TR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("587","TRSOU","South Tripura","TR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("588","TRUNA","Unakoti","TR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("589","TRWES","West Tripura","TR","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("590","UPAGR","Agra","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("591","UPALI","Aligarh","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("592","UPALL","Allahabad","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("593","UPAMB","Ambedkar Nagar","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("594","UPAME","Amethi","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("595","UPAMR","Amroha","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("596","UPAUR","Auraiya","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("597","UPAZA","Azamgarh","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("598","UPBAB","Barabanki","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("599","UPBAG","Baghpat","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("600","UPBAH","Bahraich","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("601","UPBAL","Balrampur","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("602","UPBAN","Banda","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("603","UPBAR","Bareilly","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("604","UPBAS","Basti","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("605","UPBIJ","Bijnor","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("606","UPBLL","Ballia","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("607","UPBUD","Budaun","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("608","UPBUL","Bulandshahar","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("609","UPCHA","Chandauli","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("610","UPCHI","Chitrakoot","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("611","UPDEO","Deoria","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("612","UPETH","Etah","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("613","UPETW","Etawah","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("614","UPFAI","Faizabad","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("615","UPFAR","Farrukhabad","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("616","UPFAT","Fatehpur","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("617","UPFIR","Firozabad","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("618","UPGAU","Gautam Buddha Nagar","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("619","UPGON","Gonda","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("620","UPGOR","Gorakhpur","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("621","UPGZB","Ghaziabad","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("622","UPGZP","Ghazipur","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("623","UPHAM","Hamirpur","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("624","UPHAP","Hapur","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("625","UPHAR","Hardoi","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("626","UPHAT","Hathras","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("627","UPJAL","Jalaun","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("628","UPJAU","Jaunpur","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("629","UPJHA","Jhansi","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("630","UPKAU","Kaushambi","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("631","UPKMN","Kanshiramnagar","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("632","UPKND","Kanpur Dehat","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("633","UPKNJ","Kannauj","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("634","UPKNN","Kanpur Nagar","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("635","UPKUS","Kushinagar","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("636","UPLAK","Lakhimpur","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("637","UPLAL","Lalitpur","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("638","UPLUC","Lucknow","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("639","UPMAH","Mahoba","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("640","UPMAI","Mainpuri","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("641","UPMAT","Mathura","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("642","UPMAU","Mau","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("643","UPMEE","Meerut","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("644","UPMHJ","Maharajganj","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("645","UPMIR","Mirzapur","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("646","UPMOR","Moradabad","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("647","UPMUZ","Muzaffarnagar","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("648","UPPIL","Pilibhit","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("649","UPPRA","Pratapgarh","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("650","UPRAE","RaeBareli","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("651","UPRAM","Rampur","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("652","UPSAH","Saharanpur","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("653","UPSAM","Sambhal","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("654","UPSHJ","Shahjahanpur","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("655","UPSHM","Shamali","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("656","UPSHR","Shravasti","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("657","UPSID","Siddharth Nagar","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("658","UPSIT","Sitapur","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("659","UPSKN","Sant Kabir Nagar","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("660","UPSON","Sonbhadra","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("661","UPSRN","Sant Ravidas Nagar","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("662","UPSUL","Sultanpur","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("663","UPUNN","Unnao","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("664","UPVAR","Varanasi","UP","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("665","UTALM","Almora","UT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("666","UTBAG","Bageshwar","UT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("667","UTCHA","Champawat","UT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("668","UTCHM","Chamoli","UT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("669","UTDEH","Dehradun","UT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("670","UTHAR","Haridwar","UT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("671","UTNAI","Nainital","UT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("672","UTPAU","Pauri Garhwal","UT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("673","UTPIT","Pithoragarh","UT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("674","UTRUD","Rudraprayag","UT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("675","UTTEH","Tehri Garhwal","UT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("676","UTUDH","Udham Singh Nagar","UT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("677","UTUTT","Uttarkashi","UT","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("678","WBBAN","Bankura","WB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("679","WBBAR","Bardhaman","WB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("680","WBBIR","Birbhum","WB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("681","WBCOO","Cooch Behar","WB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("682","WBDAR","Darjeeling","WB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("683","WBEAS","East Medinipur","WB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("684","WBHOO","Hooghly","WB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("685","WBHOW","Howrah","WB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("686","WBJAL","Jalpaiguri","WB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("687","WBKOL","Kolkata","WB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("688","WBMAL","Malda","WB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("689","WBMUR","Murshidabad","WB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("690","WBNAD","Nadia","WB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("691","WBNRD","North Dinajpur","WB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("692","WBNRP","North 24 Parganas","WB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("693","WBPUR","Purulia","WB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("694","WBSUD","South Dinajpur","WB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("695","WBSUP","South 24 Parganas","WB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");
INSERT INTO district VALUES("696","WBWEM","West Medinipur","WB","2018-10-14 09:44:25","ACTIVE","0","","2021-09-19 09:22:38");



DROP TABLE employee;

CREATE TABLE `employee` (
  `id` int(4) NOT NULL AUTO_INCREMENT,
  `e_adhar` varchar(12) DEFAULT NULL,
  `e_name` varchar(20) DEFAULT NULL,
  `e_sex` varchar(1) DEFAULT NULL,
  `e_dob` varchar(10) DEFAULT NULL,
  `e_category` varchar(3) DEFAULT NULL,
  `e_designation` varchar(14) DEFAULT NULL,
  `e_qualification` varchar(20) DEFAULT NULL,
  `e_professional` varchar(11) DEFAULT NULL,
  `e_subject` varchar(21) DEFAULT NULL,
  `e_additional` varchar(21) DEFAULT NULL,
  `e_math_sc` varchar(10) DEFAULT NULL,
  `e_english` varchar(10) DEFAULT NULL,
  `e_social_st` varchar(6) DEFAULT NULL,
  `e_mobile` varchar(22) DEFAULT NULL,
  `e_email` varchar(30) DEFAULT NULL,
  `e_address` varchar(118) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_by` int(11) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'ACTIVE',
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;




DROP TABLE enquiry;

CREATE TABLE `enquiry` (
  `id` int(11) NOT NULL,
  `student_name` varchar(255) NOT NULL,
  `app_no` varchar(25) DEFAULT NULL,
  `student_class` varchar(255) NOT NULL,
  `date_of_birth` date NOT NULL,
  `student_sex` varchar(10) NOT NULL,
  `student_address` varchar(255) NOT NULL,
  `student_mobile` varchar(10) NOT NULL,
  `form_fee` float(12,2) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'AUTO',
  `remarks` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_by` int(11) NOT NULL,
  `student_father` varchar(255) NOT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO enquiry VALUES("0","","","","0000-00-00","","","","0.00","AUTO","","2022-04-10 06:54:04","22","","","2022-04-10 06:54:04");
INSERT INTO enquiry VALUES("1","","","","0000-00-00","","","","0.00","AUTO","","2022-02-10 12:39:03","2","","","2022-02-10 12:39:03");



DROP TABLE event_log;

CREATE TABLE `event_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `event_name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `event_on` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `event_date` date NOT NULL,
  `event_desc` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `created_by` int(11) NOT NULL,
  `status` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT 'UNSEEN',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;




DROP TABLE exam;

CREATE TABLE `exam` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `exam_name` varchar(255) CHARACTER SET latin1 COLLATE latin1_general_ci DEFAULT NULL,
  `session_year` varchar(255) CHARACTER SET latin1 COLLATE latin1_general_ci DEFAULT NULL,
  `student_id` int(11) DEFAULT NULL,
  `student_admission` varchar(255) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `status` varchar(255) CHARACTER SET latin1 COLLATE latin1_general_ci DEFAULT NULL,
  `total` int(11) DEFAULT NULL,
  `percentile` float(5,1) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `hindi_pt` float(6,2) DEFAULT 0.00,
  `hindi_nb` float(6,2) DEFAULT 0.00,
  `hindi_se` float(6,2) DEFAULT 0.00,
  `hindi_mo` float(6,2) DEFAULT 0.00,
  `english_pt` float(6,2) DEFAULT 0.00,
  `english_nb` float(6,2) DEFAULT 0.00,
  `english_se` float(6,2) DEFAULT 0.00,
  `english_mo` float(6,2) DEFAULT 0.00,
  `science_pt` float(6,2) DEFAULT 0.00,
  `science_nb` float(6,2) DEFAULT 0.00,
  `science_se` float(6,2) DEFAULT 0.00,
  `science_mo` float(6,2) DEFAULT 0.00,
  `sst_pt` float(6,2) DEFAULT 0.00,
  `sst_nb` float(6,2) DEFAULT 0.00,
  `sst_se` float(6,2) DEFAULT 0.00,
  `sst_mo` float(6,2) DEFAULT 0.00,
  `sanskrit_or_urdu_pt` float(6,2) DEFAULT 0.00,
  `sanskrit_or_urdu_nb` float(6,2) DEFAULT 0.00,
  `sanskrit_or_urdu_se` float(6,2) DEFAULT 0.00,
  `sanskrit_or_urdu_mo` float(6,2) DEFAULT 0.00,
  `mathematics_pt` float(6,2) DEFAULT 0.00,
  `mathematics_nb` float(6,2) DEFAULT 0.00,
  `mathematics_se` float(6,2) DEFAULT 0.00,
  `mathematics_mo` float(6,2) DEFAULT 0.00,
  `general_knowledge_pt` float(6,2) DEFAULT 0.00,
  `general_knowledge_nb` float(6,2) DEFAULT 0.00,
  `general_knowledge_se` float(6,2) DEFAULT 0.00,
  `general_knowledge_mo` float(6,2) DEFAULT 0.00,
  `information_technology_pt` float(6,2) DEFAULT 0.00,
  `information_technology_nb` float(6,2) DEFAULT 0.00,
  `information_technology_se` float(6,2) DEFAULT 0.00,
  `information_technology_mo` float(6,2) DEFAULT 0.00,
  `e_v_s_pt` float(6,2) DEFAULT 0.00,
  `e_v_s_nb` float(6,2) DEFAULT 0.00,
  `e_v_s_se` float(6,2) DEFAULT 0.00,
  `e_v_s_mo` float(6,2) DEFAULT 0.00,
  `drawing_pt` float(6,2) DEFAULT 0.00,
  `drawing_nb` float(6,2) DEFAULT 0.00,
  `drawing_se` float(6,2) DEFAULT 0.00,
  `drawing_mo` float(6,2) DEFAULT 0.00,
  `computer_pt` float(6,2) DEFAULT 0.00,
  `computer_nb` float(6,2) DEFAULT 0.00,
  `computer_se` float(6,2) DEFAULT 0.00,
  `computer_mo` float(6,2) DEFAULT 0.00,
  `social_science_pt` float(6,2) DEFAULT 0.00,
  `social_science_nb` float(6,2) DEFAULT 0.00,
  `social_science_se` float(6,2) DEFAULT 0.00,
  `social_science_mo` float(6,2) DEFAULT 0.00,
  `math_pt` float(6,2) DEFAULT 0.00,
  `math_nb` float(6,2) DEFAULT 0.00,
  `math_se` float(6,2) DEFAULT 0.00,
  `math_mo` float(6,2) DEFAULT 0.00,
  `g_k_pt` float(6,2) DEFAULT 0.00,
  `g_k_nb` float(6,2) DEFAULT 0.00,
  `g_k_se` float(6,2) DEFAULT 0.00,
  `g_k_mo` float(6,2) DEFAULT 0.00,
  PRIMARY KEY (`id`),
  UNIQUE KEY `exam_name` (`exam_name`,`session_year`,`student_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;




DROP TABLE exp_details;

CREATE TABLE `exp_details` (
  `account_type` varchar(255) DEFAULT NULL,
  `id` int(11) DEFAULT NULL,
  `account_id` int(11) DEFAULT NULL,
  `txn_date` date DEFAULT NULL,
  `txn_type` varchar(25) DEFAULT NULL,
  `txn_amount` float(12,2) DEFAULT NULL,
  `txn_mode` varchar(255) DEFAULT NULL,
  `txn_remarks` varchar(255) DEFAULT NULL,
  `status` varchar(25) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
  `cancel_at` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
  `cancel_by` int(11) DEFAULT NULL,
  `cancel_remarks` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




DROP TABLE fee_details;

CREATE TABLE `fee_details` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `created_by` int(11) NOT NULL,
  `student_class` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `hostel_fee` float(12,2) DEFAULT NULL,
  `admission_fee` float(12,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` varchar(25) NOT NULL DEFAULT 'ACTIVE',
  `tuition_fee` float(12,2) DEFAULT 0.00,
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `stationary_fee` float(12,2) DEFAULT 0.00,
  `exam_fee_annual_` float(12,2) DEFAULT 0.00,
  `april_2024` float(12,2) DEFAULT 0.00,
  `may_2024` float(12,2) DEFAULT 0.00,
  `june_2024` float(12,2) DEFAULT 0.00,
  `july_2024` float(12,2) DEFAULT 0.00,
  `august_2024` float(12,2) DEFAULT 0.00,
  `september_2024` float(12,2) DEFAULT 0.00,
  `october_2024` float(12,2) DEFAULT 0.00,
  `november_2024` float(12,2) DEFAULT 0.00,
  `december_2024` float(12,2) DEFAULT 0.00,
  `january_2025` float(12,2) DEFAULT 0.00,
  `february_2025` float(12,2) DEFAULT 0.00,
  `march_2025` float(12,2) DEFAULT 0.00,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO fee_details VALUES("1","11","NUR","3150.00","400.00","2021-04-05 00:22:39","ACTIVE","500.00","22","2023-12-24 13:08:00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00");
INSERT INTO fee_details VALUES("2","11","LKG","3400.00","400.00","2021-04-05 00:21:12","ACTIVE","500.00","22","2023-12-24 13:08:00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00");
INSERT INTO fee_details VALUES("11","1","UKG","4500.00","400.00","2019-06-13 04:44:28","ACTIVE","500.00","22","2023-12-24 13:08:00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00");
INSERT INTO fee_details VALUES("12","2","I","2000.00","400.00","2021-09-18 19:08:23","ACTIVE","650.00","26","2023-12-25 03:02:18","0.00","25.00","350.00","350.00","350.00","350.00","350.00","350.00","350.00","350.00","350.00","350.00","350.00","350.00");
INSERT INTO fee_details VALUES("13","11","II","3800.00","400.00","2021-08-17 21:48:15","ACTIVE","700.00","26","2023-12-25 03:04:42","0.00","25.00","350.00","350.00","350.00","350.00","350.00","350.00","350.00","350.00","350.00","350.00","350.00","350.00");
INSERT INTO fee_details VALUES("14","11","III","3900.00","400.00","2021-08-16 13:41:17","ACTIVE","750.00","26","2023-12-25 03:05:09","0.00","25.00","350.00","350.00","350.00","350.00","350.00","350.00","350.00","350.00","350.00","350.00","350.00","350.00");
INSERT INTO fee_details VALUES("15","11","IV","4000.00","400.00","2021-08-17 21:47:33","ACTIVE","800.00","26","2023-12-25 03:05:43","0.00","25.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00");
INSERT INTO fee_details VALUES("16","11","V","0.00","400.00","2021-08-16 13:42:05","ACTIVE","0.00","22","2023-12-24 13:39:03","0.00","25.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00");
INSERT INTO fee_details VALUES("17","11","VI","0.00","400.00","2021-08-17 21:46:28","ACTIVE","0.00","22","2023-12-24 13:39:06","0.00","25.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00");
INSERT INTO fee_details VALUES("18","11","VII","0.00","400.00","2021-08-17 21:47:02","ACTIVE","0.00","22","2023-12-24 13:39:09","0.00","25.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00");
INSERT INTO fee_details VALUES("19","11","VIII","0.00","400.00","2021-08-16 13:42:40","ACTIVE","0.00","22","2023-12-24 13:39:12","0.00","25.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00");
INSERT INTO fee_details VALUES("20","2","IX","0.00","400.00","2021-09-18 19:08:44","ACTIVE","0.00","22","2023-12-24 13:39:14","0.00","25.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00");
INSERT INTO fee_details VALUES("21","11","X","0.00","400.00","2021-07-05 14:05:27","ACTIVE","0.00","22","2023-12-24 13:39:18","0.00","25.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00");
INSERT INTO fee_details VALUES("22","11","XI","0.00","400.00","2021-07-07 23:17:15","ACTIVE","0.00","26","2023-12-25 03:08:39","0.00","25.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00");
INSERT INTO fee_details VALUES("24","11","XII","0.00","400.00","2021-07-12 13:59:01","ACTIVE","0.00","","2023-12-24 13:39:21","0.00","25.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00");



DROP TABLE fee_head;

CREATE TABLE `fee_head` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `fee_order` int(11) NOT NULL,
  `fee_name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `fee_type` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `fee_month` varchar(2000) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `student_class` varchar(2000) NOT NULL,
  `fee_amount` float(12,2) NOT NULL,
  `status` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT 'ACTIVE',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_by` int(11) NOT NULL,
  `finance_type` varchar(255) NOT NULL,
  `admission_type` varchar(255) NOT NULL,
  `student_type` varchar(255) NOT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=107 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO fee_head VALUES("3","3","Tuition Fee","CLASS","April,May,June,July,August,September,October,November,December,January,February,March","I,II,III,IV,V,VI,VII,VIII,IX,X","0.00","INACTIVE","2021-09-18 19:06:51","2","NORMAL","NEW,OLD","GENERAL","26","2023-12-25 02:07:30");
INSERT INTO fee_head VALUES("4","6","Hostel Fee","CLASS","May","NUR","0.00","INACTIVE","2021-09-18 19:07:23","2","NORMAL","NEW,OLD","HOSTELER","2","2021-10-12 20:40:02");
INSERT INTO fee_head VALUES("10","3","Transport Fee","STUDENT","April,May,June,July,August,September,October,November,December,January,February,March","NUR,LKG,UKG,I,II,III,IV,V,VI,VII,VIII,IX,X","0.00","INACTIVE","2021-09-18 19:06:21","2","NORMAL","NEW,OLD","TRANSPORT","26","2023-12-19 04:07:13");
INSERT INTO fee_head VALUES("57","1","Admission Fee","FIXED","Admission_month","I,II,III,IV,V,VI,VII,VIII,IX,X,XI","400.00","ACTIVE","2021-10-12 20:24:04","2","NORMAL","NEW","GENERAL","26","2023-12-24 13:42:15");
INSERT INTO fee_head VALUES("64","0","","","","","0.00","AUTO","2021-11-12 19:21:17","22","","","","","2021-11-12 19:21:17");
INSERT INTO fee_head VALUES("65","0","","","","","0.00","AUTO","2021-11-22 06:48:05","2","","","","","2021-11-22 06:48:05");
INSERT INTO fee_head VALUES("93","2","Exam Fee (Annual)","CLASS","April","I,II,III,IV,V,VI,VII,VIII,IX,X,XI","0.00","ACTIVE","2023-12-25 02:36:28","26","NORMAL,WARD","NEW,OLD","GENERAL","26","2023-12-24 13:42:19");
INSERT INTO fee_head VALUES("94","3","April 2024","CLASS","April","I,II,III,IV,V,VI,VII,VIII,IX,X,XI","0.00","ACTIVE","2023-12-25 02:37:17","26","NORMAL,WARD","NEW,OLD","GENERAL","26","2023-12-24 13:42:25");
INSERT INTO fee_head VALUES("95","4","May 2024","CLASS","May","I,II,III,IV,V,VI,VII,VIII,IX,X,XI","0.00","ACTIVE","2023-12-25 02:55:34","26","NORMAL,WARD","NEW,OLD","GENERAL","26","2023-12-24 13:42:27");
INSERT INTO fee_head VALUES("96","5","June 2024","CLASS","June","I,II,III,IV,V,VI,VII,VIII,IX,X,XI","0.00","ACTIVE","2023-12-25 02:57:47","26","NORMAL,WARD","NEW,OLD","GENERAL","26","2023-12-24 13:42:30");
INSERT INTO fee_head VALUES("97","6","July 2024","CLASS","July","I,II,III,IV,V,VI,VII,VIII,IX,X,XI","0.00","ACTIVE","2023-12-25 02:58:16","26","NORMAL,WARD","NEW,OLD","GENERAL","26","2023-12-24 13:42:34");
INSERT INTO fee_head VALUES("98","7","August 2024","CLASS","August","I,II,III,IV,V,VI,VII,VIII,IX,X,XI","0.00","ACTIVE","2023-12-25 02:58:38","26","NORMAL,WARD","NEW,OLD","GENERAL","26","2023-12-24 13:42:37");
INSERT INTO fee_head VALUES("99","8","September 2024","CLASS","September","I,II,III,IV,V,VI,VII,VIII,IX,X,XI","0.00","ACTIVE","2023-12-25 02:58:56","26","NORMAL,WARD","NEW,OLD","GENERAL","26","2023-12-24 13:42:39");
INSERT INTO fee_head VALUES("100","9","October 2024","CLASS","October","I,II,III,IV,V,VI,VII,VIII,IX,X,XI","0.00","ACTIVE","2023-12-25 02:59:16","26","NORMAL,WARD","NEW,OLD","GENERAL","26","2023-12-24 13:42:44");
INSERT INTO fee_head VALUES("101","10","November 2024","CLASS","November","I,II,III,IV,V,VI,VII,VIII,IX,X,XI","0.00","ACTIVE","2023-12-25 02:59:33","26","NORMAL,WARD","NEW,OLD","GENERAL","26","2023-12-24 13:42:49");
INSERT INTO fee_head VALUES("102","11","December 2024","CLASS","December","I,II,III,IV,V,VI,VII,VIII,IX,X,XI","0.00","ACTIVE","2023-12-25 02:59:51","26","NORMAL,WARD","NEW,OLD","GENERAL","26","2023-12-24 13:42:52");
INSERT INTO fee_head VALUES("103","12","January 2025","CLASS","January","I,II,III,IV,V,VI,VII,VIII,IX,X,XI","0.00","ACTIVE","2023-12-25 03:00:11","26","NORMAL,WARD","NEW,OLD","GENERAL","26","2023-12-24 13:42:55");
INSERT INTO fee_head VALUES("104","13","February 2025","CLASS","February","I,II,III,IV,V,VI,VII,VIII,IX,X,XI","0.00","ACTIVE","2023-12-25 03:00:31","26","NORMAL,WARD","NEW,OLD","GENERAL","26","2023-12-24 13:42:59");
INSERT INTO fee_head VALUES("105","14","March 2025","CLASS","March","I,II,III,IV,V,VI,VII,VIII,IX,X,XI","0.00","ACTIVE","2023-12-25 03:00:46","26","NORMAL,WARD","NEW,OLD","GENERAL","26","2023-12-24 13:43:03");
INSERT INTO fee_head VALUES("106","0","","","","","0.00","AUTO","2023-12-25 03:01:08","26","","","","","2023-12-24 13:31:08");



DROP TABLE holiday;

CREATE TABLE `holiday` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `holiday_name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `holiday_date` date DEFAULT NULL,
  `status` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT 'ACTIVE',
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `area_name` (`holiday_name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO holiday VALUES("1","","","AUTO","0","2022-05-02 12:57:45","","2022-05-02 12:57:45");



DROP TABLE notice;

CREATE TABLE `notice` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `notice_date` date NOT NULL,
  `notice_title` varchar(500) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `notice_details` varchar(4000) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `notice_attachment` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `status` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_by` int(11) NOT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;




DROP TABLE online_payment;

CREATE TABLE `online_payment` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `demand_id` varchar(255) DEFAULT NULL,
  `student_id` int(11) DEFAULT NULL,
  `student_admission` varchar(25) DEFAULT NULL,
  `payment_month` varchar(255) DEFAULT NULL,
  `payment_mode` varchar(255) NOT NULL DEFAULT 'ONLINE',
  `payment_amount` float(12,2) DEFAULT NULL,
  `total_amount` float(12,2) NOT NULL,
  `remarks` varchar(2000) DEFAULT NULL,
  `status` varchar(25) DEFAULT 'ACTIVE',
  `txn_id` varchar(255) DEFAULT NULL,
  `order_id` varchar(255) NOT NULL,
  `txn_date` date DEFAULT NULL,
  `receipt_id` varchar(25) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `updated_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_by` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `demand_id` (`demand_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;




DROP TABLE op_sms;

CREATE TABLE `op_sms` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `mobile` text DEFAULT NULL,
  `text` varchar(1000) DEFAULT NULL,
  `sender_id` varchar(6) DEFAULT NULL,
  `request_id` varchar(255) DEFAULT NULL,
  `status` varchar(25) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `delivery_time` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO op_sms VALUES("1","919431426600","Dear+g+%0ARs.+500+received+successfully+against+april+Your+current+due+is+200.00.+%0ARegards+CCS+Via+Bine","CCSCPR","","","2023-12-19 03:06:38","26","2023-12-19 03:06:38","26","");
INSERT INTO op_sms VALUES("2","919431426600","Dear+g+%0ARs.+500+received+successfully+against+april+Your+current+due+is+200.00.+%0ARegards+CCS+Via+Bine","CCSCPR","","","2023-12-19 03:06:49","26","2023-12-19 03:06:49","26","");



DROP TABLE payment_book;

CREATE TABLE `payment_book` (
  `student_name` varchar(255) DEFAULT NULL,
  `student_class` varchar(15) DEFAULT NULL,
  `student_section` varchar(255) DEFAULT NULL,
  `student_roll` int(11) DEFAULT NULL,
  `student_type` varchar(255) DEFAULT NULL,
  `id` int(11) DEFAULT NULL,
  `receipt_no` varchar(255) DEFAULT NULL,
  `student_id` int(11) DEFAULT NULL,
  `student_admission` varchar(25) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `urid` varchar(255) DEFAULT NULL,
  `paid_date` date DEFAULT NULL,
  `paid_month` varchar(255) DEFAULT NULL,
  `previous_dues` float(12,2) DEFAULT NULL,
  `discount` float(12,2) DEFAULT NULL,
  `transport_fee` float(12,2) DEFAULT NULL,
  `hostel_fee` float(12,2) DEFAULT NULL,
  `other_fee` float(12,2) DEFAULT NULL,
  `total` float(10,2) DEFAULT NULL,
  `paid_amount` float(10,2) DEFAULT NULL,
  `current_dues` float(10,2) DEFAULT NULL,
  `payment_mode` varchar(255) DEFAULT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `cancel_at` datetime DEFAULT NULL,
  `cancel_by` int(11) DEFAULT NULL,
  `cancel_remarks` varchar(255) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `admission_fee` float(12,2) DEFAULT NULL,
  `tuition_fee` float(12,2) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
  `stationary_fee` float(12,2) DEFAULT NULL,
  `school_development_fee` float(12,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;




DROP TABLE receipt;

CREATE TABLE `receipt` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `receipt_no` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `student_id` int(11) NOT NULL,
  `student_admission` varchar(25) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `urid` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `paid_date` date NOT NULL,
  `paid_month` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT 'PREVIOUS DUES',
  `previous_dues` float(12,2) NOT NULL,
  `discount` float(12,2) NOT NULL,
  `transport_fee` float(12,2) NOT NULL,
  `hostel_fee` float(12,2) NOT NULL,
  `other_fee` float(12,2) NOT NULL,
  `total` float(10,2) NOT NULL,
  `paid_amount` float(10,2) NOT NULL,
  `current_dues` float(10,2) NOT NULL,
  `payment_mode` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `remarks` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `status` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT 'PAID',
  `cancel_at` datetime NOT NULL,
  `cancel_by` int(11) NOT NULL,
  `cancel_remarks` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `created_by` int(11) NOT NULL,
  `admission_fee` float(12,2) NOT NULL,
  `tuition_fee` float(12,2) DEFAULT 0.00,
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `exam_fee_annual_` float(12,2) DEFAULT 0.00,
  `april_2024` float(12,2) DEFAULT 0.00,
  `may_2024` float(12,2) DEFAULT 0.00,
  `june_2024` float(12,2) DEFAULT 0.00,
  `july_2024` float(12,2) DEFAULT 0.00,
  `august_2024` float(12,2) DEFAULT 0.00,
  `september_2024` float(12,2) DEFAULT 0.00,
  `october_2024` float(12,2) DEFAULT 0.00,
  `november_2024` float(12,2) DEFAULT 0.00,
  `december_2024` float(12,2) DEFAULT 0.00,
  `january_2025` float(12,2) DEFAULT 0.00,
  `february_2025` float(12,2) DEFAULT 0.00,
  `march_2025` float(12,2) DEFAULT 0.00,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO receipt VALUES("1","","1","1001","2023-12-19 03:06:38","","2023-12-19","april","0.00","50.00","0.00","0.00","100.00","700.00","500.00","200.00","Cash","Tedsting","PAID","0000-00-00 00:00:00","0","","26","0.00","650.00","","2023-12-18 13:36:38","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00");
INSERT INTO receipt VALUES("2","","1","1001","2023-12-19 03:06:49","","2023-12-19","april","0.00","50.00","0.00","0.00","100.00","700.00","500.00","200.00","Cash","Tedsting","PAID","0000-00-00 00:00:00","0","","26","0.00","650.00","","2023-12-18 13:36:49","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00");
INSERT INTO receipt VALUES("3","","1","1001","2023-12-19 03:08:50","","2023-12-19","april","0.00","50.00","0.00","0.00","100.00","700.00","500.00","200.00","Cash","Tedsting","PAID","0000-00-00 00:00:00","0","","26","0.00","650.00","","2023-12-18 13:38:50","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00");
INSERT INTO receipt VALUES("4","","1","1001","2023-12-19 03:11:46","","2023-12-19","may","200.00","0.00","0.00","0.00","0.00","850.00","1000.00","-150.00","Cash","aDVANCE","PAID","0000-00-00 00:00:00","0","","26","0.00","650.00","","2023-12-18 13:41:46","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00");
INSERT INTO receipt VALUES("5","","1","1001","2023-12-19 03:46:21","","2023-12-19","june","-150.00","50.00","0.00","0.00","0.00","450.00","4500.00","-4050.00","Cash","","PAID","0000-00-00 00:00:00","0","","2","0.00","650.00","","2023-12-18 14:16:21","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00");
INSERT INTO receipt VALUES("6","","2","1001/2024","2023-12-19 04:05:22","","2023-12-19","april","0.00","0.00","0.00","0.00","0.00","650.00","500.00","150.00","Cash","","PAID","0000-00-00 00:00:00","0","","26","0.00","650.00","","2023-12-18 14:35:22","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00");
INSERT INTO receipt VALUES("7","","2","1001/2024","2023-12-19 04:06:27","","2023-12-19","may","150.00","0.00","0.00","0.00","0.00","800.00","800.00","0.00","Cash","","PAID","0000-00-00 00:00:00","0","","26","0.00","650.00","","2023-12-18 14:36:27","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00");
INSERT INTO receipt VALUES("8","","2","1001/2024","2023-12-25 01:54:52","","2023-12-25","june,july,august","0.00","200.00","0.00","0.00","50.00","1800.00","1500.00","300.00","Cash","Discount By Pricipal sir","PAID","0000-00-00 00:00:00","0","","26","0.00","1950.00","","2023-12-24 12:24:52","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00");
INSERT INTO receipt VALUES("9","","3","1003","2023-12-25 02:18:53","","2023-12-25","april,may,june,july,august,september,october,november,december,january,february,march","0.00","200.00","0.00","0.00","0.00","4625.00","4000.00","625.00","Cash","Annual Payment","PAID","0000-00-00 00:00:00","0","","26","0.00","0.00","","2023-12-24 12:48:53","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00");
INSERT INTO receipt VALUES("10","","6","1006/2024","2023-12-25 03:10:28","","2023-12-25","admission_month,april,may,june,july,august,september,october,november,december,january,february,march","0.00","200.00","0.00","0.00","0.00","5025.00","5000.00","25.00","Cash","25 duES","PAID","0000-00-00 00:00:00","0","","26","400.00","0.00","","2023-12-24 13:40:28","25.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00","400.00");
INSERT INTO receipt VALUES("11","","6","1006/2024","2023-12-25 03:22:26","","2023-12-25","other_month","25.00","0.00","0.00","0.00","0.00","25.00","25.00","0.00","Cash","Full Paid","PAID","0000-00-00 00:00:00","0","","26","0.00","0.00","","2023-12-24 13:52:26","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00");
INSERT INTO receipt VALUES("12","","7","1007","2023-12-25 03:27:15","","2023-12-25","admission_month,april,may","0.00","25.00","0.00","0.00","0.00","1100.00","1000.00","100.00","Cash","","PAID","0000-00-00 00:00:00","0","","26","400.00","0.00","","2023-12-24 13:57:15","25.00","350.00","350.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00");
INSERT INTO receipt VALUES("13","","7","1007","2023-12-25 03:36:40","","2023-12-25","other_month","100.00","0.00","0.00","0.00","0.00","100.00","500.00","-400.00","Cash","","PAID","0000-00-00 00:00:00","0","","26","0.00","0.00","","2023-12-24 14:06:40","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00");
INSERT INTO receipt VALUES("14","","7","1007","2023-12-25 03:37:54","","2023-12-25","june,july,august,september,october,november","-400.00","0.00","0.00","0.00","0.00","1700.00","500.00","1200.00","Cash","sadfsdter","PAID","0000-00-00 00:00:00","0","","26","0.00","0.00","","2023-12-24 14:07:54","0.00","0.00","0.00","350.00","350.00","350.00","350.00","350.00","350.00","0.00","0.00","0.00","0.00");
INSERT INTO receipt VALUES("15","","7","1007","2023-12-25 03:38:25","","2023-12-25","other_month","1200.00","0.00","0.00","0.00","0.00","1200.00","1000.00","200.00","Cash","edrert","PAID","0000-00-00 00:00:00","0","","26","0.00","0.00","","2023-12-24 14:08:25","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00","0.00");



DROP TABLE sms_report;

CREATE TABLE `sms_report` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `requestId` varchar(100) DEFAULT NULL,
  `userName` varchar(100) DEFAULT NULL,
  `deliveredDateTime` datetime DEFAULT NULL,
  `status` varchar(45) DEFAULT NULL,
  `senderId` varchar(100) DEFAULT NULL,
  `mobileNumber` bigint(20) DEFAULT NULL,
  `routeId` varchar(100) DEFAULT NULL,
  `providerReqId` varchar(100) DEFAULT NULL,
  `userId` int(50) DEFAULT NULL,
  `smppDelvieryTime` varchar(100) DEFAULT NULL,
  `statusCode` int(20) DEFAULT NULL,
  `sms_text` varchar(2000) DEFAULT NULL,
  `response_text` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_by` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `requestId` (`requestId`)
) ENGINE=InnoDB DEFAULT CHARSET=big5 COLLATE=big5_chinese_ci;




DROP TABLE sms_template;

CREATE TABLE `sms_template` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `sender_id` varchar(6) NOT NULL,
  `template_name` varchar(255) NOT NULL,
  `template_id` varchar(30) NOT NULL,
  `sms` varchar(500) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` int(11) NOT NULL,
  `status` varchar(25) NOT NULL DEFAULT 'AUTO',
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

INSERT INTO sms_template VALUES("23","STGHSB","General Text","1007161789213385513","Dear {#var#}{#var#}{#var#}{#var#} Via OFFSMS","2021-11-14 05:46:24","2","ACTIVE","","2021-11-14 05:46:24");
INSERT INTO sms_template VALUES("24","STGHSB","Bine OTP","1507163688631788984","Thanks for choosing {#var#}{#var#} Your login OTP is {#var#}
Regards {#var#}{#var#} Via Bine","2021-11-14 05:47:57","2","ACTIVE","","2021-11-14 05:47:57");
INSERT INTO sms_template VALUES("25","STGHSB","Bine Admission","1507163688616454544","Dear {#var#} Your Application for Admission in {#var#} submitted successfully with application no is {#var#} 
Regards {#var#}{#var#}
Via Bine","2021-11-14 05:48:24","2","ACTIVE","","2021-11-14 05:48:24");
INSERT INTO sms_template VALUES("26","STGHSB","Bine Birthday","1507163688607495378","Dear {#var#} wishing you a day filled with happiness and a year filled with joy. Happy birthday. Regards {#var#} {#var#}
Via Bine
","2021-11-14 05:48:44","2","ACTIVE","","2021-11-14 05:48:44");
INSERT INTO sms_template VALUES("27","STGHSB","Bine Demand","1507163688600398912","Dear Parent Kindly pay Rs. {#var#} as the tuition fee of class {#var#} of the month {#var#} 
Regards {#var#}{#var#}
Via Bine","2021-11-14 05:49:09","2","ACTIVE","","2021-11-14 05:49:09");
INSERT INTO sms_template VALUES("28","STGHSB","Bine Receipt","1507163688594295451","Dear {#var#} Rs. {#var#} received successfully against {#var#}{#var#} Your current due is {#var#}\"\". 
Regards {#var#}{#var#}
Via Bine","2021-11-14 05:49:33","2","ACTIVE","","2021-11-14 05:49:33");
INSERT INTO sms_template VALUES("29","STGHSB","Bine Close","1507163688648888718","School will remain closed {#var#}{#var#} due to {#var#} {#var#}. Regards {#var#} {#var#} Via Bine
","2021-11-14 05:50:38","2","ACTIVE","","2021-11-14 05:50:38");
INSERT INTO sms_template VALUES("30","STGHSB","Admit Card Notice","1007163005738177144","Urgent Notice
à¤ªà¥à¤°à¤¿à¤¯ à¤…à¤­à¤¿à¤­à¤¾à¤µà¤• à¤—à¤£ à¤…à¤¬ à¤†à¤ª à¤‘à¤¨à¤²à¤¾à¤‡à¤¨ à¤¶à¥à¤²à¥à¤• à¤œà¤®à¤¾ à¤•à¤° à¤ªà¥à¤°à¤µà¥‡à¤¶ à¤ªà¤¤à¥à¤° à¤­à¥€ à¤‘à¤¨à¤²à¤¾à¤‡à¤¨ à¤ªà¥à¤°à¤¾à¤ªà¥à¤¤ à¤•à¤° à¤¸à¤•à¤¤à¥‡ à¤¹à¥ˆ 
Regards
SGHS Barauni Click to Download bit.ly/sghsapp
Via OFFSMS","2021-12-25 05:02:45","2","ACTIVE","","2021-12-25 05:02:45");
INSERT INTO sms_template VALUES("38","STGHSB","Online Classes","1007161789213385513","Dear Parent, CBSE à¤•à¥‡ à¤¦à¤¿à¤¸à¤¨à¥à¤¸à¤¾à¤° à¤¬à¤šà¥à¤šà¥‹à¤‚ à¤•à¥‹ ONLINE à¤ªà¤¢à¤¾à¤ˆ à¤¸à¥à¤•à¥‚à¤² à¤®à¥‡à¤‚ à¥§à¥¨.à¥¦à¥§.à¥¨à¥¦à¥¨à¥¨ à¤¸à¥‡ à¤¶à¥à¤°à¥‚ à¤¹à¥‹ à¤šà¥à¤•à¥€ à¤¹à¥ˆ à¤¸à¥à¤•à¥‚à¤² à¤ªà¥à¤°à¤¬à¤‚à¤§à¤• à¤¸à¥‡ à¤¸à¤‚à¤ªà¤°à¥à¤• à¤•à¤° à¤•à¥à¤²à¤¾à¤¸ à¤¶à¥à¤°à¥‚ à¤•à¤°à¥‡ SGHS Via OFFSMS","2022-01-12 03:42:36","2","ACTIVE","","2022-01-12 03:42:36");
INSERT INTO sms_template VALUES("40","STGHSB","covid à¤Ÿà¥€à¤•à¤¾à¤•à¤°à¤£ ","1007161789213385513","Dear Parent,à¥§à¥« à¤¸à¥‡ 18 à¤µà¤°à¥à¤· à¤•à¥‡ à¤¬à¤šà¥à¤šà¥‹ à¤•à¤¾ covid à¤Ÿà¥€à¤•à¤¾à¤•à¤°à¤£ à¥§à¥­.à¥¦à¥§.à¥¨à¥¦à¥¨à¥¨ à¤•à¥‹ à¥§à¥¦ à¤¬à¤œà¥‡ à¤¸à¥‡ st george à¤¸à¥à¤•à¥‚à¤² à¤®à¥‡à¤‚ à¤°à¤–à¤¾ à¤—à¤¯à¤¾ à¤¹à¥ˆ à¤Ÿà¥€à¤•à¤¾à¤•à¤°à¤£ à¤¸à¥à¤¨à¤¿à¤¶à¥à¤šà¤¿à¤¤ à¤•à¤°à¥‡ Via OFFSMS","2022-01-15 23:33:37","22","ACTIVE","","2022-01-15 23:33:37");
INSERT INTO sms_template VALUES("41","STGHSB","à¤¸à¥à¤•à¥‚à¤² à¤¸à¤‚à¤šà¤¾à¤²à¤¨ à¤•à¥€ à¤¸à¥à¤šà¤¨à¤¾ ","1007161789213385513","Dear Parent à¤¸à¤°à¤•à¤¾à¤° à¤•à¥‡ à¤†à¤¦à¥‡à¤¶à¤¾à¤¨à¥à¤¸à¤¾à¤° à¤•à¤² 07/02/22 à¤¸à¥‡ à¤µà¤°à¥à¤— 8 à¤¤à¤• 50 % à¤à¤µà¤‚ 9 à¤¸à¥‡ 12 à¤¤à¤• 100 % à¤¬à¤šà¥à¤šà¥‹ à¤•à¥‡ à¤‰à¤ªà¤¸à¥à¤¥à¤¿à¤¤à¤¿ à¤•à¥‡ à¤¸à¤¾à¤¥ à¤µà¤¿à¤¦à¥à¤¯à¤¾à¤²à¤¯ à¤•à¤¾ à¤¸à¤‚à¤šà¤¾à¤²à¤¨ à¤•à¥€ à¤œà¤¾ à¤°à¤¹à¥€ à¤¹à¥ˆ SGHS Via OFFSMS","2022-02-06 02:44:11","22","ACTIVE","","2022-02-06 02:44:11");



DROP TABLE state;

CREATE TABLE `state` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `code` varchar(3) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'ACTIVE',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` int(11) NOT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO state VALUES("1","Andaman and Nicobar ","AN","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("2","Andhra Pradesh ","AP","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("3","Arunachal Pradesh ","AR","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("4","Assam ","AS","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("5","Bihar ","BR","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("6","Chandigarh ","CH","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("7","Chhattisgarh ","CT","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("8","Dadra and Nagar Haveli ","DN","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("9","Daman and Diu ","DD","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("10","Delhi ","DL","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("11","Goa ","GA","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("12","Gujarat ","GJ","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("13","Haryana ","HR","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("14","Himachal Pradesh ","HP","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("15","Jammu and Kashmir ","JK","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("16","Jharkhand ","JH","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("17","Karnataka ","KA","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("18","Kerala ","KL","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("19","Lakshadweep ","LD","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("20","Madhya Pradesh ","MP","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("21","Maharashtra ","MH","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("22","Manipur ","MN","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("23","Meghalaya ","ML","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("24","Mizoram ","MZ","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("25","Nagaland ","NL","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("26","Odisha ","OD","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("27","Puducherry ","PY","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("28","Punjab ","PB","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("29","Rajasthan ","RJ","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("30","Sikkim ","SK","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("31","Tamil Nadu ","TN","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("32","Telangana ","TG","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("33","Tripura ","TR","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("34","Uttar Pradesh ","UP","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("35","Uttarakhand ","UT","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");
INSERT INTO state VALUES("36","West Bengal ","WB","ACTIVE","2020-05-16 23:57:42","0","","2021-09-19 09:22:38");



DROP TABLE student;

CREATE TABLE `student` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `student_admission` varchar(25) DEFAULT NULL,
  `student_session` varchar(255) DEFAULT NULL,
  `student_name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `student_mother` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `student_father` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `student_sex` char(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `student_mobile` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `student_email` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `student_photo` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT 'no_image.jpg',
  `student_bloodgroup` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `date_of_admission` date DEFAULT NULL,
  `student_class` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `student_section` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `student_roll` int(11) DEFAULT NULL,
  `student_type` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `area_id` int(11) DEFAULT NULL,
  `transport_area` varchar(255) DEFAULT NULL,
  `trip_id` int(11) DEFAULT NULL,
  `mother_mobile` varchar(10) DEFAULT NULL,
  `student_whatsapp` varchar(10) DEFAULT NULL,
  `cbse_reg_no` varchar(255) DEFAULT NULL,
  `vth_subject` varchar(255) DEFAULT NULL,
  `family_income` varchar(25) DEFAULT NULL,
  `admission_type` varchar(255) DEFAULT 'NEW',
  `finance_type` varchar(255) DEFAULT 'NORMAL',
  `father_qualification` varchar(255) DEFAULT NULL,
  `mother_qualification` varchar(255) DEFAULT NULL,
  `father_mobile` varchar(10) DEFAULT NULL,
  `base_dues` float(12,2) DEFAULT 0.00,
  `father_occupation` varchar(255) DEFAULT NULL,
  `mother_occupation` varchar(255) DEFAULT NULL,
  `aadhar_no` varchar(12) DEFAULT NULL,
  `pin_code` varchar(6) DEFAULT NULL,
  `student_category` varchar(255) DEFAULT NULL,
  `student_religion` varchar(255) DEFAULT NULL,
  `student_caste` varchar(255) DEFAULT NULL,
  `status` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT 'AUTO',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `state_code` varchar(10) DEFAULT NULL,
  `district_code` varchar(10) DEFAULT NULL,
  `student_address1` varchar(255) DEFAULT NULL,
  `student_address2` varchar(255) DEFAULT NULL,
  `bus_stop` varchar(255) DEFAULT NULL,
  `transport_fee` float(12,2) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO student VALUES("2","1001/2024","Select Session","MUKESH KUMAR","","S PRASAD","","MALE","9570372808","","no_image.jpg","","","I","A","1","GENERAL","","","","","","","","","NEW","NORMAL","","","","0.00","","","","","","","","ACTIVE","2023-12-19 03:57:44","26","26","2023-12-19 04:01:25","AN","","","","","");
INSERT INTO student VALUES("3","1003","Select Session","Abc","","g","2023-12-01","MALE","9431426600","","no_image.jpg","","","I","B","1","GENERAL","","","","","","","","","NEW","NORMAL","","","","0.00","","","","","","","","ACTIVE","2023-12-19 04:11:53","26","26","2023-12-25 04:14:23","AN","ANNIC","","","","");
INSERT INTO student VALUES("5","1005/2024","Select Session","XYZ","","ABC","","MALE","999999999","","no_image.jpg","","2023-11-30","I","A","4","GENERAL","","","","","","","","","NEW","NORMAL","","","","0.00","","","","","","","","ACTIVE","2023-12-25 02:42:49","26","26","2023-12-25 02:44:23","AN","ANNIC","","","","");
INSERT INTO student VALUES("6","1006/2024","Select Session","Abc WSEDED","","g","","MALE","2432345355","","no_image.jpg","","","IV","C","1","GENERAL","","","","","","","","","NEW","NORMAL","","","","0.00","","","","","","","","ACTIVE","2023-12-25 03:01:19","26","26","2023-12-25 03:09:52","AN","","","","","");
INSERT INTO student VALUES("7","1007","Select Session","Aashish","Mother name Here","Ram Ratam Pd Yadav Singh Kushwaha","","MALE","26876789789","","no_image.jpg","","","I","A","5","GENERAL","","","","","","","","","NEW","NORMAL","","","","0.00","","","","","","","","ACTIVE","2023-12-25 03:26:23","26","26","2023-12-25 04:59:15","AN","ANNIC","","","","");



DROP TABLE student_fee;

CREATE TABLE `student_fee` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `student_id` int(11) NOT NULL,
  `student_admission` varchar(25) DEFAULT NULL,
  `current_dues` float(12,2) DEFAULT 0.00,
  `session_year` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `annual_fee` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `other_month` varchar(2000) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `admission_month` varchar(255) DEFAULT NULL,
  `january` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `february` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `march` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `april` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `may` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `june` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `july` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `august` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `september` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `october` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `november` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `december` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `transport_fee` float(12,2) DEFAULT 0.00,
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `student_admission` (`student_admission`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO student_fee VALUES("1","1","1001","-4050.00","","","","","","","","3","4","5","","","","","","","26","2023-12-19 03:05:00","0.00","2","2023-12-19 03:46:21");
INSERT INTO student_fee VALUES("2","2","1001/2024","300.00","","","","","","","","6","7","8","8","8","","","","","26","2023-12-19 04:01:25","0.00","26","2023-12-25 01:54:52");
INSERT INTO student_fee VALUES("3","3","1003","625.00","","","","","9","9","9","9","9","9","9","9","9","9","9","9","26","2023-12-25 02:15:25","0.00","26","2023-12-25 02:18:53");
INSERT INTO student_fee VALUES("4","4","1004","0.00","","","","","","","","","","","","","","","","","26","2023-12-25 02:28:31","0.00","","2023-12-24 12:58:31");
INSERT INTO student_fee VALUES("5","5","1005/2024","0.00","","","","","","","","","","","","","","","","","26","2023-12-25 02:43:22","0.00","","2023-12-24 13:13:22");
INSERT INTO student_fee VALUES("6","6","1006/2024","0.00","","","11","10","10","10","10","10","10","10","10","10","10","10","10","10","26","2023-12-25 03:09:52","0.00","26","2023-12-25 03:22:26");
INSERT INTO student_fee VALUES("7","7","1007","200.00","","","13,15","12","","","","12","12","14","14","14","14","14","14","","26","2023-12-25 03:26:43","0.00","26","2023-12-25 03:38:25");



DROP TABLE study_material;

CREATE TABLE `study_material` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `category` varchar(255) NOT NULL,
  `student_class` varchar(255) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` varchar(4000) NOT NULL,
  `yt_link` varchar(255) NOT NULL,
  `gm_link` varchar(255) NOT NULL,
  `attachment` varchar(255) NOT NULL,
  `created_by` int(11) NOT NULL,
  `created_at` datetime NOT NULL,
  `status` varchar(255) NOT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO study_material VALUES("1","","","","","","","","","0","2022-05-03 01:26:55","AUTO","","2022-05-02 12:56:55");



DROP TABLE subject;

CREATE TABLE `subject` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `subject_name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `subject_type` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `subject_order` int(11) NOT NULL,
  `student_class` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `subject_column` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `pt_fm` int(11) NOT NULL DEFAULT 10,
  `nb_fm` int(11) NOT NULL DEFAULT 5,
  `se_fm` int(10) NOT NULL DEFAULT 5,
  `hy_fm` int(11) NOT NULL DEFAULT 40,
  `annual_fm` int(11) NOT NULL DEFAULT 40,
  `is_extra` int(11) NOT NULL DEFAULT 0,
  `status` varchar(11) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT 'ACTIVE',
  `created_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO subject VALUES("1","HINDI","Scholastic","1","NUR,LKG,UKG,I,II,III,IV,V,VI,VII,VIII,IX,X","hindi","10","0","0","100","100","0","ACTIVE","2","2023-01-11 21:01:59","22","2023-01-11 21:01:59");
INSERT INTO subject VALUES("3","ENGLISH","Scholastic","2","NUR,LKG,UKG,I,II,III,IV,V,VI,VII,VIII,IX,X","english","10","0","0","100","100","0","ACTIVE","2","2023-01-11 21:01:28","22","2023-01-11 21:01:28");
INSERT INTO subject VALUES("4","SCIENCE","Scholastic","8","VI,VII,VIII,IX,X","science","10","0","0","100","100","0","ACTIVE","2","2023-01-11 21:03:43","22","2023-01-11 21:03:43");
INSERT INTO subject VALUES("5","E.V.S","Scholastic","7","I,II,III,IV,V","e_v_s","10","0","0","100","100","0","ACTIVE","2","2023-01-11 20:49:14","22","2023-01-11 20:49:14");
INSERT INTO subject VALUES("6","COMPUTER","Scholastic","5","I,II,III,IV,V,VI,VII,VIII,IX,X","computer","10","0","0","100","100","0","ACTIVE","2","2023-01-11 21:05:27","22","2023-01-11 21:05:27");
INSERT INTO subject VALUES("7","MATH","Scholastic","3","NUR,LKG,UKG,I,II,III,IV,V,VI,VII,VIII,IX,X","math","10","0","0","100","100","0","ACTIVE","2","2023-01-11 21:02:33","22","2023-01-11 21:02:33");
INSERT INTO subject VALUES("8","G.K","Scholastic","6","I,II,III,IV,V,VI,VII,VIII,IX,X","g_k","10","0","0","100","100","0","ACTIVE","2","2023-01-11 21:03:09","22","2023-01-11 21:03:09");
INSERT INTO subject VALUES("9","SOCIAL SCIENCE","Scholastic","9","VI,VII,VIII,IX,X","social_science","10","0","0","100","100","0","ACTIVE","2","2023-01-11 21:05:54","22","2023-01-11 21:05:54");
INSERT INTO subject VALUES("10","","","0","","","10","5","5","40","40","0","AUTO","2","2021-11-14 22:51:51","","2021-11-14 22:51:51");
INSERT INTO subject VALUES("11","DRAWING","Scholastic","4","NUR,LKG,UKG,I,II,III,IV,V,VI,VII,VIII,IX,X","drawing","10","0","0","50","50","0","ACTIVE","22","2023-04-04 07:44:25","22","2023-04-04 07:44:25");
INSERT INTO subject VALUES("12","","","0","","","10","5","5","40","40","0","AUTO","0","2022-05-02 13:01:56","","2022-05-02 13:01:56");
INSERT INTO subject VALUES("13","","","0","","","10","5","5","40","40","0","AUTO","22","2023-01-11 20:55:34","","2023-01-11 20:55:34");
INSERT INTO subject VALUES("14","","","0","","","10","5","5","40","40","0","AUTO","26","2023-12-25 02:22:52","","2023-12-24 12:52:52");



DROP TABLE tbl_cc;

CREATE TABLE `tbl_cc` (
  `id` int(4) unsigned zerofill NOT NULL AUTO_INCREMENT,
  `student_name` varchar(255) NOT NULL,
  `student_admission` varchar(255) NOT NULL,
  `student_class` varchar(255) NOT NULL,
  `session_year` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_by` int(11) NOT NULL,
  `issue_date` date NOT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;




DROP TABLE tbl_tc;

CREATE TABLE `tbl_tc` (
  `id` int(4) unsigned zerofill NOT NULL AUTO_INCREMENT,
  `student_admission` varchar(255) NOT NULL,
  `student_name` varchar(255) NOT NULL,
  `student_father` varchar(255) NOT NULL,
  `student_mother` varchar(255) NOT NULL,
  `nationality` varchar(255) NOT NULL,
  `sc_st` varchar(255) NOT NULL,
  `d_first` varchar(255) NOT NULL,
  `d_birth` date NOT NULL,
  `dob_text` varchar(255) NOT NULL,
  `last_class` varchar(255) NOT NULL,
  `last_result` varchar(255) NOT NULL,
  `higher_class` varchar(255) NOT NULL,
  `subject_studies` varchar(255) NOT NULL,
  `promotion_higher_class` varchar(255) NOT NULL,
  `dues_paid` varchar(255) NOT NULL,
  `consession` varchar(255) NOT NULL,
  `working_day` varchar(255) NOT NULL,
  `total_present` varchar(255) NOT NULL,
  `ncc` varchar(255) NOT NULL,
  `game` varchar(255) NOT NULL,
  `conduct` varchar(255) NOT NULL,
  `doa_certificate` varchar(255) NOT NULL,
  `doi_certificate` varchar(255) NOT NULL,
  `reason_leaving` varchar(255) NOT NULL,
  `other_remarks` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` int(11) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'ACTIVE',
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `student_admission` (`student_admission`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

INSERT INTO tbl_tc VALUES("0001","1201","Aditya kumar mahto","Prashuram mahto","Gita devi","","OBC","VI","2011-09-25","","VII","CBSE","","ENGLISH,HINDI,MATH,SST.,SCIENCE,COMPUTER, G.K","YES","MARCH","","265","143","NO","","","2023-05-14","2023-05-14","FATHER TRANSFER","","2023-05-13 22:10:47","22","ACTIVE","","2023-05-13 22:10:47");



DROP TABLE transport_area;

CREATE TABLE `transport_area` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `area_name` varchar(2000) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `area_fee` float(12,2) NOT NULL,
  `status` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT 'ACTIVE',
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `area_name` (`area_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;




DROP TABLE trip_details;

CREATE TABLE `trip_details` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `trip_name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `departure_time` time NOT NULL,
  `arrival_time` time NOT NULL,
  `vehicle_no` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `driver_name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `area_list` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `gps_key` varchar(1000) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT 'ACTIVE',
  `created_by` int(11) NOT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO trip_details VALUES("1","","00:00:00","00:00:00","","","","","2022-02-10 23:16:55","AUTO","19","","2022-02-10 23:16:55");



DROP TABLE user;

CREATE TABLE `user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_type` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `full_name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `user_mobile` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `user_name` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `user_pass` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `user_email` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `doc` date NOT NULL,
  `status` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `user_status` varchar(20) NOT NULL DEFAULT 'ACTIVE',
  `token` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `last_login` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` int(11) NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO user VALUES("2","Admin","OfferPlant","9431426600","offerplant","4501ed01cb1149a9b7676e503d9a902d","myofferplant@gmail.com","2019-06-29","ACTIVE","ACTIVE","6047d91a3034285ec74240362abc114b","2023-12-18 14:15:36","2","2021-09-19 07:42:02","2","2023-12-19 03:45:36");
INSERT INTO user VALUES("19","Account","Accountant","9955836270","accountant","26dbca48d2d220122d332391362e7642","info@dbschool.co.in","2022-02-12","ACTIVE","ACTIVE","6fe92184e1dcab69107e696164c782b2","2023-12-17 22:40:10","18","2021-09-22 07:36:14","19","2023-12-18 04:10:10");
INSERT INTO user VALUES("26","Admin","ccs","6152248112","ccs","ff960e9eeeff3b417fbf44bdc8f8d8c1","info@dbschool.co.in","2022-02-12","ACTIVE","ACTIVE","a125ddb73e90deb4dda2798352b8839e","2023-12-24 12:23:45","18","2021-09-22 07:36:14","26","2023-12-25 01:53:45");
INSERT INTO user VALUES("27","","","","","","","0000-00-00","AUTO","ACTIVE","","2023-12-24 14:32:04","26","2023-12-25 04:02:04","","2023-12-24 14:32:04");



