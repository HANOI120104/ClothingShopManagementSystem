-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 19, 2023 at 08:32 PM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 8.2.0

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `project`
--

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `BrandName` varchar(255) NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `BraStatus` tinyint(3) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `BrandName`, `category_id`, `BraStatus`, `created_at`, `updated_at`) VALUES
(1, 'Domba', 1, 1, NULL, '2023-09-19 04:00:51'),
(2, 'Nike', 1, 1, NULL, NULL),
(3, 'Fila', 1, 1, NULL, NULL),
(4, 'Adidas', 1, 1, NULL, NULL),
(5, 'Puma', 1, 1, NULL, NULL),
(6, 'MLB', 1, 1, NULL, NULL),
(7, 'New Balance', 1, 1, NULL, NULL),
(8, 'Reebok', 1, 1, NULL, NULL),
(9, 'Cat & Sofa', 1, 1, NULL, NULL),
(10, 'Adidas', 2, 1, NULL, NULL),
(11, 'Puma', 2, 1, NULL, NULL),
(12, 'New Balance', 2, 1, NULL, NULL),
(13, 'The North Face', 2, 1, NULL, NULL),
(14, 'Whoa', 2, 1, NULL, NULL),
(15, 'other', 2, 1, NULL, NULL),
(16, 'Goto', 2, 1, NULL, NULL),
(17, 'Nike', 2, 1, NULL, NULL),
(18, 'MLB', 3, 1, NULL, NULL),
(19, 'New Era', 3, 1, NULL, NULL),
(20, 'ADLV', 3, 1, NULL, NULL),
(21, 'Nike', 3, 1, NULL, NULL),
(22, 'Champion', 3, 1, NULL, NULL),
(23, 'Stussy', 3, 1, NULL, NULL),
(24, 'Levis', 3, 1, NULL, NULL),
(25, 'Nike', 4, 1, NULL, NULL),
(26, 'Phụ kiện', 4, 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `CatName` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `CatName`, `created_at`, `updated_at`) VALUES
(1, 'Sneaker', NULL, NULL),
(2, 'Slide-Sandal', NULL, NULL),
(3, 'Bag-Clothing', NULL, NULL),
(4, 'Accessories', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `colors`
--

CREATE TABLE `colors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ColorName` varchar(255) NOT NULL,
  `size_id` bigint(20) UNSIGNED NOT NULL,
  `Quantity` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `Content` varchar(255) NOT NULL,
  `Vote` int(11) NOT NULL,
  `Status` tinyint(3) UNSIGNED NOT NULL,
  `Name` varchar(50) NOT NULL,
  `Email` varchar(50) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `name`, `email`, `password`, `created_at`, `updated_at`) VALUES
(14, 'Tankchoi', 'abc@gmail.com', '$2y$10$75cq4Ft//WfaQ5CZzBy2BO0EEsnCEHWMPZBzh0ucFselgHsP4s5vS', '2023-08-17 19:12:11', '2023-09-19 10:48:43');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `images`
--

CREATE TABLE `images` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `URL` varchar(255) NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `color_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `images`
--

INSERT INTO `images` (`id`, `URL`, `product_id`, `color_id`, `created_at`, `updated_at`) VALUES
(1, 'https://product.hstatic.net/1000383440/product/368d05c1-928a-4e4d-bbaa-60a57bf72a87_c4f90e46a80d4b2a81de6595452b4763_master.jpg', 1, 0, NULL, NULL),
(2, 'https://product.hstatic.net/1000383440/product/0424f309-a2aa-44dc-a291-cb191c9a8150_1598d1dff407492d81152b3f0c436aaf_master.jpg', 1, 0, NULL, NULL),
(3, 'https://product.hstatic.net/1000383440/product/dscf6945_fb48346cfb7e4719a41fb5b69db9c887_master.jpg', 2, 0, NULL, NULL),
(4, 'https://product.hstatic.net/1000383440/product/dscf6951_d71013251719465fae8696139d40981d_master.jpg', 2, 0, NULL, NULL),
(5, 'https://product.hstatic.net/1000383440/product/dscf6946_c33ec1126a5542679901115399bb888c_master.jpg', 2, 0, NULL, NULL),
(6, 'https://product.hstatic.net/1000383440/product/dscf6947_fc28763296ef4e188b4899851340d367_master.jpg', 2, 0, NULL, NULL),
(7, 'https://product.hstatic.net/1000383440/product/dscf6939_0b17d6fc693e423c8c64757369780fb5_master.jpg', 3, 0, NULL, NULL),
(8, 'https://product.hstatic.net/1000383440/product/dscf6938_93aa7b3e42ff404cb080ad7b50c15bcc_master.jpg', 3, 0, NULL, NULL),
(9, 'https://product.hstatic.net/1000383440/product/dscf6940_77df2c191f964edeae11c27fb2914ba3_master.jpg', 3, 0, NULL, NULL),
(10, 'https://product.hstatic.net/1000383440/product/dscf6943_65b77096e09d4f09a6ba5712a8249ac6_master.jpg', 3, 0, NULL, NULL),
(11, 'https://product.hstatic.net/1000383440/product/dscf6944_7c0c8783135948c8a5427db3ad250ad8_master.jpg', 3, 0, NULL, NULL),
(12, 'https://product.hstatic.net/1000383440/product/dscf6941_2a6b5ab798454012aa806cc689717f43_master.jpg', 3, 0, NULL, NULL),
(13, 'https://product.hstatic.net/1000383440/product/dscf6942_53716f55841d4ab5b7333c54f0801cd0_master.jpg', 3, 0, NULL, NULL),
(14, 'https://product.hstatic.net/1000383440/product/dscf6963_9a66f9f8ea63421285efaa8ea4b125fb_master.jpg', 4, 0, NULL, NULL),
(15, 'https://product.hstatic.net/1000383440/product/dscf6965_27350f694a494c4f9d0d2e5ece8c8228_master.jpg', 4, 0, NULL, NULL),
(16, 'https://product.hstatic.net/1000383440/product/dscf6964_50027be16224465bb978105bf9d769b1_master.jpg', 4, 0, NULL, NULL),
(17, 'https://product.hstatic.net/1000383440/product/dscf6962_ccde9c96cdd24928a80e1e558ff4b0d5_master.jpg', 4, 0, NULL, NULL),
(18, 'https://product.hstatic.net/1000383440/product/dscf6967_7c12245f11c44c599ed427381191fde4_master.jpg', 4, 0, NULL, NULL),
(19, 'https://product.hstatic.net/1000383440/product/dscf6966_2a018f4234494f06a15d13b228ace992_master.jpg', 4, 0, NULL, NULL),
(20, 'https://product.hstatic.net/1000383440/product/dscf6915_0963d154fdc84514b1ae39f3f3784137_master.jpg', 5, 0, NULL, NULL),
(21, 'https://product.hstatic.net/1000383440/product/dscf6916_9524a19417954ecfa580944a2e119272_master.jpg', 5, 0, NULL, NULL),
(22, 'https://product.hstatic.net/1000383440/product/dscf6911_3d00d4637c034bce8ba17e6bfc858f44_master.jpg', 5, 0, NULL, NULL),
(23, 'https://product.hstatic.net/1000383440/product/dscf6914_f10a0ff9f27d4ca9a4eed1f42bfaa9c7_master.jpg', 5, 0, NULL, NULL),
(24, 'https://product.hstatic.net/1000383440/product/dscf6913_46cd286ce9c548d68a190b188d859442_master.jpg', 5, 0, NULL, NULL),
(25, 'https://product.hstatic.net/1000383440/product/dscf6912_548d7c807aab4b71a840b6c1a8cbe4b4_master.jpg', 5, 0, NULL, NULL),
(26, 'https://product.hstatic.net/1000383440/product/dscf6932_950e40d945bb43e8b1ad1f6cc880fb3e_master.jpg', 6, 0, NULL, NULL),
(27, 'https://product.hstatic.net/1000383440/product/dscf6935_02aff5abc5a94c6ba7d929831636d4b3_master.jpg', 6, 0, NULL, NULL),
(28, 'https://product.hstatic.net/1000383440/product/dscf6936_b29faf0779e64fe9a1e165ddfe093186_master.jpg', 6, 0, NULL, NULL),
(29, 'https://product.hstatic.net/1000383440/product/dscf6933_55771631ea084864b643277141e5ad8e_master.jpg', 6, 0, NULL, NULL),
(30, 'https://product.hstatic.net/1000383440/product/dscf6922_e546ea5262104772b616e32d9b0ba1e5_master.jpg', 7, 0, NULL, NULL),
(31, 'https://product.hstatic.net/1000383440/product/dscf6925_81b5f9a0d9f84a599c9b171b5b20796f_master.jpg', 7, 0, NULL, NULL),
(32, 'https://product.hstatic.net/1000383440/product/dscf6923_31cd5d6c15094846a370904e53041bf7_master.jpg', 7, 0, NULL, NULL),
(33, 'https://product.hstatic.net/1000383440/product/dscf6927_2b6a2ca697f0442ba650d02eba7d4ff2_master.jpg', 7, 0, NULL, NULL),
(34, 'https://product.hstatic.net/1000383440/product/dscf6929_97dd2c5f9d4b47129b6ff39ce8540b92_master.jpg', 7, 0, NULL, NULL),
(35, 'https://product.hstatic.net/1000383440/product/9a09588f-85b2-40ec-9ab0-623a9d5b649a_b06832f334964de39113e04870513970_master.jpg', 7, 0, NULL, NULL),
(36, 'https://product.hstatic.net/1000383440/product/c499e64a-7a89-4d1f-b290-be9dcc92f078_08a6db4a8c344bcaa161dc510fecae2c_master.jpg', 7, 0, NULL, NULL),
(37, 'https://product.hstatic.net/1000383440/product/dscf6493_350389b1aec64475a58566c6b4cd89fc_master.jpg', 8, 0, NULL, NULL),
(38, 'https://product.hstatic.net/1000383440/product/dscf6557_7f6b560d14c2490597147f7e0b5c15fa_master.jpg', 8, 0, NULL, NULL),
(39, 'https://product.hstatic.net/1000383440/product/dscf6502_65029274621542d3be18ff3375534064_master.jpg', 8, 0, NULL, NULL),
(40, 'https://product.hstatic.net/1000383440/product/dscf6494_d4b5cbefbb9b4613bba7f8b0cebb2aa7_master.jpg', 8, 0, NULL, NULL),
(41, 'https://product.hstatic.net/1000383440/product/dscf6495_80f2751b70cc453fbf30f3617ff129d5_master.jpg', 8, 0, NULL, NULL),
(42, 'https://product.hstatic.net/1000383440/product/dscf6496_514c22127348463fb7a6ebc12dc51243_master.jpg', 8, 0, NULL, NULL),
(43, 'https://product.hstatic.net/1000383440/product/dscf6469_de27cef0afc44b2e90e4958a0a86d548_master.jpg', 9, 0, NULL, NULL),
(44, 'https://product.hstatic.net/1000383440/product/dscf6525_c8e05597b3394971b5ac30effd17b97a_master.jpg', 9, 0, NULL, NULL),
(45, 'https://product.hstatic.net/1000383440/product/dscf6468_13d26420d4d047269588e270d65d3380_master.jpg', 9, 0, NULL, NULL),
(46, 'https://product.hstatic.net/1000383440/product/dscf6524_814eaec63e9f4bd0938cd997b2805488_master.jpg', 9, 0, NULL, NULL),
(47, 'https://product.hstatic.net/1000383440/product/dscf6475_1e024449a6084a16815a5d925e838bce_master.jpg', 9, 0, NULL, NULL),
(48, 'https://product.hstatic.net/1000383440/product/dscf6486_fa7bcce3bbc443c899e49d01f4f7b5ff_master.jpg', 10, 0, NULL, NULL),
(49, 'https://product.hstatic.net/1000383440/product/dscf6544_97a73f79ffcd43719ef95cc8538ef4ad_master.jpg', 10, 0, NULL, NULL),
(50, 'https://product.hstatic.net/1000383440/product/dscf6488_bff78b82d78a4c828a1805b11bb3ecb3_master.jpg', 10, 0, NULL, NULL),
(51, 'https://product.hstatic.net/1000383440/product/dscf6545_44626a1f01fc43c2874794ad1da49c11_master.jpg', 10, 0, NULL, NULL),
(52, 'https://product.hstatic.net/1000383440/product/dscf6477_8f48071b143c49c8bb87712e74047256_master.jpg', 11, 0, NULL, NULL),
(53, 'https://product.hstatic.net/1000383440/product/dscf6542_dc6f00913e584a9ba3dfae4185d85a35_master.jpg', 11, 0, NULL, NULL),
(54, 'https://product.hstatic.net/1000383440/product/dscf6478_4999786e613c4c66bca4efe7c361bdec_master.jpg', 11, 0, NULL, NULL),
(55, 'https://product.hstatic.net/1000383440/product/dscf6479_8f627e7511a94511bf1b7260aa9bd9e3_master.jpg', 11, 0, NULL, NULL),
(56, 'https://product.hstatic.net/1000383440/product/dscf6538_e2318cc1dca845e889edf395a9278a59_master.jpg', 11, 0, NULL, NULL),
(57, 'https://product.hstatic.net/1000383440/product/dscf6480_57c45a8b3ded48eea60b7ce61ec2728b_master.jpg', 11, 0, NULL, NULL),
(58, 'https://product.hstatic.net/1000383440/product/dscf7472_de9ed810ed444869aed6ec5ed9a702af_master.jpg', 12, 0, NULL, NULL),
(59, 'https://product.hstatic.net/1000383440/product/dscf7911_adc0791e631540c1a19681bd2368292c_master.jpg', 12, 0, NULL, NULL),
(60, 'https://product.hstatic.net/1000383440/product/dscf7478_f706178b9d554acca01b91704fe0b50c_master.jpg', 12, 0, NULL, NULL),
(61, 'https://product.hstatic.net/1000383440/product/dscf6340_8565e21f163243bfb1f770800af57dc5_master.jpg', 13, 0, NULL, NULL),
(62, 'https://product.hstatic.net/1000383440/product/dscf6341_68533e3566b244459884f7913914c66c_master.jpg', 13, 0, NULL, NULL),
(63, 'https://product.hstatic.net/1000383440/product/dscf6342_df8ce4aa182b4ac6a53f0842c7d57a4f_master.jpg', 13, 0, NULL, NULL),
(64, 'https://product.hstatic.net/1000383440/product/dscf6343_b6ee058246bd4282a093529aed0c7c43_master.jpg', 13, 0, NULL, NULL),
(65, 'https://product.hstatic.net/1000383440/product/dscf6344_bfda18e5eb2d4896be34f99ea87685e9_master.jpg', 13, 0, NULL, NULL),
(66, 'https://product.hstatic.net/1000383440/product/dscf6345_568d9c75f5f14988a16788fa3073b38f_master.jpg', 13, 0, NULL, NULL),
(67, 'https://product.hstatic.net/1000383440/product/dscf1763_f0a5db54e1974bc886d0310deba6d7fe_master.jpg', 14, 0, NULL, NULL),
(68, 'https://product.hstatic.net/1000383440/product/dscf0360_6109db4f78e441f4bb94987009613619_master.jpg', 14, 0, NULL, NULL),
(69, 'https://product.hstatic.net/1000383440/product/dscf0359_e706d733b70843c2ad9a097cf588ec80_master.jpg', 14, 0, NULL, NULL),
(70, 'https://product.hstatic.net/1000383440/product/dscf0365_4b23a8258f284f1382725d396a5c0875_master.jpg', 14, 0, NULL, NULL),
(71, 'https://product.hstatic.net/1000383440/product/dscf0358_642433b34f6d4963863e190f9f49c9d0_master.jpg', 14, 0, NULL, NULL),
(72, 'https://product.hstatic.net/1000383440/product/dscf6063_4f4d46acc78d46599a8ca554fd22350c_master.jpg', 15, 0, NULL, NULL),
(73, 'https://product.hstatic.net/1000383440/product/dscf6069_3149a75a517b4bc0a9c5ea03d545f708_master.jpg', 15, 0, NULL, NULL),
(74, 'https://product.hstatic.net/1000383440/product/dscf6073_afb4f44d22374af085749f2e6d67f95a_master.jpg', 15, 0, NULL, NULL),
(75, 'https://product.hstatic.net/1000383440/product/dscf6071_6dd6f0a359a34374875b815847cfc7d2_master.jpg', 15, 0, NULL, NULL),
(76, 'https://product.hstatic.net/1000383440/product/dscf6066_5037cfac76a1466290a5dd60376a4ddd_master.jpg', 15, 0, NULL, NULL),
(77, 'https://product.hstatic.net/1000383440/product/dscf6070_86b084d3f7264ad0ab41fcae3b439786_master.jpg', 15, 0, NULL, NULL),
(78, 'https://product.hstatic.net/1000383440/product/dscf6042_9cde9c3fa1424646b2842b35498e8618_master.jpg', 16, 0, NULL, NULL),
(79, 'https://product.hstatic.net/1000383440/product/dscf6038_3ffe22253f624d47b6316b9157ba8fed_master.jpg', 16, 0, NULL, NULL),
(80, 'https://product.hstatic.net/1000383440/product/dscf6036_01e9b359fa0643c8b5d3c3d67427a603_master.jpg', 16, 0, NULL, NULL),
(81, 'https://product.hstatic.net/1000383440/product/dscf6039_e4fe5c2a232c44cda307d84c154b5097_master.jpg', 16, 0, NULL, NULL),
(82, 'https://product.hstatic.net/1000383440/product/dscf6044_94d7a609aeb04d83afc0bcae32542ee3_master.jpg', 16, 0, NULL, NULL),
(88, 'https://product.hstatic.net/1000383440/product/dscf9045_e64ee0b4c3b6440ebd5d51385d88e63d_master.jpg', 18, 0, NULL, NULL),
(89, 'https://product.hstatic.net/1000383440/product/dscf6095_5745e9cd5cca4e7db167067f0e930661_master.jpg', 18, 0, NULL, NULL),
(90, 'https://product.hstatic.net/1000383440/product/dscf9032_d7e7d14fe777457f8609e36dbba7fded_master.jpg', 18, 0, NULL, NULL),
(91, 'https://product.hstatic.net/1000383440/product/dscf6093_1d39c6d17d9544de994bfce0ccc2fe8f_master.jpg', 18, 0, NULL, NULL),
(92, 'https://product.hstatic.net/1000383440/product/dscf6091_ff49630728724c5bb6e8c40a4d76592e_master.jpg', 18, 0, NULL, NULL),
(93, 'https://product.hstatic.net/1000383440/product/dscf6092_cbc0aa4f24f04c3c8ed422bcb78a1b2e_master.jpg', 18, 0, NULL, NULL),
(94, 'https://product.hstatic.net/1000383440/product/dscf6094_20b518ce79a0469faccc57f6fba7fafa_master.jpg', 18, 0, NULL, NULL),
(95, 'https://product.hstatic.net/1000383440/product/dscf5320-23_d05ae1b9c1e7435088e84168003b2be5_master.jpg', 19, 0, NULL, NULL),
(96, 'https://product.hstatic.net/1000383440/product/dscf5301-4_3ff1f354671b40f99a4d08a226d70e33_master.jpg', 19, 0, NULL, NULL),
(97, 'https://product.hstatic.net/1000383440/product/dscf5303-6_4e5b901a054d4e13bb3eef410dc13967_master.jpg', 19, 0, NULL, NULL),
(98, 'https://product.hstatic.net/1000383440/product/dscf5306-9_5f139fa5dec74182a98f91dfa2416e13_master.jpg', 19, 0, NULL, NULL),
(99, 'https://product.hstatic.net/1000383440/product/dscf5304-7_1e5a6a3fb76d41de93ee82d32ae77dc8_master.jpg', 19, 0, NULL, NULL),
(100, 'https://product.hstatic.net/1000383440/product/dscf5305-8_38c5a1a1cf1d43cab3890c239b644bac_master.jpg', 19, 0, NULL, NULL),
(101, 'https://product.hstatic.net/1000383440/product/dscf4656_ec5aa2c9bf2b49b9b027a22b4f874970_master.jpg', 20, 0, NULL, NULL),
(102, 'https://product.hstatic.net/1000383440/product/dscf4665_71335b11b9df44098870fb605fca6524_master.jpg', 20, 0, NULL, NULL),
(103, 'https://product.hstatic.net/1000383440/product/dscf4657_f9b0b2a6435944aa9928f808fdbd25d7_master.jpg', 20, 0, NULL, NULL),
(104, 'https://product.hstatic.net/1000383440/product/dscf4661_f8f0be66a3c0409c9c2ccf04925a2d21_master.jpg', 20, 0, NULL, NULL),
(105, 'https://product.hstatic.net/1000383440/product/dscf4660_19d053756a384ec094b97f96fed0e3f2_master.jpg', 20, 0, NULL, NULL),
(106, 'https://product.hstatic.net/1000383440/product/dscf6873_7b76b8bcb35a40f6929d883fd56ba00f_master.jpg', 21, 0, NULL, NULL),
(107, 'https://product.hstatic.net/1000383440/product/dscf6871_9245d2a648854ee48529bf28371ef87b_master.jpg', 21, 0, NULL, NULL),
(108, 'https://product.hstatic.net/1000383440/product/dscf6870_1d2401591a914db88dfaf86667311e6f_master.jpg', 21, 0, NULL, NULL),
(109, 'https://product.hstatic.net/1000383440/product/dscf6872_5ff803518dc14fe0bedc57a44a977e1f_master.jpg', 21, 0, NULL, NULL),
(110, 'https://product.hstatic.net/1000383440/product/dscf6867_ba1d3662b17e4ffdaa52a930d3bcb140_master.jpg', 22, 0, NULL, NULL),
(111, 'https://product.hstatic.net/1000383440/product/dscf6869_a5b61280c86b4eed8a1101f5e9f411b8_master.jpg', 22, 0, NULL, NULL),
(112, 'https://product.hstatic.net/1000383440/product/dscf6868_35f6600ac4854f35aacce9f0677dc796_master.jpg', 22, 0, NULL, NULL),
(113, 'https://product.hstatic.net/1000383440/product/dscf6874_cc3df719705745609e00909841ee182f_master.jpg', 23, 0, NULL, NULL),
(114, 'https://product.hstatic.net/1000383440/product/dscf6875_29b2e7b4cbaf4c409898723400be3460_master.jpg', 23, 0, NULL, NULL),
(115, 'https://product.hstatic.net/1000383440/product/dscf6877_78e667b87a5142c6a13e20dccdb7ca4d_master.jpg', 23, 0, NULL, NULL),
(116, 'https://product.hstatic.net/1000383440/product/dscf6876_6d69c9cf9c2a42ca86fb8d18b54af04f_master.jpg', 23, 0, NULL, NULL),
(117, 'https://product.hstatic.net/1000383440/product/dscf6086_f854ca94ac604fbf8a7ddf92a4e098e7_master.jpg', 24, 0, NULL, NULL),
(118, 'https://product.hstatic.net/1000383440/product/dscf6087_3894bc21dbc04382ac37de0cc1ecea52_master.jpg', 24, 0, NULL, NULL),
(119, 'https://product.hstatic.net/1000383440/product/dscf6084_bb14fb6f45324d8093831932eca3a598_master.jpg', 24, 0, NULL, NULL),
(120, 'https://product.hstatic.net/1000383440/product/dscf6083_2eafdc89f2c04f97b73d2aedc42fd71c_master.jpg', 24, 0, NULL, NULL),
(121, 'https://product.hstatic.net/1000383440/product/_dsf1619_b4e2aaa136164f8caed81b98b13a05c6_master.jpg', 25, 0, NULL, NULL),
(122, 'https://product.hstatic.net/1000383440/product/_dsf1620_1f0cd4f9e720496b9744075c700674e9_master.jpg', 25, 0, NULL, NULL),
(123, 'https://product.hstatic.net/1000383440/product/_dsf1621_26b8bbdfc3ff44de825f892187ff6799_master.jpg', 25, 0, NULL, NULL),
(124, 'https://product.hstatic.net/1000383440/product/_dsf1622_ec30fc8abc1545a3a2ea0fa0aabd4e3b_master.jpg', 25, 0, NULL, NULL),
(125, 'https://product.hstatic.net/1000383440/product/dscf8690_3246178898234ee98dbe1d2351b22c7c_master.jpg', 26, 0, NULL, NULL),
(126, 'https://product.hstatic.net/1000383440/product/dscf8695_c74187a85f184d2a998d64202ff05f88_master.jpg', 26, 0, NULL, NULL),
(127, 'https://product.hstatic.net/1000383440/product/dscf8692_fc6a7d5ae4f1442a9fe408dc8b9d71c1_master.jpg', 26, 0, NULL, NULL),
(128, 'https://product.hstatic.net/1000383440/product/dscf8696_b9c53fb58ba94015beb8d66f41ed2606_master.jpg', 26, 0, NULL, NULL),
(129, 'https://product.hstatic.net/1000383440/product/dscf8702_ef09cb013e13451f8a265e839d738c3d_master.jpg', 26, 0, NULL, NULL),
(130, 'https://product.hstatic.net/1000383440/product/dscf8703_14c6e294ad964349b063ee5b88c7665c_master.jpg', 26, 0, NULL, NULL),
(131, 'https://product.hstatic.net/1000383440/product/a3_a2e0bb6ddbab496e8b8080c9e51a1196_master.jpg', 26, 0, NULL, NULL),
(132, 'https://product.hstatic.net/1000383440/product/dscf5454_be1e5e2329cd4d6a90792cf0c210bb73_master.jpg', 27, 0, NULL, NULL),
(133, 'https://product.hstatic.net/1000383440/product/dscf5458_2c97280524784ab181d2b568bf16ba5a_master.jpg', 27, 0, NULL, NULL),
(134, 'https://product.hstatic.net/1000383440/product/dscf5459_7839c899844241aa8c992e4e0d5e62b4_master.jpg', 27, 0, NULL, NULL),
(135, 'https://product.hstatic.net/1000383440/product/dscf5457_e7a93d29e49c4ad5bc203881589e391b_master.jpg', 27, 0, NULL, NULL),
(136, 'https://product.hstatic.net/1000383440/product/c0582aa8-1e98-4829-b867-378b11c43fc5_f087838e931c46a180370af995ff8d0b_master.jpg', 27, 0, NULL, NULL),
(137, 'https://product.hstatic.net/1000383440/product/f2b25af9-fee8-42a1-8099-4cd7d81cc99b_770cb1e4cf794f2ba7d5628546bc580d_master.jpg', 27, 0, NULL, NULL),
(138, 'https://product.hstatic.net/1000383440/product/dscf5340_ffd4427af4e9463889f108086bdaf2e5_master.jpg', 28, 0, NULL, NULL),
(139, 'https://product.hstatic.net/1000383440/product/dscf5343_9fd1e88a0bbf4b16b00e05d3a9d3a089_master.jpg', 28, 0, NULL, NULL),
(140, 'https://product.hstatic.net/1000383440/product/dscf5344_f93f3a85fdb84fb7912147ca871d7fa2_master.jpg', 28, 0, NULL, NULL),
(141, 'https://product.hstatic.net/1000383440/product/dscf5341_2f8b9364ff134505bd26df116905b272_master.jpg', 28, 0, NULL, NULL),
(142, 'https://product.hstatic.net/1000383440/product/dscf5342_808266f7d8df4239b0b29b1a0b1c10e0_master.jpg', 28, 0, NULL, NULL),
(143, 'https://product.hstatic.net/1000383440/product/a68ea509-23dd-488e-b4c3-fef9679d82cf_9b7b49dd2e2945ff86d307b662c80663_master.jpg', 29, 0, NULL, NULL),
(144, 'https://product.hstatic.net/1000383440/product/40d0447f-1078-42c6-859b-21a8cc7404a3_f0b1f597da0e4899bd424dec5b11c44a_master.jpg', 29, 0, NULL, NULL),
(145, 'https://product.hstatic.net/1000383440/product/2499aad8-91fe-448e-95b5-29b20bcb60cd_06a6f9d45f6b4d1baafe76ef89a697d2_master.jpg', 29, 0, NULL, NULL),
(146, 'https://product.hstatic.net/1000383440/product/24a24b85-f466-4372-a0a0-9e678fa35b52_950ef9b194fd47bd8cc7ad6c6ce6f6d4_master.jpg', 29, 0, NULL, NULL),
(147, 'https://product.hstatic.net/1000383440/product/36288a62-f2ed-46c3-899c-febb4ec0c574_0216ac8099dc47a3a56befd3f4eae5f6_master.jpg', 29, 0, NULL, NULL),
(153, 'https://product.hstatic.net/1000383440/product/dscf7041_a0de62ec3627495c8ea0cb0f5593e8be_master.jpg', 30, 0, NULL, NULL),
(154, 'https://product.hstatic.net/1000383440/product/dscf7037_ca858d3ab2f240ea9da5e86a554f26d1_master.jpg', 30, 0, NULL, NULL),
(155, 'https://product.hstatic.net/1000383440/product/dscf7044_bd2eda2500cb4b608098a2577beb0e27_master.jpg', 30, 0, NULL, NULL),
(156, 'https://product.hstatic.net/1000383440/product/dscf7038_63b2e1bb3945481596056fe21ce44fd8_master.jpg', 30, 0, NULL, NULL),
(157, 'https://product.hstatic.net/1000383440/product/dscf7039_9db42950eed34f44af2f7b7002d6e75e_master.jpg', 30, 0, NULL, NULL),
(158, 'https://product.hstatic.net/1000383440/product/dscf6699_06477735050149aeaa34f17415550558_master.jpg', 31, 0, NULL, NULL),
(159, 'https://product.hstatic.net/1000383440/product/dscf6700_a9cf577288974e18ab3f0cd8eaacacb1_master.jpg', 31, 0, NULL, NULL),
(160, 'https://product.hstatic.net/1000383440/product/dscf6703_7e37ec92f1c1492680a7cf2bfafdf453_master.jpg', 31, 0, NULL, NULL),
(161, 'https://product.hstatic.net/1000383440/product/dscf6702_2c0ed8f2181b42b6ac854d5d92d88bcb_master.jpg', 31, 0, NULL, NULL),
(162, 'https://product.hstatic.net/1000383440/product/2cd95929-0ea5-43fa-a55d-8463c4cb1ace_49d915544a074fecab986e212b8de9f4_master.jpg', 32, 0, NULL, NULL),
(163, 'https://product.hstatic.net/1000383440/product/dscf7158_c3b150fbeab94033b690d7fa57c83b31_master.jpg', 32, 0, NULL, NULL),
(164, 'https://product.hstatic.net/1000383440/product/dscf7153_696ddff129714c2b9e10cabb91d3338e_master.jpg', 32, 0, NULL, NULL),
(165, 'https://product.hstatic.net/1000383440/product/dscf7155_417fc4fbaf8243f3b2c2374c09000180_master.jpg', 32, 0, NULL, NULL),
(166, 'https://product.hstatic.net/1000383440/product/dscf7156_40297b094d5c4d9db5e5875f85561387_master.jpg', 32, 0, NULL, NULL),
(167, 'https://product.hstatic.net/1000383440/product/dscf6453_cdc4e3ddb2a942f896ac34a01a3e2375_master.jpg', 33, 0, NULL, NULL),
(168, 'https://product.hstatic.net/1000383440/product/dscf6451_b9708d49087c46fe836e4e81ba50fb54_master.jpg', 33, 0, NULL, NULL),
(169, 'https://product.hstatic.net/1000383440/product/dscf6452_93d62afa38f8442c8049bdf5fc7f1bec_master.jpg', 33, 0, NULL, NULL),
(170, 'https://product.hstatic.net/1000383440/product/dscf6454_f41b2cf320394eb69396ba6c03f82aa0_master.jpg', 33, 0, NULL, NULL),
(171, 'https://product.hstatic.net/1000383440/product/dscf6463_0a0e56e28ea14423bb64b3a4ac309954_master.jpg', 34, 0, NULL, NULL),
(172, 'https://product.hstatic.net/1000383440/product/dscf6464_c0a4c8290a664283bcaf308251cba740_master.jpg', 34, 0, NULL, NULL),
(173, 'https://product.hstatic.net/1000383440/product/dscf6465_da90e2ca88134c6ab471c74f9c7bb21d_master.jpg', 34, 0, NULL, NULL),
(174, 'https://product.hstatic.net/1000383440/product/dscf6466_fbafa31e5d7d42268ba00a2893c208c3_master.jpg', 34, 0, NULL, NULL),
(175, 'https://product.hstatic.net/1000383440/product/dscf6455_b5c0f45d8474484d9afd3f1de2615f89_master.jpg', 35, 0, NULL, NULL),
(176, 'https://product.hstatic.net/1000383440/product/dscf6457_2c75a0b7649c4ad69bdd3a9432fda8c8_master.jpg', 35, 0, NULL, NULL),
(177, 'https://product.hstatic.net/1000383440/product/dscf6456_ccbb6e43b3c94e4c8da72a995ed750fe_master.jpg', 35, 0, NULL, NULL),
(178, 'https://product.hstatic.net/1000383440/product/dscf6459_39300d886f684bfaad9179f07ddb495c_master.jpg', 35, 0, NULL, NULL),
(179, 'https://product.hstatic.net/1000383440/product/dscf6226_c3ad7f7fbe224786a32e407aa0eb931b_master.jpg', 37, 0, NULL, NULL),
(180, 'https://product.hstatic.net/1000383440/product/dscf6223_2e0108703e564cc48f41287cf6f8dcd4_master.jpg', 37, 0, NULL, NULL),
(181, 'https://product.hstatic.net/1000383440/product/dscf6225_b5a2da6e3451449fa933893c77e37160_master.jpg', 37, 0, NULL, NULL),
(182, 'https://product.hstatic.net/1000383440/product/dscf6224_be4819305b67460fa380f8ae017fb0f5_master.jpg', 37, 0, NULL, NULL),
(183, 'https://product.hstatic.net/1000383440/product/dscf6883_89a7a84ce0424351ad24fa89e431ccc0_master.jpg', 38, 0, NULL, NULL),
(184, 'https://product.hstatic.net/1000383440/product/dscf6885_79d906953e49451c855ee67b8a8a9e37_master.jpg', 38, 0, NULL, NULL),
(185, 'https://product.hstatic.net/1000383440/product/dscf6884_1e17103d46dd4ca9b1a4189a1f90808e_master.jpg', 38, 0, NULL, NULL),
(186, 'https://product.hstatic.net/1000383440/product/dscf6886_02ea9e0eb0e74eafbb748e899c0d14ea_master.jpg', 38, 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2023_07_14_010210_create_products_table', 1),
(6, '2023_07_14_010457_create_comments_table', 1),
(7, '2023_07_14_010536_create_categories_table', 2),
(8, '2023_07_14_010601_create_sizes_table', 2),
(9, '2023_07_14_010623_create_customers_table', 2),
(10, '2023_07_14_010638_create_colors_table', 2),
(11, '2023_07_14_010656_create_images_table', 2),
(12, '2023_07_14_010942_create_orders_table', 2),
(13, '2023_07_14_010952_create_order_details_table', 2),
(14, '2023_07_17_160523_create_brands_table', 2),
(15, '2023_07_19_173127_edit_product_table', 3),
(16, '2023_08_19_181911_edit_order_table', 4);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `Total` int(11) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `address` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `Status` tinyint(3) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `fullname` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `Total`, `phone`, `address`, `email`, `Status`, `customer_id`, `user_id`, `created_at`, `updated_at`, `fullname`) VALUES
(11, 2550000, '19001008', 'Ha Dong', 'abc@gmail.com', 1, 14, 1, '2023-09-19 10:54:10', '2023-09-19 10:55:25', 'nlta');

-- --------------------------------------------------------

--
-- Table structure for table `order_details`
--

CREATE TABLE `order_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `ProductName` varchar(255) NOT NULL,
  `size_id` bigint(20) UNSIGNED DEFAULT NULL,
  `SizeName` varchar(30) NOT NULL,
  `color_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ColorName` varchar(30) DEFAULT NULL,
  `Price` int(11) NOT NULL,
  `Quantity` int(11) NOT NULL,
  `TotalPrice` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_details`
--

INSERT INTO `order_details` (`id`, `order_id`, `product_id`, `ProductName`, `size_id`, `SizeName`, `color_id`, `ColorName`, `Price`, `Quantity`, `TotalPrice`, `created_at`, `updated_at`) VALUES
(7, 11, 1, 'Nike Air Force 1 Impact Next Nature ‘White Royal’', NULL, '40.5', NULL, NULL, 2550000, 1, 2550000, '2023-09-19 10:54:10', '2023-09-19 10:54:10');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ProductName` varchar(255) NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `brand_id` bigint(20) UNSIGNED NOT NULL,
  `ProductDescription` text NOT NULL,
  `ProductStatus` tinyint(3) UNSIGNED NOT NULL,
  `Featured` varchar(200) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `Price` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `ProductName`, `category_id`, `brand_id`, `ProductDescription`, `ProductStatus`, `Featured`, `created_at`, `updated_at`, `Price`) VALUES
(1, 'Nike Air Force 1 Impact Next Nature ‘White Royal’', 1, 2, 'Sự hòa quyện tinh tế giữa trắng tinh khôi và xanh lam, tạo nên sự sang trọng và tự nhiên cho đôi giày đẳng cấp này. Thiết kế cổ điển, phong cách độc đáo, đem lại vẻ đẹp nổi bật và sự thoải mái cho người dùng.\n\n\n\n\n', 1, '', NULL, NULL, 2550000),
(2, 'Nike Air Force 1 Low ’07 LX Mica Green Coconut Milk', 1, 2, 'Màu xanh lá cây \"Mica Green\" hòa quyện với \"Coconut Milk\", tạo nên vẻ tinh tế và thời trang cho đôi giày Nike Air Force 1 phiên bản \'07 LX. Thiết kế cổ điển kết hợp với sự thoải mái vượt trội, mang đến sự trải nghiệm đáng giá cho người dùng.', 1, '', NULL, NULL, 2950000),
(3, 'Nike Air Force 1 ’07 LX Low Team Gold', 1, 2, 'Màu \"Team Gold\" tôn lên vẻ sang trọng của đôi giày Nike Air Force 1 phiên bản \'07 LX. Thiết kế cổ điển với gam màu đẹp mắt, phù hợp với nhiều phong cách thời trang. Sự kết hợp giữa truyền thống và hiện đại, mang lại sự tự tin và phong cách cho người sử dụng.', 1, '', NULL, NULL, 2950000),
(4, 'Nike Dunk Low Arizona State', 1, 2, 'Phiên bản Nike Dunk Low được lấy cảm hứng từ trường đại học Arizona State. Thiết kế tối giản với gam màu trắng và vàng, thể hiện tinh thần và niềm tự hào về trường đại học. Đôi giày đẳng cấp và phong cách, phù hợp cho cả những người yêu thể thao và thời trang.', 1, '', NULL, NULL, 2850000),
(5, 'Nike Jordan 1 Mid SE ‘Orange Suede’', 1, 2, 'Đôi giày Jordan 1 Mid SE phiên bản \'Orange Suede\' mang đến phong cách mạnh mẽ và cá tính. Thiết kế màu cam cam kết hợp với chất liệu da lộn, tạo nên sự độc đáo và nổi bật. Đế cao su và công nghệ Air-Sole cho sự thoải mái và hỗ trợ tuyệt vời khi sử dụng. Phù hợp cho những ai yêu thích phong cách thể thao và đam mê sneaker.', 1, '', NULL, NULL, 2990000),
(6, 'Nike Air Jordan 1 Low Lucky Green', 1, 2, 'Đôi giày Air Jordan 1 Low phiên bản \'Lucky Green\' mang đến phong cách sành điệu và may mắn. Thiết kế màu xanh lá cây tươi sáng với chi tiết màu trắng và đen, tạo điểm nhấn hoàn hảo. Đế cao su cùng công nghệ Air-Sole cho cảm giác thoải mái và hỗ trợ tốt. Đây là lựa chọn hoàn hảo cho những người yêu thích sneaker và thích khẳng định phong cách độc đáo.', 1, '', NULL, NULL, 3250000),
(7, 'Nike W Air Force 1 Low Shadow Sail Tan', 1, 2, 'Phiên bản Nike Air Force 1 Low dành riêng cho phái nữ với tên gọi \"Shadow Sail Tan\". Thiết kế độc đáo với lớp phủ đặc biệt \"Shadow\" tạo cảm giác chiều sâu cho giày. Màu \"Sail Tan\" tinh tế kết hợp với chất liệu da và vải, tạo nên sự thú vị và sang trọng. Đế cao su và công nghệ Air-Sole mang lại cảm giác thoải mái và đáng tin cậy. Phù hợp cho những phụ nữ yêu thích thời trang và sẵn lòng nổi bật.', 1, '', NULL, NULL, 2950000),
(8, 'Nike Court Legacy White Desert Ochre Next Nature', 1, 2, 'Đôi giày Nike Court Legacy phiên bản \"White Desert Ochre Next Nature\" mang đến sự pha trộn giữa phong cách cổ điển và hiện đại. Màu trắng trang nhã kết hợp với gam màu \"Desert Ochre\" tự nhiên, tạo nên điểm nhấn độc đáo. Thiết kế chất liệu da và vải cùng đế cao su cho sự thoải mái và độ bền. Đôi giày phù hợp cho những người yêu thích sự kết hợp giữa cổ điển và hiện đại trong thời trang.', 1, '', NULL, NULL, 1600000),
(9, 'Nike Dunk Low Black White Red Size', 1, 2, 'Phiên bản Nike Dunk Low với màu sắc cơ bản là đen, trắng và đỏ. Thiết kế tối giản với gam màu hài hòa, tạo nên sự truyền thống và phong cách. Đế cao su cùng công nghệ tiện ích cho sự thoải mái và độ bền. Kích cỡ đa dạng, phù hợp với nhiều người yêu thích sneaker và thời trang đơn giản.', 1, '', NULL, NULL, 3450000),
(10, 'Nike Dunk Low ‘Team Gold’', 1, 2, 'Đôi giày Nike Dunk Low phiên bản \'Team Gold\' mang đến sự pha trộn giữa màu vàng rực rỡ và gam trắng thanh lịch. Thiết kế tối giản với chất liệu da và vải, tạo nên điểm nhấn độc đáo và phong cách thời trang. Đế cao su cùng công nghệ tiện ích cho sự thoải mái và hỗ trợ tốt. Đây là lựa chọn hoàn hảo cho những ai yêu thích sneaker và muốn thể hiện phong cách cá nhân mạnh mẽ.', 1, '', NULL, NULL, 3350000),
(11, 'Nike Dunk Low Retro ‘White Pure Platinum’', 1, 2, 'Phiên bản Nike Dunk Low Retro với màu sắc chủ đạo là trắng và platina tinh khiết. Thiết kế đơn giản và tinh tế với sự kết hợp hài hòa của hai gam màu này, tạo nên vẻ đẹp thanh lịch và hiện đại. Đế cao su cùng công nghệ tiện ích cho sự thoải mái và độ bền. Đôi giày phù hợp cho những người yêu thích phong cách thời trang đơn giản và sang trọng.', 1, '', NULL, NULL, 3350000),
(12, 'Nike Air Jordan 1 Low SE Reverse Ice Blue', 1, 2, 'Đôi giày Nike Air Jordan 1 Low phiên bản \'Reverse Ice Blue\' mang đến sự tươi mát và nổi bật với gam màu xanh da trời. Thiết kế độc đáo với sự kết hợp của da và chất liệu cao cấp, tạo nên vẻ đẹp hiện đại và phong cách. Đế cao su cùng công nghệ Air-Sole cho sự thoải mái và hỗ trợ tốt khi sử dụng. Đôi giày phù hợp cho những người yêu thích sneaker và muốn tạo dấu ấn riêng biệt.', 1, '', NULL, NULL, 3750000),
(13, 'Nike Air Force 1 Shadow White Metallic Silver', 1, 2, 'Đôi giày Nike Air Force 1 Shadow phiên bản \'White Metallic Silver\' mang đến sự trắng tinh khôi và sự lấp lánh của màu bạc. Thiết kế đặc biệt với phong cách đôi giày phản chiếu, tạo nên vẻ đẹp độc đáo và ấn tượng. Đế cao su và công nghệ Air-Sole cho sự thoải mái và hỗ trợ tốt. Đôi giày phù hợp cho những người yêu thích sneaker và muốn tạo dấu ấn cá nhân trong thời trang.', 1, '', NULL, NULL, 2750000),
(14, 'Nike Air Jordan 1 Low GS Light Madder Root', 1, 2, ' Đôi giày Nike Air Jordan 1 Low phiên bản GS với màu \"Light Madder Root\" mang đến sự dịu dàng và nữ tính. Thiết kế với gam màu ấm áp và đầy cuốn hút, tạo nên vẻ đẹp thanh lịch và cá tính. Chất liệu da và vải cao cấp, đế cao su và công nghệ Air-Sole mang lại sự thoải mái và độ bền. Đôi giày phù hợp cho những nàng trẻ trung và đam mê thời trang.', 1, '', NULL, NULL, 2550000),
(15, 'Nike Air Force 1 ’07 ‘Triple Swoosh’', 1, 2, 'Đôi giày Nike Air Force 1 phiên bản \'07\' với thiết kế \'Triple Swoosh\', ba dấu Swoosh đặc trưng tạo nên điểm nhấn độc đáo. Màu sắc trắng trang nhã kết hợp với chất liệu da và vải, tạo nên vẻ đẹp đơn giản và phong cách. Đế cao su và công nghệ Air-Sole mang lại sự thoải mái và hỗ trợ tốt. Đôi giày phù hợp cho những người yêu thích sneaker và muốn thể hiện phong cách thời trang độc đáo.', 1, '', NULL, NULL, 2950000),
(16, 'Nike Air Jordan 1 Retro High OG White Stealth', 1, 2, 'Đôi giày Nike Air Jordan 1 phiên bản Retro High OG với màu \"White Stealth\" mang đến vẻ trắng tinh khôi và sự bí ẩn. Thiết kế cao cấp với chất liệu da và vải, cùng với họa tiết đặc trưng Swoosh, tạo nên vẻ đẹp thanh lịch và độc đáo. Đế cao su và công nghệ Air-Sole cho sự thoải mái và hỗ trợ tốt. Đôi giày phù hợp cho những người yêu thích sneaker và đam mê phong cách thể thao.', 1, '', NULL, NULL, 4250000),
(18, 'Nike Dunk Low Industrial Blue Sashiko', 1, 2, '', 1, '', NULL, NULL, 3550000),
(19, 'Nike Air Jordan 1 Low Lucky Green', 1, 2, '', 1, '', NULL, NULL, 3250000),
(20, 'Nike Air Jordan 1 Low UNC Grey', 1, 2, '', 1, '', NULL, NULL, 4550000),
(21, 'NIKE CALM SLIDE BLACK', 2, 17, '', 1, '', NULL, NULL, 1500000),
(22, 'NIKE CALM SLIDE SESAME', 2, 17, '', 1, '', NULL, NULL, 1500000),
(23, 'NIKE CALM SLIDE SAIL', 2, 17, '', 1, '', NULL, NULL, 1500000),
(24, 'Adidas Adilette Comfort Since 1972 Green', 2, 10, '', 1, '', NULL, NULL, 900000),
(25, ' Adidas Adilette 22 Slides Crystal White', 2, 10, '', 1, '', NULL, NULL, 1650000),
(26, 'Adidas Adilette Shower Slides Shadow Navy', 2, 10, '', 1, '', NULL, NULL, 890000),
(27, 'Adidas Adilette Slide Shower White', 2, 10, '', 1, '', NULL, NULL, 590000),
(28, 'ADIDAS ADILETTE TND SLIDES WHITE/ GREEN', 2, 10, '', 1, '', NULL, NULL, 660000),
(29, 'ÁO THUN NEW ERA POLO BEGIE', 3, 19, '', 1, '', NULL, NULL, 580000),
(30, 'Áo Thun NEW ERA COOPERSTOWN LOS ANGELES ANGELS GREIGE REGULAR FIT', 3, 19, '', 1, '', NULL, NULL, 439000),
(31, 'QUẦN SHORT NEW ERA - MLB LOGO SET UP', 3, 19, '', 1, '', NULL, NULL, 450000),
(32, 'ÁO THUN NEW ERA LOGO', 3, 19, '', 1, '', NULL, NULL, 439000),
(33, 'Áo Thun New Era Heavy Cotton New York Yankees Black', 3, 19, '', 1, '', NULL, NULL, 439000),
(34, 'Quần Short New Era Essentials Cargo Black', 3, 19, '', 1, '', NULL, NULL, 450000),
(35, 'Áo Thun New Era Monogram New York Yankees Nâu', 3, 19, '', 1, '', NULL, NULL, 550000),
(37, 'Áo Thun New Era NY Yankee Campus WHITE', 3, 19, '', 1, '', NULL, NULL, 439000),
(38, 'Adidas ULTRABOOST LIGHT', 1, 4, '', 1, '', NULL, NULL, 2580000);

-- --------------------------------------------------------

--
-- Table structure for table `sizes`
--

CREATE TABLE `sizes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `SizeName` varchar(255) NOT NULL,
  `SizeDescription` varchar(255) DEFAULT NULL,
  `Quantity` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sizes`
--

INSERT INTO `sizes` (`id`, `product_id`, `SizeName`, `SizeDescription`, `Quantity`, `created_at`, `updated_at`) VALUES
(1, 1, '40.5', '', 198, NULL, '2023-09-19 10:54:10'),
(2, 1, '41', '', 15, NULL, NULL),
(3, 1, '42', '', 0, NULL, NULL),
(4, 1, '42.5', '', 0, NULL, NULL),
(5, 1, '43', '', 0, NULL, NULL),
(6, 1, '44', '', 2, NULL, '2023-09-18 11:49:00'),
(7, 2, '40.5', '', 20, NULL, NULL),
(8, 2, '41', '', 20, NULL, NULL),
(9, 2, '42', '', 20, NULL, NULL),
(10, 2, '42.5', '', 20, NULL, NULL),
(11, 2, '43', '', 20, NULL, NULL),
(12, 2, '44', '', 20, NULL, NULL),
(13, 3, '40', '', 20, NULL, NULL),
(14, 3, '40.5', '', 20, NULL, NULL),
(15, 3, '42', '', 20, NULL, NULL),
(16, 3, '43', '', 20, NULL, NULL),
(17, 4, '41', '', 20, NULL, NULL),
(18, 4, '42', '', 20, NULL, NULL),
(19, 4, '42.5', '', 20, NULL, NULL),
(20, 4, '43', '', 20, NULL, NULL),
(21, 4, '44', '', 20, NULL, NULL),
(22, 5, '36', '', 20, NULL, NULL),
(23, 5, '36.5', '', 20, NULL, NULL),
(24, 5, '37.5', '', 20, NULL, NULL),
(25, 6, '36', '', 20, NULL, NULL),
(26, 6, '36.5', '', 20, NULL, NULL),
(27, 6, '38', '', 20, NULL, NULL),
(28, 6, '38.5', '', 20, NULL, NULL),
(29, 6, '39', '', 20, NULL, NULL),
(30, 6, '40', '', 20, NULL, NULL),
(31, 7, '36.5', '', 20, NULL, NULL),
(32, 7, '37.5', '', 20, NULL, NULL),
(33, 7, '38', '', 20, NULL, NULL),
(34, 7, '38.5', '', 20, NULL, NULL),
(35, 7, '40', '', 20, NULL, NULL),
(36, 7, '40.5', '', 20, NULL, NULL),
(37, 7, '41', '', 20, NULL, NULL),
(38, 7, '42', '', 20, NULL, NULL),
(39, 8, '36', '', 20, NULL, NULL),
(40, 8, '37.5', '', 20, NULL, NULL),
(41, 8, '38', '', 20, NULL, NULL),
(42, 8, '38.5', '', 20, NULL, NULL),
(43, 8, '40', '', 20, NULL, NULL),
(44, 8, '41', '', 20, NULL, NULL),
(45, 8, '43', '', 20, NULL, NULL),
(46, 8, '44', '', 20, NULL, NULL),
(47, 9, '40', '', 20, NULL, NULL),
(48, 9, '40.5', '', 20, NULL, NULL),
(49, 9, '41', '', 20, NULL, NULL),
(50, 9, '42', '', 20, NULL, NULL),
(51, 9, '42.5', '', 20, NULL, NULL),
(52, 9, '43', '', 20, NULL, NULL),
(53, 9, '44', '', 20, NULL, NULL),
(54, 10, '40.5', '', 20, NULL, NULL),
(55, 10, '41', '', 20, NULL, NULL),
(56, 10, '40', '', 20, NULL, NULL),
(57, 10, '43', '', 20, NULL, NULL),
(58, 10, '42', '', 20, NULL, NULL),
(59, 10, '42.5', '', 20, NULL, NULL),
(60, 10, '44', '', 20, NULL, NULL),
(61, 11, '40', '', 20, NULL, NULL),
(62, 11, '40.5', '', 20, NULL, NULL),
(63, 11, '41', '', 20, NULL, NULL),
(64, 11, '42', '', 20, NULL, NULL),
(65, 11, '42.5', '', 20, NULL, NULL),
(66, 11, '43', '', 20, NULL, NULL),
(67, 11, '44', '', 20, NULL, NULL),
(68, 12, '36', '', 20, NULL, NULL),
(69, 12, '36.5', '', 20, NULL, NULL),
(70, 12, '37.5', '', 20, NULL, NULL),
(71, 12, '38', '', 20, NULL, NULL),
(72, 12, '39', '', 20, NULL, NULL),
(73, 13, '37.5', '', 20, NULL, NULL),
(74, 13, '38.5', '', 20, NULL, NULL),
(75, 13, '39', '', 20, NULL, NULL),
(76, 13, '40', '', 20, NULL, NULL),
(77, 14, '36', '', 20, NULL, NULL),
(78, 14, '36.5', '', 20, NULL, NULL),
(79, 14, '37.5', '', 20, NULL, NULL),
(80, 14, '38', '', 20, NULL, NULL),
(81, 14, '38.5', '', 20, NULL, NULL),
(82, 15, '40.5', '', 20, NULL, NULL),
(83, 15, '42.5', '', 20, NULL, NULL),
(84, 15, '43', '', 20, NULL, NULL),
(85, 16, '40', '', 20, NULL, NULL),
(86, 16, '40.5', '', 20, NULL, NULL),
(87, 16, '41', '', 20, NULL, NULL),
(88, 16, '42', '', 20, NULL, NULL),
(89, 16, '42.5', '', 20, NULL, NULL),
(90, 16, '43', '', 20, NULL, NULL),
(91, 16, '44', '', 20, NULL, NULL),
(96, 18, '40', '', 20, NULL, NULL),
(97, 18, '40.5', '', 20, NULL, NULL),
(98, 18, '42.5', '', 20, NULL, NULL),
(99, 19, '41', '', 20, NULL, NULL),
(100, 19, '42', '', 20, NULL, NULL),
(101, 19, '42.5', '', 20, NULL, NULL),
(102, 19, '43', '', 20, NULL, NULL),
(103, 19, '44', '', 20, NULL, NULL),
(104, 20, '41', '', 20, NULL, NULL),
(105, 20, '43', '', 20, NULL, NULL),
(106, 20, '44', '', 20, NULL, NULL),
(107, 21, '38', '', 19, NULL, '2023-09-19 11:29:04'),
(108, 21, '40.5', '', 20, NULL, NULL),
(109, 22, '36.5', '', 20, NULL, NULL),
(110, 22, '39', '', 20, NULL, NULL),
(111, 23, '36.5', '', 20, NULL, NULL),
(112, 23, '38', '', 20, NULL, NULL),
(113, 23, '39', '', 20, NULL, NULL),
(114, 23, '40.5', '', 20, NULL, NULL),
(115, 23, '43', '', 20, NULL, NULL),
(116, 23, '44', '', 20, NULL, NULL),
(117, 24, '40.5', '', 20, NULL, NULL),
(118, 24, '42', '', 20, NULL, NULL),
(119, 24, '43', '', 20, NULL, NULL),
(120, 24, '44.5', '', 20, NULL, NULL),
(121, 25, '38', '', 20, NULL, NULL),
(122, 25, '39', '', 20, NULL, NULL),
(123, 25, '40.5', '', 20, NULL, NULL),
(124, 25, '43', '', 20, NULL, NULL),
(125, 25, '44.5', '', 20, NULL, NULL),
(126, 26, '38', '', 20, NULL, NULL),
(127, 27, '37', '', 20, NULL, NULL),
(128, 27, '38', '', 20, NULL, NULL),
(129, 27, '39', '', 20, NULL, NULL),
(130, 27, '40.5', '', 20, NULL, NULL),
(131, 27, '42', '', 20, NULL, NULL),
(132, 28, '42', '', 20, NULL, NULL),
(133, 28, '43', '', 20, NULL, NULL),
(134, 29, 'S', '', 20, NULL, NULL),
(135, 29, 'M', '', 20, NULL, NULL),
(136, 29, 'L', '', 20, NULL, NULL),
(137, 29, 'XL', '', 20, NULL, NULL),
(138, 30, 'S', '', 20, NULL, NULL),
(139, 30, 'M', '', 20, NULL, NULL),
(140, 30, 'L', '', 20, NULL, NULL),
(141, 30, 'XL', '', 20, NULL, NULL),
(142, 31, 'S', '', 20, NULL, NULL),
(143, 31, 'M', '', 20, NULL, NULL),
(144, 31, 'L', '', 20, NULL, NULL),
(145, 31, 'XL', '', 20, NULL, NULL),
(146, 32, 'S', '', 20, NULL, NULL),
(147, 32, 'M', '', 20, NULL, NULL),
(148, 32, 'L', '', 20, NULL, NULL),
(149, 32, 'XL', '', 20, NULL, NULL),
(150, 33, 'M', '', 20, NULL, NULL),
(151, 33, 'L', '', 20, NULL, NULL),
(152, 33, 'XL', '', 20, NULL, NULL),
(153, 34, 'S', '', 20, NULL, NULL),
(154, 34, 'M', '', 20, NULL, NULL),
(155, 34, 'L', '', 20, NULL, NULL),
(156, 35, 'S', '', 20, NULL, NULL),
(157, 35, 'M', '', 20, NULL, NULL),
(158, 35, 'L', '', 20, NULL, NULL),
(159, 35, 'XL', '', 20, NULL, NULL),
(160, 37, 'S', '', 20, NULL, NULL),
(161, 37, 'M', '', 20, NULL, NULL),
(162, 37, 'L', '', 20, NULL, NULL),
(163, 37, 'XL', '', 20, NULL, NULL),
(164, 38, '40.5', '', 20, NULL, NULL),
(165, 38, '41', '', 20, NULL, NULL),
(166, 38, '42', '', 20, NULL, NULL),
(167, 38, '42.5', '', 20, NULL, NULL),
(168, 38, '43', '', 20, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `level` tinyint(4) NOT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `level`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Tuan Anh', 'admin@gmail.com', NULL, 1, '$2y$10$kf7pIV3daUEjJ/gnDlY..OMksyxasCKctjdt1/./GGD.b93sz2YfK', NULL, NULL, NULL),
(3, 'Nhat Anh', 'na123@gmail.com', NULL, 0, '$2y$10$M9HAznHKcEW5rg5ameIPjOh6tWWL7IhepJVIWtM7IEes/0PHXmaMC', NULL, '2023-09-06 09:56:10', '2023-09-19 11:17:19');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_brand_cate_id` (`category_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `colors`
--
ALTER TABLE `colors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_comment_product_id` (`product_id`),
  ADD KEY `fk_comment_customer_id` (`customer_id`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `images`
--
ALTER TABLE `images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_img_product_id` (`product_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_order_customer_id` (`customer_id`),
  ADD KEY `fk_order_user_id` (`user_id`);

--
-- Indexes for table `order_details`
--
ALTER TABLE `order_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_order_detail_customer_id` (`product_id`),
  ADD KEY `fk_order_detail_size_id` (`size_id`),
  ADD KEY `fk_order_detail_order_id` (`order_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_product_cate_id` (`category_id`),
  ADD KEY `fk_product_brand_id` (`brand_id`);

--
-- Indexes for table `sizes`
--
ALTER TABLE `sizes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_size_product_id` (`product_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `colors`
--
ALTER TABLE `colors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `images`
--
ALTER TABLE `images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=193;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `order_details`
--
ALTER TABLE `order_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `sizes`
--
ALTER TABLE `sizes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=170;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `brands`
--
ALTER TABLE `brands`
  ADD CONSTRAINT `fk_brand_cate_id` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);

--
-- Constraints for table `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `fk_comment_customer_id` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`),
  ADD CONSTRAINT `fk_comment_product_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- Constraints for table `images`
--
ALTER TABLE `images`
  ADD CONSTRAINT `fk_img_product_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_order_customer_id` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`),
  ADD CONSTRAINT `fk_order_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `order_details`
--
ALTER TABLE `order_details`
  ADD CONSTRAINT `fk_order_detail_customer_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `fk_order_detail_order_id` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `fk_order_detail_size_id` FOREIGN KEY (`size_id`) REFERENCES `sizes` (`id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_product_brand_id` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`),
  ADD CONSTRAINT `fk_product_cate_id` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);

--
-- Constraints for table `sizes`
--
ALTER TABLE `sizes`
  ADD CONSTRAINT `fk_size_product_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
