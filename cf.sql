--
-- Database: `phpbook-1`
--

-- --------------------------------------------------------
-- Table structure for table `article`
--

CREATE DATABASE IF NOT EXISTS `phpbook-1`;
USE `phpbook-1`;

CREATE TABLE `article` (
  `id` int(11) NOT NULL,
  `title` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `summary` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `category_id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `image_id` int(11) DEFAULT NULL,
  `published` tinyint(4) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `article`
--

INSERT INTO `article` (`id`, `title`, `summary`, `content`, `created`, `category_id`, `member_id`, `image_id`, `published`) VALUES
(1,'Natural Lip Balm Care','Keeping lips hydrated naturally','Natural lip balms help prevent dry and cracked lips. Ingredients like shea butter and coconut oil provide moisture and protection.','2021-01-26 12:21:03',1,1,1,1),
(2,'Lip Exfoliation Routine','Simple routine for smooth lips','Exfoliating lips removes dead skin and helps lips feel softer. A gentle sugar scrub once or twice a week improves lip texture.','2021-01-28 19:44:03',1,1,2,1),
(3,'Hair Repair Treatment','Repair dry and damaged hair','Deep conditioning hair treatments restore moisture and strength. Natural oils such as argan oil help improve hair shine.','2021-02-02 09:45:52',2,2,3,1),
(4,'Healthy Hair Routine','Daily hair care tips','Maintaining a hair routine helps prevent breakage. Gentle washing, conditioning, and minimizing heat styling protects hair health.','2021-02-12 11:05:35',2,2,4,1),
(5,'Gentle Facial Cleanser','Daily cleansing for healthy skin','A mild facial cleanser removes dirt and oil without damaging the skin barrier. Daily cleansing keeps skin fresh and balanced.','2021-02-26 15:31:16',3,3,5,1),
(6,'Hydrating Face Moisturizer','Keeping skin soft and hydrated','Moisturizers help maintain the skin moisture barrier. Ingredients like aloe vera and hyaluronic acid support healthy skin.','2021-03-02 21:02:47',3,3,6,1),
(7,'Natural Body Scrub','Exfoliate body skin naturally','Body scrubs remove dead skin cells and improve skin smoothness. Natural scrubs made from sugar and oils nourish the skin.','2021-03-06 10:16:22',4,1,7,1),
(8,'Body Moisturizing Routine','Daily body care routine','Applying lotion after bathing helps maintain skin hydration. Regular moisturizing prevents dryness.','2021-03-12 14:45:49',4,1,8,1),
(9,'Refreshing Hair Mist','Lightweight mist for hydrated hair','Hair mist is a lightweight spray that helps refresh hair, add shine, and provide a pleasant fragrance. It can also help reduce frizz and keep hair feeling soft throughout the day.','2021-04-26 10:15:30',2,1,9,1),
(10,'Hydrating Eye Mask','Refreshing treatment for tired eyes','Eye masks help reduce puffiness and hydrate the delicate skin around the eyes. Regular use can help brighten the under-eye area and improve skin appearance.','2021-03-16 14:14:40',3,3,10,1),
(11,'Teeth Whitening Care','Guide to brighter and whiter teeth','Teeth whitening treatments help remove stains caused by food and drinks. Proper dental care combined with whitening products can improve your smile.','2021-03-17 18:01:19',3,3,11,1),
(12,'Self Tanning Lotion Guide','Achieve a natural sun-kissed glow','Self tanning lotions provide a bronzed look without sun exposure. These products help create an even skin tone while keeping the skin moisturized.','2021-03-20 11:24:52',4,1,12,1),
(13,'Skin Brightening Cream','Improve skin tone and radiance','Skin brightening creams help reduce dullness and improve skin clarity. Ingredients like vitamin C help promote a more radiant complexion.','2021-03-21 08:44:01',3,2,13,1),
(14,'Pore Minimizing Treatment','Reduce the appearance of large pores','Pore minimizing treatments help tighten the skin and control oil production. This helps create a smoother skin texture.','2021-03-27 13:15:20',3,3,14,1),
(15,'Blackhead Removal Tips','Keeping pores clean and clear','Blackheads form when pores become clogged with oil and dead skin cells. Proper cleansing and exfoliation help prevent buildup.','2021-04-03 20:36:08',3,2,15,1),
(16,'Dark Spot Corrector','Reducing hyperpigmentation','Dark spot correcting treatments help reduce visible pigmentation caused by acne scars or sun exposure.','2021-04-06 11:21:44',3,1,16,1),
(17,'Daily Sunscreen Protection','Protect your skin from UV damage','Sunscreen protects the skin from harmful UV rays. Regular application helps prevent sunburn and premature aging.','2021-04-08 09:46:31',3,3,17,1),
(18,'Anti Aging Serum Benefits','Maintaining youthful skin','Anti-aging serums help reduce fine lines and improve skin elasticity. Ingredients like retinol and peptides support skin renewal.','2021-04-08 18:05:19',3,2,18,1),
(19,'Acne Treatment Solutions','Managing acne and breakouts','Acne treatments help reduce inflammation and control oil production. Consistent skincare helps maintain clearer skin.','2021-04-11 11:52:02',3,1,19,1),
(20,'Collagen Facial Mask','Boost skin elasticity and hydration','Collagen masks help hydrate the skin and improve elasticity. They are commonly used to enhance skin firmness.','2021-04-15 10:04:39',3,2,20,1),
(21,'Foot Care Moisturizing Treatment','Keeping feet soft and healthy','Foot care treatments help prevent dry and cracked heels. Moisturizing regularly keeps the skin smooth.','2021-04-19 19:08:11',4,3,21,1),
(22,'Hydrating Hand Cream','Protect hands from dryness','Hand creams help protect the skin from dryness caused by frequent washing and environmental factors.','2021-04-22 08:49:27',4,1,22,1),
(23,'Retinol Skin Treatment','Powerful ingredient for smoother skin','Retinol is a popular skincare ingredient that helps reduce fine lines, improve skin texture, and promote skin renewal. Regular use can support clearer and more youthful-looking skin when used with proper sun protection.','2021-04-26 10:30:00',3,1,23,1),
(24,'Glycolic Acid Exfoliation','Chemical exfoliant for brighter skin','Glycolic acid is an exfoliating ingredient that removes dead skin cells and helps improve skin brightness. It can also reduce the appearance of dark spots and uneven skin texture when used properly.','2021-04-26 11:00:00',3,2,24,1);

-- --------------------------------------------------------
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `name` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `navigation` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `category` (`id`,`name`,`description`,`navigation`) VALUES
(1,'Lip Care','Tips and treatments for healthy lips',1),
(2,'Hair Care','Hair treatments and scalp care routines',1),
(3,'Face Care','Facial skincare routines and hydration tips',1),
(4,'Body Care','Body skincare and moisturizing routines',1);

-- --------------------------------------------------------
-- Table structure for table `image`
--

CREATE TABLE `image` (
  `id` int(11) NOT NULL,
  `file` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alt` varchar(1000) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `image` (`id`,`file`,`alt`) VALUES
(1,'lip-balm.jpg','Natural lip balm'),
(2,'lip-scrub.jpg','Lip exfoliation scrub'),
(3,'hair-treatment.jpg','Hair repair treatment'),
(4,'hair-care.jpg','Healthy hair care routine'),
(5,'face-cleanser.jpg','Gentle facial cleanser'),
(6,'face-moisturizer.jpg','Hydrating moisturizer'),
(7,'body-scrub.jpg','Natural body scrub'),
(8,'body-lotion.jpg','Body moisturizing lotion'),
(9,'hair-mist.jpg','Refreshing hair mist treatment'),
(10,'eye-mask.jpg','Hydrating under eye mask treatment'),
(11,'teeth-whitening.jpg','Teeth whitening treatment'),
(12,'self-tanning.jpg','Self tanning body lotion'),
(13,'skin-whitening.jpg','Skin brightening cream'),
(14,'pore-minimizer.jpg','Pore minimizing face treatment'),
(15,'blackhead-removal.jpg','Blackhead removal treatment'),
(16,'dark-spot-corrector.jpg','Dark spot correcting serum'),
(17,'sunscreen-protection.jpg','SPF sunscreen skin protection'),
(18,'anti-aging-serum.jpg','Anti aging facial serum'),
(19,'acne-treatment.jpg','Acne treatment solution'),
(20,'collagen-mask.jpg','Collagen facial mask'),
(21,'foot-care.jpg','Foot care moisturizing treatment'),
(22,'hand-cream.jpg','Hydrating hand cream'),
(23,'retinol-serum.jpg','Retinol anti-aging serum treatment'),
(24,'glycolic-acid.jpg','Glycolic acid exfoliating skincare treatment');

-- --------------------------------------------------------
-- Table structure for table `member`
--

CREATE TABLE `member` (
  `id` int(11) NOT NULL,
  `forename` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `surname` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `joined` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `picture` varchar(254) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `member` (`id`,`forename`,`surname`,`email`,`password`,`joined`,`picture`) VALUES
(1,'Lauren','Garin','lauren@email.com','pass123','2021-01-26 12:04:23','lauren.jpg'),
(2,'Traina','Carbungco','traina@email.com','pass123','2021-01-26 12:15:18','traina.jpg'),
(3,'Fendi','Cruz','fendi@email.com','pass123','2021-02-12 10:53:47','fendi.jpg');

-- --------------------------------------------------------
-- Indexes
--

ALTER TABLE `article`
ADD PRIMARY KEY (`id`),
ADD UNIQUE KEY `title` (`title`),
ADD KEY `category_id` (`category_id`),
ADD KEY `author_id` (`member_id`),
ADD KEY `image_id` (`image_id`);

ALTER TABLE `category`
ADD PRIMARY KEY (`id`),
ADD UNIQUE KEY `name` (`name`);

ALTER TABLE `image`
ADD PRIMARY KEY (`id`);

ALTER TABLE `member`
ADD PRIMARY KEY (`id`);

-- --------------------------------------------------------
-- AUTO_INCREMENT
--

ALTER TABLE `article`
MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

ALTER TABLE `category`
MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

ALTER TABLE `image`
MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

ALTER TABLE `member`
MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

-- --------------------------------------------------------
-- Constraints
--

ALTER TABLE `article`
ADD CONSTRAINT `category_exists` FOREIGN KEY (`category_id`) REFERENCES `category` (`id`),
ADD CONSTRAINT `image_exists` FOREIGN KEY (`image_id`) REFERENCES `image` (`id`),
ADD CONSTRAINT `member_exists` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`);