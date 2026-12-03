-- MySQL dump 10.13  Distrib 8.4.3, for Win64 (x86_64)
--
-- Host: localhost    Database: gearora
-- ------------------------------------------------------
-- Server version	8.4.3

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
-- Table structure for table `aturan_rekomendasi`
--

DROP TABLE IF EXISTS `aturan_rekomendasi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aturan_rekomendasi` (
  `id_aturan` int unsigned NOT NULL AUTO_INCREMENT,
  `id_user` int unsigned DEFAULT NULL,
  `nama_paket` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tujuan_kegiatan` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `jenis_aktivitas` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `durasi_min` int NOT NULL DEFAULT '1',
  `durasi_max` int NOT NULL DEFAULT '2',
  `peserta_min` int NOT NULL DEFAULT '1',
  `peserta_max` int NOT NULL DEFAULT '4',
  PRIMARY KEY (`id_aturan`),
  KEY `aturan_rekomendasi_id_user_foreign` (`id_user`),
  CONSTRAINT `aturan_rekomendasi_id_user_foreign` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aturan_rekomendasi`
--

LOCK TABLES `aturan_rekomendasi` WRITE;
/*!40000 ALTER TABLE `aturan_rekomendasi` DISABLE KEYS */;
INSERT INTO `aturan_rekomendasi` VALUES (1,1,'GUNUNG PRAU (2.590 MDPL) · 2H1M · 4 ORANG','GUNUNG PRAU (2.590 MDPL)','Pendakian Gunung',2,2,4,4),(2,1,'GUNUNG SLAMET (3.428 MDPL) · 3H2M · 4 ORANG','GUNUNG SLAMET (3.428 MDPL)','Pendakian Gunung',3,3,4,4);
/*!40000 ALTER TABLE `aturan_rekomendasi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detail_pemesanan`
--

DROP TABLE IF EXISTS `detail_pemesanan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detail_pemesanan` (
  `id_detail` int unsigned NOT NULL AUTO_INCREMENT,
  `id_pemesanan` int unsigned NOT NULL,
  `id_produk` int unsigned NOT NULL,
  `ukuran_dipilih` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `jumlah` int NOT NULL DEFAULT '1',
  `harga_satuan` decimal(10,2) NOT NULL DEFAULT '0.00',
  `subtotal` decimal(10,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id_detail`),
  KEY `detail_pemesanan_id_pemesanan_foreign` (`id_pemesanan`),
  KEY `detail_pemesanan_id_produk_foreign` (`id_produk`),
  CONSTRAINT `detail_pemesanan_id_pemesanan_foreign` FOREIGN KEY (`id_pemesanan`) REFERENCES `pemesanan` (`id_pemesanan`) ON DELETE CASCADE,
  CONSTRAINT `detail_pemesanan_id_produk_foreign` FOREIGN KEY (`id_produk`) REFERENCES `produk` (`id_produk`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detail_pemesanan`
--

LOCK TABLES `detail_pemesanan` WRITE;
/*!40000 ALTER TABLE `detail_pemesanan` DISABLE KEYS */;
INSERT INTO `detail_pemesanan` VALUES (1,1,1,'4P',2,80000.00,1000000.00),(2,2,1,'4P',1,80000.00,80000.00),(3,3,2,'65L (M/L)',1,60000.00,180000.00),(4,4,4,'42',1,55000.00,110000.00),(5,5,6,'All-Size (Set Cookset)',1,25000.00,50000.00),(6,6,1,'2P',1,1250000.00,1250000.00),(7,7,4,'39',1,1120000.00,1120000.00),(8,8,3,'S',2,1450000.00,2900000.00),(9,9,2,'50L (S/M)',2,790000.00,1580000.00);
/*!40000 ALTER TABLE `detail_pemesanan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detail_rekomendasi`
--

DROP TABLE IF EXISTS `detail_rekomendasi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detail_rekomendasi` (
  `id_detail_rek` int unsigned NOT NULL AUTO_INCREMENT,
  `id_aturan` int unsigned NOT NULL,
  `id_produk` int unsigned NOT NULL,
  `ukuran_disarankan` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `jumlah_per_orang` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`id_detail_rek`),
  KEY `detail_rekomendasi_id_aturan_foreign` (`id_aturan`),
  KEY `detail_rekomendasi_id_produk_foreign` (`id_produk`),
  CONSTRAINT `detail_rekomendasi_id_aturan_foreign` FOREIGN KEY (`id_aturan`) REFERENCES `aturan_rekomendasi` (`id_aturan`) ON DELETE CASCADE,
  CONSTRAINT `detail_rekomendasi_id_produk_foreign` FOREIGN KEY (`id_produk`) REFERENCES `produk` (`id_produk`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detail_rekomendasi`
--

LOCK TABLES `detail_rekomendasi` WRITE;
/*!40000 ALTER TABLE `detail_rekomendasi` DISABLE KEYS */;
INSERT INTO `detail_rekomendasi` VALUES (1,1,1,'4P',1),(2,1,2,'65L',4),(3,1,5,'Regular (≤175cm)',4),(4,2,1,'4P',1),(5,2,3,'L',4),(6,2,4,'39',4),(7,2,6,'All-Size (Set Cookset)',1);
/*!40000 ALTER TABLE `detail_rekomendasi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kategori_produk`
--

DROP TABLE IF EXISTS `kategori_produk`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kategori_produk` (
  `id_kategori` int unsigned NOT NULL AUTO_INCREMENT,
  `nama_kategori` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id_kategori`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kategori_produk`
--

LOCK TABLES `kategori_produk` WRITE;
/*!40000 ALTER TABLE `kategori_produk` DISABLE KEYS */;
INSERT INTO `kategori_produk` VALUES (1,'Tenda & Shelter','Tenda double-layer tahan badai & kabut tebal pegunungan.'),(2,'Tas & Carrier','Carrier ultralight & heavy-load 38L hingga 75L ergonomis.'),(3,'Sleeping Bag & Matras','Kantong tidur bulu angsa, polar termal, & bantal/matras puncak dingin.'),(4,'Jaket & Apparel','Jaket GORE-TEX waterproof, down parka, & windbreaker ekspedisi.'),(5,'Sepatu & Trail Run','Sepatu trekking ankle-support & trail running anti selip di jalur akar & batu.'),(6,'Kompor & Penerangan','Kompor portable windproof, cookset nesting, headlamp, & senter taktis.'),(7,'Trekking Pole & Aksesori','Trekking pole carbon, sarung tangan gunung, topi rimba, & tripod ekspedisi.');
/*!40000 ALTER TABLE `kategori_produk` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `panduan_penggunaan`
--

DROP TABLE IF EXISTS `panduan_penggunaan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `panduan_penggunaan` (
  `id_panduan` int unsigned NOT NULL AUTO_INCREMENT,
  `id_user` int unsigned DEFAULT NULL,
  `id_kategori` int unsigned DEFAULT NULL,
  `id_produk` int unsigned NOT NULL,
  `judul` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estimasi_waktu` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `langkah_pemasangan` text COLLATE utf8mb4_unicode_ci,
  `catatan_perawatan` text COLLATE utf8mb4_unicode_ci,
  `url_media` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tanggal_dibuat` datetime NOT NULL,
  PRIMARY KEY (`id_panduan`),
  KEY `panduan_penggunaan_id_user_foreign` (`id_user`),
  KEY `panduan_penggunaan_id_kategori_foreign` (`id_kategori`),
  KEY `panduan_penggunaan_id_produk_foreign` (`id_produk`),
  CONSTRAINT `panduan_penggunaan_id_kategori_foreign` FOREIGN KEY (`id_kategori`) REFERENCES `kategori_produk` (`id_kategori`) ON DELETE SET NULL,
  CONSTRAINT `panduan_penggunaan_id_produk_foreign` FOREIGN KEY (`id_produk`) REFERENCES `produk` (`id_produk`) ON DELETE CASCADE,
  CONSTRAINT `panduan_penggunaan_id_user_foreign` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `panduan_penggunaan`
--

LOCK TABLES `panduan_penggunaan` WRITE;
/*!40000 ALTER TABLE `panduan_penggunaan` DISABLE KEYS */;
INSERT INTO `panduan_penggunaan` VALUES (1,1,1,1,'Panduan Pemasangan & Perawatan Tenda Eiger Stormhaven','± 8 Menit Pemasangan · 2 Orang','[{\"step\":\"01 · Tapak & Footprint\",\"desc\":\"Bersihkan area dari batu tajam\\/ranting, bentangkan footprint\\/alas, lalu gelar inner tent menghadap arah angin.\"},{\"step\":\"02 · Rangkai Frame Alloy\",\"desc\":\"Sambungkan 2 batang frame aluminum alloy secara menyilang, masukkan ujung pin ke lubang grommet di 4 sudut tenda.\"},{\"step\":\"03 · Kaitkan Klip & Flysheet\",\"desc\":\"Pasang klip inner tent ke frame, lalu tudungkan flysheet luar (PU 3000mm) dan kencangkan buckle di keempat sudut.\"},{\"step\":\"04 · Pasak & Tali Badai\",\"desc\":\"Tancapkan 14 pasak duralumin miring 45° dan tarik guyline (tali badai) agar air hujan tidak menggenang.\"}]','Jangan menyalakan kompor di dalam inner tent & pastikan kain tenda dikeringkan/dianginkan sebelum dilipat kembali ke tas.','/images/products/tenda/1-tenda-1.jpg','2026-12-03 20:34:40'),(2,1,2,2,'Panduan Packing & Penyetelan Torso Osprey Atmos AG','± 5 Menit Penyetelan Backsystem','[{\"step\":\"01 · Zona Bawah (Ringan)\",\"desc\":\"Masukkan sleeping bag dan pakaian ganti di kompartemen dasar carrier sebagai bantalan.\"},{\"step\":\"02 · Zona Tengah (Berat)\",\"desc\":\"Letakkan tenda, logistik makanan, dan kompor menempel dekat punggung agar titik gravitasi stabil.\"},{\"step\":\"03 · Zona Atas (Akses Cepat)\",\"desc\":\"Simpan jas hujan, headlamp, P3K, dan camilan di kepala carrier (top lid).\"},{\"step\":\"04 · Kunci Hipbelt & Sternum\",\"desc\":\"Kencangkan sabuk pinggang (hipbelt) hingga 70% beban bertumpu di pinggul, baru sesuaikan shoulder strap.\"}]','Gunakan raincover bawaan di kantong bawah saat hujan/kabut tebal, dan jangan mengangkat carrier hanya dari satu tali bahu.','/images/products/backpack-carrier/1-backpack-carrier-1.jpg','2026-12-03 20:34:40'),(3,1,4,3,'Panduan Layering & Penggunaan Jaket Arc\'teryx Beta AR','Sistem 3-Layer Pendakian','[{\"step\":\"01 · Base Layer\",\"desc\":\"Gunakan pakaian dalam berbahan quick-dry\\/merino (hindari katun yang menyerap keringat).\"},{\"step\":\"02 · Mid Layer (Insulasi)\",\"desc\":\"Tambahkan fleece\\/inner polar saat suhu turun di bawah 12°C.\"},{\"step\":\"03 · Outer Shell & Pit-Zip\",\"desc\":\"Kenakan jaket Arc\'teryx Beta AR sebagai penahan angin\\/hujan; buka ritsleting ketiak (pit-zip) saat menanjak.\"},{\"step\":\"04 · Pengaturan Hood & Cuff\",\"desc\":\"Tarik stopper tudung kepala dan velcro pergelangan tangan agar air hujan tidak merembes.\"}]','Jangan mencuci jaket dengan deterjen pelembut (softener) atau menyetrika membran waterproof.','/images/products/jacket/1-jacket-1.jpg','2026-12-03 20:34:40'),(4,1,5,4,'Panduan Pemakaian & Ikatan Tali Sepatu Salomon Quest 4 GTX','Teknik Heel-Lock Lacing','[{\"step\":\"01 · Kaos Kaki Trekking\",\"desc\":\"Gunakan kaos kaki tebal di atas mata kaki untuk mencegah lecet (blister).\"},{\"step\":\"02 · Saat Menanjak\",\"desc\":\"Longgarkan sedikit ikatan di kait paling atas agar pergelangan kaki fleksibel melangkah.\"},{\"step\":\"03 · Saat Turun Gunung\",\"desc\":\"Kencangkan simpul pengunci tumit (heel-lock) agar jari kaki tidak menabrak ujung depan sepatu.\"},{\"step\":\"04 · Pembersihan Lumpur\",\"desc\":\"Cukup bilas lumpur di outsole; jangan menjemur sepatu kulit langsung di dekat bara api unggun.\"}]','Jangan mengeringkan sepatu di atas bara api karena dapat merusak lem outsole Contagrip.','/images/products/hiking-shoes/1-hiking-shoes-1.jpg','2026-12-03 20:34:40'),(5,1,3,5,'Panduan Tidur Hangat & Cara Menggulung Naturehike Polar Down','Isolasi Termal Maksimal','[{\"step\":\"01 · Gunakan Matras Alas\",\"desc\":\"Selalu gelar matras di bawah sleeping bag agar hawa dingin tanah tidak menyerap panas tubuh.\"},{\"step\":\"02 · Kembangkan Loft 10 Menit\",\"desc\":\"Keluarkan sleeping bag dari kantong kompresi 10 menit sebelum tidur agar serat termal mengembang.\"},{\"step\":\"03 · Tarik Drawcord Tudung\",\"desc\":\"Kencangkan tali kerut di sekitar kepala dan leher untuk mengunci udara hangat di dalam.\"},{\"step\":\"04 · Masukkan ke Stuff Sack\",\"desc\":\"Saat mengemas, masukkan dari bagian kaki lebih dulu sambil ditekan agar udara keluar.\"}]','Selalu lapisi bagian luar dengan drybag/plastik di dalam carrier agar tetap kering 100%.','/images/products/sleeping-bag/1-sleeping-bag-1.jpg','2026-12-03 20:34:40'),(6,1,6,6,'Panduan Aman Menyalakan Kompor Kovea Spider Pro','Protokol Keamanan Api','[{\"step\":\"01 · Tutup Katup Dulu\",\"desc\":\"Pastikan keran pengatur gas dalam posisi tertutup penuh (+) sebelum memasang tabung gas.\"},{\"step\":\"02 · Pasang di Permukaan Rata\",\"desc\":\"Buka kaki penyangga panci penuh dan kunci tabung gas hingga tidak terdengar desisan.\"},{\"step\":\"03 · Nyalakan Pemantik Piezo\",\"desc\":\"Putar keran gas perlahan 1\\/4 putaran lalu tekan tombol pemantik hingga api biru menyala stabil.\"},{\"step\":\"04 · Lepas Tabung Setelah Dingin\",\"desc\":\"Matikan keran gas, tunggu tungku dingin 3 menit, lalu lepaskan tabung sebelum dikemas.\"}]','Wajib digunakan di luar tenda atau di area vestibule terbuka dengan sirkulasi udara lancar.','/images/products/stove-portable/1-stove-portable-1.jpg','2026-12-03 20:34:40'),(7,1,1,7,'Panduan Mendirikan Tenda Naturehike Cloud Up Y-Pole','± 5 Menit Pemasangan Cepat · 1 Orang','[{\"step\":\"01 · Gelar Footprint & Inner\",\"desc\":\"Bentangkan footprint sesuai bentuk heksagonal inner tent dan pasak kedua sudut belakang.\"},{\"step\":\"02 · Rangkai Satu Frame Y-Pole\",\"desc\":\"Sambungkan rangkaian frame Y-Pole tunggal hingga terkunci otomatis oleh shock-cord.\"},{\"step\":\"03 · Cantolkan Hook Inner\",\"desc\":\"Pasang seluruh kait plastik inner tent ke batang Y-Pole sampai kubah berdiri tegak.\"},{\"step\":\"04 · Tutup Flysheet & Vestibule\",\"desc\":\"Pasang flysheet 20D Silnylon, kaitkan buckle sudut, dan tarik pasak vestibule depan.\"}]','Hindari menarik ritsleting vestibule secara paksa saat kain flysheet terlalu tegang.','/images/products/tenda/3-tenda-3.jpg','2026-12-03 20:34:40'),(8,1,1,8,'Panduan Pemasangan Tenda Tim REI Co-op Base Camp Dome','± 10 Menit Pemasangan · 2–3 Orang','[{\"step\":\"01 · Bentangkan Tapak Utama\",\"desc\":\"Pilih area lapang minimal 3x3 meter dan gelar lantai tenda beserta footprint pelindung.\"},{\"step\":\"02 · Silangkan 2 Frame Utama\",\"desc\":\"Masukkan 2 frame utama diagonal melalui sleeve tengah untuk membentuk kubah dasar.\"},{\"step\":\"03 · Pasang 2 Frame Sayap\",\"desc\":\"Tambahkan 2 frame penyangga sisi untuk memperluas ruang kepala dan teras vestibule.\"},{\"step\":\"04 · Kencangkan 8 Titik Guyline\",\"desc\":\"Pasang flysheet penuh dan tancapkan pasak badai di ke-8 sudut untuk stabilitas puncak.\"}]','Bagi beban bawaan tenda (inner, flysheet, dan frame) ke 2 anggota tim agar distribusi beban carrier merata.','/images/products/tenda/6-tenda-6.jpg','2026-12-03 20:34:40'),(9,1,2,9,'Panduan Penyetelan VariQuick & Packing Deuter Aircontact','± 4 Menit Penyesuaian Torso','[{\"step\":\"01 · Atur Tinggi VariQuick\",\"desc\":\"Lepas velcro panel punggung dan sesuaikan ketinggian shoulder strap dengan panjang tulang punggung.\"},{\"step\":\"02 · Manfaatkan Bukaan J-Zip\",\"desc\":\"Gunakan ritsleting depan berbentuk J untuk mengambil barang di tengah carrier tanpa membongkar isi atas.\"},{\"step\":\"03 · Kunci VariFlex Hipfin\",\"desc\":\"Posisikan bantalan pinggul tepat di tulang iliaka lalu tarik tali pengencang ke arah depan.\"},{\"step\":\"04 · Tarik Load Lifter 45°\",\"desc\":\"Kencangkan tali penarik di atas bahu hingga membentuk sudut 45 derajat agar carrier rapat ke punggung.\"}]','Pastikan beban maksimum tidak melebihi 22 kg dan seluruh strap dikencangkan agar tidak tersangkut dahan.','/images/products/backpack-carrier/3-backpack-carrier-3.jpg','2026-12-03 20:34:40'),(10,1,2,10,'Panduan Packing Ringkas & Summit Attack Gregory Zulu','± 3 Menit Persiapan Jalur','[{\"step\":\"01 · Pasang Water Bladder\",\"desc\":\"Gantung kantong air di slot internal dan keluarkan selang minum melalui lubang H2O di bahu kanan.\"},{\"step\":\"02 · Distribusi Beban Tengah\",\"desc\":\"Tempatkan jaket cadangan dan logistik berat di dekat jaring punggung FreeFloat.\"},{\"step\":\"03 · Kaitkan Trekking Pole\",\"desc\":\"Gunakan loop elastis di sisi depan kiri untuk mengikat trekking pole saat melewati jalur scrambling.\"},{\"step\":\"04 · Sesuaikan Sternum Strap\",\"desc\":\"Geser klip dada setinggi 5 cm di bawah tulang selangka agar pernapasan tetap lega saat menanjak.\"}]','Jangan menaruh benda tajam tanpa pelindung langsung menempel pada jaring mesh punggung.','/images/products/backpack-carrier/6-backpack-carrier-6.jpg','2026-12-03 20:34:40'),(11,1,3,11,'Panduan Penggunaan & Pengemasan Eiger Sleep Sack 600','± 2 Menit Pengemasan Kompresi','[{\"step\":\"01 · Kebaskan Sebelum Dipakai\",\"desc\":\"Keluarkan dari kantong dan kebaskan 3–4 kali agar serat hollow fiber kembali mengembang rata.\"},{\"step\":\"02 · Tutup Draft Collar Leher\",\"desc\":\"Rapatkan velcro di bagian kerah agar udara hangat tubuh tidak keluar saat tidur miring.\"},{\"step\":\"03 · Angin-anginkan Pagi Hari\",\"desc\":\"Buka ritsleting penuh selama 10 menit di pagi hari untuk menghilangkan kelembapan sisa napas.\"},{\"step\":\"04 · Tarik 4 Strap Kompresi\",\"desc\":\"Setelah masuk ke kantong, tarik 4 tali kompresi secara menyilang hingga ukurannya ringkas.\"}]','Hindari tidur menggunakan pakaian basah terkena hujan di dalam sleeping bag karena menurunkan daya insulasi.','/images/products/sleeping-bag/3-sleeping-bag-3.jpg','2026-12-03 20:34:40'),(12,1,3,12,'Panduan Mengembangkan Matras Udara Sea to Summit','± 2 Menit Pompa Kantong Udara','[{\"step\":\"01 · Pastikan Lantai Tenda Bersih\",\"desc\":\"Periksa tidak ada kerikil tajam atau duri di bawah lantai tenda sebelum menggelar matras udara.\"},{\"step\":\"02 · Gunakan Katup Satu Arah\",\"desc\":\"Buka penutup katup bagian atas (mode inflate) dan hubungkan ujung kantong pompa Airstream.\"},{\"step\":\"03 · Pompa 3–4 Kali Tiupan Kantong\",\"desc\":\"Tangkap udara ke dalam kantong pompa, gulung ujungnya, dan dorong udara masuk ke sel matras.\"},{\"step\":\"04 · Kempeskan Instan (Deflate)\",\"desc\":\"Saat berkemas, tarik katup bagian dasar untuk membuang seluruh udara dalam 3 detik lalu gulung.\"}]','Gunakan kantong pompa bawaan (jangan ditiup langsung dengan mulut) agar uap air napas tidak mengembun di dalam matras.','/images/products/sleeping-bag/5-sleeping-bag-5.jpg','2026-12-03 20:34:40'),(13,1,4,13,'Panduan Pemakaian Jaket Bulu Angsa TNF Summit Parka','Insulasi Suhu Dingin Ekstrem (-5°C)','[{\"step\":\"01 · Kenakan Saat Camp \\/ Summit\",\"desc\":\"Gunakan jaket down saat berhenti istirahat di camp atau saat summit attack dini hari yang membeku.\"},{\"step\":\"02 · Hindari Keringat Berlebih\",\"desc\":\"Lepas jaket down ketika trekking siang hari yang terik agar bulu angsa tidak lembap oleh keringat.\"},{\"step\":\"03 · Lapisi Hardshell Saat Hujan\",\"desc\":\"Jika turun hujan deras, lapisi bagian luar dengan jaket hardshell waterproof.\"},{\"step\":\"04 · Simpan di Kantong Drysack\",\"desc\":\"Kemas ke dalam stuff-sack kedap air saat dimasukkan ke dalam carrier.\"}]','Jangan menindih jaket down dengan beban berat dalam keadaan basah agar loft bulu angsa tetap awet.','/images/products/jacket/2-jacket-2.jpg','2026-12-03 20:34:40'),(14,1,4,14,'Panduan Pengaturan Ventilasi Patagonia Torrentshell 3L','Perlindungan Hujan & Angin Puncak','[{\"step\":\"01 · Sesuaikan Visor Tudung\",\"desc\":\"Atur kawat visor di tudung kepala dan tarik cord belakang agar pandangan tetap luas saat hujan.\"},{\"step\":\"02 · Buka Pit-Zip Saat Menanjak\",\"desc\":\"Buka ritsleting ventilasi di bawah lengan untuk membuang uap panas tubuh tanpa kemasukan air.\"},{\"step\":\"03 · Kunci Hem Drawcord\",\"desc\":\"Tarik tali karet di pinggang bawah jaket agar angin lembah tidak masuk dari bawah.\"},{\"step\":\"04 · Lipat ke Kantong Sendiri\",\"desc\":\"Saat cuaca cerah, lipat jaket masuk ke dalam saku kiri yang dilengkapi loop carabiner.\"}]','Jauhkan kain jaket dari percikan bara api unggun atau kompor lapangan.','/images/products/jacket/5-jacket-5.jpg','2026-12-03 20:34:40'),(15,1,5,15,'Panduan Kenyamanan Trekking Merrell Moab 3 Mid GTX','All-Day Trekking Support','[{\"step\":\"01 · Pilih Ukuran +0.5\\/1 Nomor\",\"desc\":\"Gunakan ukuran setengah atau satu nomor di atas sepatu harian untuk ruang gerak jari saat turun.\"},{\"step\":\"02 · Masukkan Lidah Bellows\",\"desc\":\"Pastikan lipatan lidah sepatu (bellows tongue) rapi agar kerikil dan pasir vulkanik tidak masuk.\"},{\"step\":\"03 · Kaitkan Hook Ankle\",\"desc\":\"Silangkan tali sepatu pada dua hook besi teratas untuk menopang engkel di jalur berbatu.\"},{\"step\":\"04 · Lepas Insole Saat Menganginkan\",\"desc\":\"Keluarkan insole Kinetic Fit saat malam di tenda agar bagian dalam sepatu tetap segar.\"}]','Cuci lumpur hanya menggunakan air bersih dan sikat halus sebelum dikembalikan ke basecamp.','/images/products/hiking-shoes/2-hiking-shoes-2.jpg','2026-12-03 20:34:40'),(16,1,5,16,'Panduan Penguncian Quicklace Salomon Speedcross 6','Fast-Hike & Trail Running','[{\"step\":\"01 · Tarik Tuas Quicklace\",\"desc\":\"Pegang pengunci tengah dan tarik tali kevlar Quicklace hingga sepatu memeluk punggung kaki secara merata.\"},{\"step\":\"02 · Simpan Sisa Tali di Lace Pocket\",\"desc\":\"Selipkan pengunci dan sisa loop tali ke dalam kantong kecil di lidah sepatu agar tidak tersangkut akar.\"},{\"step\":\"03 · Pijakan Lug Chevron\",\"desc\":\"Manfaatkan tapak chevron agresif saat menapak tanah basah, rumput savana, dan jalur kerikil.\"},{\"step\":\"04 · Longgarkan dengan Tekan Tombol\",\"desc\":\"Tekan kedua sisi klip pengunci saat akan melepas sepatu tanpa perlu membuka ikatan manual.\"}]','Jangan menggunting atau menyimpulkan tali Quicklace kevlar; gunakan kantong lidah sepatu.','/images/products/trail-run-shoes/1-trail-run-shoes-1.jpg','2026-12-03 20:34:40'),(17,1,5,17,'Panduan Penggunaan Hoka Speedgoat 5 untuk Long-Trail','Redaman Lutut Maksimal','[{\"step\":\"01 · Posisikan Tumit ke Belakang\",\"desc\":\"Ketukkan tumit ke tanah sebelum mengikat tali agar tumit terkunci di heel-cup.\"},{\"step\":\"02 · Gunakan Lubang Lace Terakhir\",\"desc\":\"Masukkan tali ke lubang ekstra di kerah sepatu untuk mencegah selip saat turunan curam.\"},{\"step\":\"03 · Nikmati Roll Meta-Rocker\",\"desc\":\"Biarkan geometri sol melengkung membantu transisi langkah dari tumit ke ujung kaki secara efisien.\"},{\"step\":\"04 · Bersihkan Sela Traction Lug\",\"desc\":\"Ketukkan kedua sol sepatu setelah melewati tanah liat agar daya cengkeram Vibram Megagrip tetap optimal.\"}]','Hindari merendam sepatu dengan deterjen keras agar daya rekat midsole CMEVA tetap prima.','/images/products/trail-run-shoes/4-trail-run-shoes-4.jpg','2026-12-03 20:34:40'),(18,1,6,18,'Panduan Memasak Cepat Jetboil Flash Cooking System','± 100 Detik Air Mendidih','[{\"step\":\"01 · Keluarkan Burner dari Cup\",\"desc\":\"Buka tutup atas cup Jetboil dan keluarkan unit burner, kaki stabilizer, serta penyangga panci.\"},{\"step\":\"02 · Pasang Stabilizer & Gas\",\"desc\":\"Kaitkan kaki segitiga stabilizer di bawah tabung gas canister lalu putar burner ke katup tabung.\"},{\"step\":\"03 · Kunci Cup & Nyalakan Api\",\"desc\":\"Isi air maksimal batas garis dalam cup, nyalakan pemantik piezo, lalu putar cup 90° ke atas burner.\"},{\"step\":\"04 · Pantau Indikator Oranye\",\"desc\":\"Logo api di sarung neoprene akan berubah warna menjadi oranye terang saat air di dalam sudah mendidih.\"}]','Jangan pernah menyalakan burner Jetboil dengan cup dalam keadaan kosong tanpa air.','/images/products/stove-portable/2-stove-portable-2.jpg','2026-12-03 20:34:40'),(19,1,6,19,'Panduan Mode Cahaya & Lock Black Diamond Spot 400','Summit Attack Night-Vision','[{\"step\":\"01 · Aktifkan Digital Lock\",\"desc\":\"Tekan kedua tombol atas bersamaan selama 3 detik saat disimpan di carrier agar tidak menyala sendiri.\"},{\"step\":\"02 · Atur Dimming Redup\\/Terang\",\"desc\":\"Tahan tombol utama untuk menurunkan atau menaikkan intensitas lumen sesuai jarak pandang kabut.\"},{\"step\":\"03 · Sentuh Sisi Kanan (PowerTap)\",\"desc\":\"Ketuk bodi samping kanan headlamp satu kali untuk beralih instan ke sorotan maksimal 400 lumen.\"},{\"step\":\"04 · Gunakan Mode Lampu Merah\",\"desc\":\"Aktifkan lampu merah saat berada di dalam tenda atau camp agar tidak menyilaukan mata rekan tim.\"}]','Gunakan cahaya kuning/redup atau posisi lampu menunduk saat menembus kabut tebal agar cahaya tidak memantul balik.','/images/products/headlamp/1-headlamp-1.jpg','2026-12-03 20:34:40'),(20,1,6,20,'Panduan Penggunaan Senter Fenix PD36R & Diffuser Camp','Penerangan Jalur & Lampion Tenda','[{\"step\":\"01 · Tombol Ekor Taktis\",\"desc\":\"Tekan penuh sakelar belakang (tail switch) untuk menyalakan senter pada mode memori terakhir.\"},{\"step\":\"02 · Pilih 5 Level Kecerahan\",\"desc\":\"Klik sakelar kecil pendamping untuk berpindah dari mode Eco (30 lm), Low, Med, High, hingga Turbo.\"},{\"step\":\"03 · Pasang Cone Diffuser Putih\",\"desc\":\"Tancapkan tudung diffuser putih di kepala senter untuk mengubah sorotan menjadi lampion gantung tenda.\"},{\"step\":\"04 · Cek Indikator Baterai LED\",\"desc\":\"Perhatikan lampu indikator di leher senter (Hijau = 85–100%, Merah berkedip = perlu isi ulang USB-C).\"}]','Jangan menyorotkan mode Turbo 1600 Lumens langsung ke arah mata pendaki lain dari jarak dekat.','/images/products/flashlight/1-flashlight-1.jpg','2026-12-03 20:34:40'),(21,1,7,21,'Panduan Mengatur Panjang Trekking Pole Black Diamond','Mengurangi Beban Lutut 25%','[{\"step\":\"01 · Masukkan Tangan dari Bawah Strap\",\"desc\":\"Masukkan telapak tangan dari arah bawah tali wrist-strap lalu genggam grip gabus agar beban ditopang pergelangan.\"},{\"step\":\"02 · Sudut Siku 90° di Jalur Datar\",\"desc\":\"Buka tuas FlickLock Pro, tarik batang bawah hingga siku membentuk sudut 90 derajat, lalu kunci tuas.\"},{\"step\":\"03 · Pendekkan 5–10 cm Saat Menanjak\",\"desc\":\"Kurangi panjang pole sekitar 5–10 cm pada tanjakan curam untuk daya dorong maksimal.\"},{\"step\":\"04 · Panjangkan 5–10 cm Saat Turun\",\"desc\":\"Tambah panjang pole 5–10 cm ketika turun gunung agar pole menumpu tanah lebih dulu dan menahan beban lutut.\"}]','Jangan memanjangkan batang melewati garis batas \"STOP\" agar batang tidak melengkung atau patah.','/images/products/tracking-pole/1-tracking-pole-1.jpg','2026-12-03 20:34:40'),(22,1,7,22,'Panduan Pemakaian Sarung Tangan Puncak TNF Montana','Perlindungan Frostnip & Angin Puncak','[{\"step\":\"01 · Pakai Sebelum Tangan Membeku\",\"desc\":\"Kenakan sarung tangan sebelum memulai perjalanan summit dini hari agar panas alami jari tetap terjaga.\"},{\"step\":\"02 · Kencangkan Gauntlet Pergelangan\",\"desc\":\"Tarik tali pengunci di ujung pergelangan sarung tangan di atas manset jaket untuk menutup celah angin.\"},{\"step\":\"03 · Gunakan Jari E-Tip untuk Layar\",\"desc\":\"Ujung ibu jari dan telunjuk dilengkapi konduktor E-Tip sehingga tetap bisa mengoperasikan kamera\\/HP.\"},{\"step\":\"04 · Kaitkan Klip Pasangan\",\"desc\":\"Kaitkan buckle kecil penggabung kiri-kanan saat sarung tangan dilepas agar tidak tercecer satu sisi.\"}]','Jangan memegang panci panas atau bara kompor langsung menggunakan telapak sarung tangan sintetis.','/images/products/gloves/1-gloves-1.jpg','2026-12-03 20:34:40'),(23,1,7,23,'Panduan Pemakaian Topi Rimba Eiger di Jalur Savana','Perlindungan UV & Angin Punggungan','[{\"step\":\"01 · Atur Stopper Belakang\",\"desc\":\"Sesuaikan karet pengencang di bagian belakang kepala agar topi duduk nyaman di atas alis.\"},{\"step\":\"02 · Kunci Chin-Strap di Punggungan\",\"desc\":\"Naikkan stopper tali dagu saat melintasi punggungan terbuka agar topi tidak terbang tertiup angin.\"},{\"step\":\"03 · Lipat Brim Samping (Snap Button)\",\"desc\":\"Kancingkan kedua sisi daun topi ke atas saat melewati hutan rapat untuk memperluas pandangan samping.\"},{\"step\":\"04 · Cuci & Keringkan Cepat\",\"desc\":\"Bahan ripstop quick-dry akan kering dalam 15 menit saat dianginkan di luar tenda.\"}]','Selalu kaitkan tali dagu saat berada di area puncak kawah atau tebing berangin kencang.','/images/products/hat/1-hat-1.jpg','2026-12-03 20:34:40'),(24,1,7,24,'Panduan Dokumentasi Sunrise & Astrophotography Tripod','Stabilitas Angin Puncak','[{\"step\":\"01 · Buka Kunci Flip dari Atas\",\"desc\":\"Panjangkan segmen kaki karbon yang paling tebal terlebih dahulu untuk stabilitas maksimal.\"},{\"step\":\"02 · Gantungkan Beban di Center Hook\",\"desc\":\"Kaitkan tas daypack atau kantong air di pengait bawah tiang tengah agar tripod tahan guncangan angin puncak.\"},{\"step\":\"03 · Kunci Quick-Release Arca\",\"desc\":\"Pasang plate kamera atau holder HP pada ballhead 360° dan pastikan tuas pengunci terkunci rapat.\"},{\"step\":\"04 · Bersihkan Pasir Sebelum Melipat\",\"desc\":\"Seka debu vulkanik pada kaki karbon sebelum menutup segmen agar mekanisme flip-lock tetap halus.\"}]','Jangan meninggalkan kamera di atas tripod tanpa pemberat di bawah center-hook saat angin puncak bertiup kencang.','/images/products/tripod/1-tripod-1.jpg','2026-12-03 20:34:40');
/*!40000 ALTER TABLE `panduan_penggunaan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pelanggan`
--

DROP TABLE IF EXISTS `pelanggan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pelanggan` (
  `id_pelanggan` int unsigned NOT NULL AUTO_INCREMENT,
  `id_user` int unsigned NOT NULL,
  `alamat` text COLLATE utf8mb4_unicode_ci,
  `status_verifikasi` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'KTP Terverifikasi',
  PRIMARY KEY (`id_pelanggan`),
  KEY `pelanggan_id_user_foreign` (`id_user`),
  CONSTRAINT `pelanggan_id_user_foreign` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pelanggan`
--

LOCK TABLES `pelanggan` WRITE;
/*!40000 ALTER TABLE `pelanggan` DISABLE KEYS */;
INSERT INTO `pelanggan` VALUES (1,4,'Jl. DI Panjaitan No. 128, Purwokerto Selatan','KTP & Kartu Pelajar Terverifikasi'),(2,5,'Jl. Jenderal Sudirman No. 45, Sokaraja','KTP Terverifikasi'),(3,6,'Jl. HR Bunyamin No. 19, Purwokerto Utara','KTP Terverifikasi'),(4,7,'Jl. Kampus Unsoed, Grendeng','SIM A Terverifikasi'),(5,1,'Basecamp GEARORA Purwokerto','Terverifikasi Internal'),(6,2,'Basecamp GEARORA Purwokerto','Terverifikasi Internal'),(7,3,'Basecamp GEARORA Purwokerto','Terverifikasi Internal');
/*!40000 ALTER TABLE `pelanggan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pembayaran`
--

DROP TABLE IF EXISTS `pembayaran`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pembayaran` (
  `id_pembayaran` int unsigned NOT NULL AUTO_INCREMENT,
  `id_pemesanan` int unsigned NOT NULL,
  `id_user` int unsigned DEFAULT NULL,
  `tanggal_pembayaran` datetime NOT NULL,
  `jenis_pembayaran` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `metode_pembayaran` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jumlah_bayar` decimal(10,2) NOT NULL DEFAULT '0.00',
  `status_pembayaran` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Lunas',
  PRIMARY KEY (`id_pembayaran`),
  KEY `pembayaran_id_pemesanan_foreign` (`id_pemesanan`),
  KEY `pembayaran_id_user_foreign` (`id_user`),
  CONSTRAINT `pembayaran_id_pemesanan_foreign` FOREIGN KEY (`id_pemesanan`) REFERENCES `pemesanan` (`id_pemesanan`) ON DELETE CASCADE,
  CONSTRAINT `pembayaran_id_user_foreign` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pembayaran`
--

LOCK TABLES `pembayaran` WRITE;
/*!40000 ALTER TABLE `pembayaran` DISABLE KEYS */;
INSERT INTO `pembayaran` VALUES (1,1,1,'2026-12-03 20:34:40','Jaminan Awal (50%)','Transfer BCA',500000.00,'Lunas'),(2,2,1,'2026-12-03 20:34:40','Jaminan Awal (50%)','QRIS',40000.00,'Lunas'),(3,3,1,'2026-12-03 20:34:40','Jaminan Awal (50%)','Tunai di Basecamp',90000.00,'Lunas'),(4,5,1,'2026-12-03 20:34:40','Pelunasan Sisa (50%)','Tunai di Basecamp',25000.00,'Lunas'),(5,6,1,'2026-12-02 20:34:40','Pembelian Lunas','Transfer BCA',1250000.00,'Lunas'),(6,7,1,'2026-12-01 20:34:40','Pembelian Lunas','QRIS Instant',1120000.00,'Lunas'),(7,8,1,'2026-11-30 20:34:40','Pembelian Lunas','Transfer BCA',2900000.00,'Lunas'),(8,9,1,'2026-11-29 20:34:40','Pembelian Lunas','QRIS Instant',1580000.00,'Lunas');
/*!40000 ALTER TABLE `pembayaran` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pemesanan`
--

DROP TABLE IF EXISTS `pemesanan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pemesanan` (
  `id_pemesanan` int unsigned NOT NULL AUTO_INCREMENT,
  `id_pelanggan` int unsigned NOT NULL,
  `kode_pemesanan` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tanggal_pemesanan` datetime NOT NULL,
  `jenis_pemesanan` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tanggal_mulai_sewa` date DEFAULT NULL,
  `tanggal_akhir_sewa` date DEFAULT NULL,
  `uang_jaminan` decimal(10,2) NOT NULL DEFAULT '0.00',
  `total_harga` decimal(10,2) NOT NULL DEFAULT '0.00',
  `status_pemesanan` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Diajukan',
  PRIMARY KEY (`id_pemesanan`),
  UNIQUE KEY `pemesanan_kode_pemesanan_unique` (`kode_pemesanan`),
  KEY `pemesanan_id_pelanggan_foreign` (`id_pelanggan`),
  CONSTRAINT `pemesanan_id_pelanggan_foreign` FOREIGN KEY (`id_pelanggan`) REFERENCES `pelanggan` (`id_pelanggan`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pemesanan`
--

LOCK TABLES `pemesanan` WRITE;
/*!40000 ALTER TABLE `pemesanan` DISABLE KEYS */;
INSERT INTO `pemesanan` VALUES (1,1,'GR-2026-0041','2026-11-25 09:00:00','Sewa','2026-11-26','2026-11-28',500000.00,1000000.00,'Diajukan'),(2,3,'GR-2026-0040','2026-11-26 09:00:00','Sewa','2026-11-27','2026-11-28',40000.00,80000.00,'Dikonfirmasi'),(3,2,'GR-2026-0039','2026-11-23 09:00:00','Sewa','2026-11-24','2026-11-26',90000.00,180000.00,'Disewa'),(4,4,'GR-2026-0037','2026-11-24 09:00:00','Sewa','2026-11-25','2026-11-27',55000.00,110000.00,'Disewa'),(5,1,'GR-2026-0035','2026-11-17 09:00:00','Sewa','2026-11-18','2026-11-20',25000.00,50000.00,'Selesai'),(6,6,'SL-2026-0019','2026-12-02 20:34:40','Beli',NULL,NULL,0.00,1250000.00,'Selesai'),(7,3,'SL-2026-0018','2026-12-01 20:34:40','Beli',NULL,NULL,0.00,1120000.00,'Selesai'),(8,1,'SL-2026-0017','2026-11-30 20:34:40','Beli',NULL,NULL,0.00,2900000.00,'Selesai'),(9,4,'SL-2026-0016','2026-11-29 20:34:40','Beli',NULL,NULL,0.00,1580000.00,'Selesai');
/*!40000 ALTER TABLE `pemesanan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pengembalian`
--

DROP TABLE IF EXISTS `pengembalian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pengembalian` (
  `id_pengembalian` int unsigned NOT NULL AUTO_INCREMENT,
  `id_detail` int unsigned NOT NULL,
  `id_user` int unsigned DEFAULT NULL,
  `tanggal_pengembalian` datetime NOT NULL,
  `hari_terlambat` int NOT NULL DEFAULT '0',
  `kondisi_barang` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Baik',
  `biaya_kondisi` decimal(10,2) NOT NULL DEFAULT '0.00',
  `denda` decimal(10,2) NOT NULL DEFAULT '0.00',
  `keterangan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id_pengembalian`),
  KEY `pengembalian_id_detail_foreign` (`id_detail`),
  KEY `pengembalian_id_user_foreign` (`id_user`),
  CONSTRAINT `pengembalian_id_detail_foreign` FOREIGN KEY (`id_detail`) REFERENCES `detail_pemesanan` (`id_detail`) ON DELETE CASCADE,
  CONSTRAINT `pengembalian_id_user_foreign` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pengembalian`
--

LOCK TABLES `pengembalian` WRITE;
/*!40000 ALTER TABLE `pengembalian` DISABLE KEYS */;
INSERT INTO `pengembalian` VALUES (1,5,1,'2026-11-20 16:00:00',0,'Baik',0.00,0.00,'Pengembalian selesai diverifikasi.');
/*!40000 ALTER TABLE `pengembalian` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produk`
--

DROP TABLE IF EXISTS `produk`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produk` (
  `id_produk` int unsigned NOT NULL AUTO_INCREMENT,
  `id_kategori` int unsigned DEFAULT NULL,
  `kode_seri` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_produk` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `merek` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi` text COLLATE utf8mb4_unicode_ci,
  `spesifikasi` text COLLATE utf8mb4_unicode_ci,
  `opsi_ukuran` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `harga_sewa` decimal(10,2) NOT NULL DEFAULT '0.00',
  `harga_jual` decimal(10,2) NOT NULL DEFAULT '0.00',
  `stok` int NOT NULL DEFAULT '0',
  `kondisi` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Baik · Lulus Inspeksi Basecamp',
  `foto_produk` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dapat_disewa` tinyint(1) NOT NULL DEFAULT '1',
  `dapat_dijual` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id_produk`),
  KEY `produk_id_kategori_foreign` (`id_kategori`),
  CONSTRAINT `produk_id_kategori_foreign` FOREIGN KEY (`id_kategori`) REFERENCES `kategori_produk` (`id_kategori`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produk`
--

LOCK TABLES `produk` WRITE;
/*!40000 ALTER TABLE `produk` DISABLE KEYS */;
INSERT INTO `produk` VALUES (1,1,'GR-EQ//TND-01','Eiger Stormhaven','EIGER','Outer Fly: 210T Ripstop Polyester PU 3000mm · Frame: Aluminum Alloy 8.5mm · Pasak: 14 pcs Duralumin.','{\"categoryKey\":\"Tenda\",\"elevGrade\":\"3.428 MDPL · STORMPROOF\",\"specs\":\"Outer Fly: 210T Ripstop Polyester PU 3000mm · Frame: Aluminum Alloy 8.5mm · Pasak: 14 pcs Duralumin.\",\"hasSize\":true,\"sizeLabel\":\"Kapasitas Tenda\",\"defaultSize\":\"4P\",\"rentedStock\":2,\"gallery\":[\"\\/images\\/products\\/tenda\\/1-tenda-1.jpg\",\"\\/images\\/products\\/tenda\\/2-tenda-2.jpg\",\"\\/images\\/editorial\\/story-alpine.jpg\"],\"sizeOptions\":[{\"label\":\"2P\",\"stock\":3},{\"label\":\"4P\",\"stock\":4},{\"label\":\"6P\",\"stock\":2}]}','2P:3 | 4P:4 | 6P:2',80000.00,1250000.00,9,'Baik · Lulus Uji Waterproof PU3000','/images/products/tenda/1-tenda-1.jpg',1,1),(2,2,'GR-EQ//CRR-02','Osprey Atmos AG','OSPREY','Material: High-Tenacity Nylon · Backsystem: Anti-Gravity 3D Suspended Mesh · Termasuk Raincover bawaan.','{\"categoryKey\":\"Carrier\",\"elevGrade\":\"ANTI-GRAVITY · ERGO TORSO\",\"specs\":\"Material: High-Tenacity Nylon · Backsystem: Anti-Gravity 3D Suspended Mesh · Termasuk Raincover bawaan.\",\"hasSize\":true,\"sizeLabel\":\"Ukuran Liter \\/ Torso\",\"defaultSize\":\"65L (M\\/L)\",\"rentedStock\":3,\"gallery\":[\"\\/images\\/products\\/backpack-carrier\\/1-backpack-carrier-1.jpg\",\"\\/images\\/products\\/backpack-carrier\\/2-backpack-carrier-2.jpg\"],\"sizeOptions\":[{\"label\":\"50L (S\\/M)\",\"stock\":3},{\"label\":\"65L (M\\/L)\",\"stock\":5},{\"label\":\"75L (XL)\",\"stock\":2}]}','50L (S/M):3 | 65L (M/L):5 | 75L (XL):2',60000.00,1150000.00,10,'Baik · Buckle & Backsystem Utuh','/images/products/backpack-carrier/1-backpack-carrier-1.jpg',1,1),(3,4,'GR-EQ//JKT-03','Arc\'teryx Beta AR','ARC\'TERYX','Membran 3-Layer GORE-TEX Waterproof 28.000mm · Windproof 100% · Ventilasi Pit-Zip · StormHood.','{\"categoryKey\":\"Jaket\",\"elevGrade\":\"GORE-TEX PRO · H2O SHELL\",\"specs\":\"Membran 3-Layer GORE-TEX Waterproof 28.000mm · Windproof 100% · Ventilasi Pit-Zip · StormHood.\",\"hasSize\":true,\"sizeLabel\":\"Ukuran Jaket (Unisex)\",\"defaultSize\":\"L\",\"rentedStock\":2,\"gallery\":[\"\\/images\\/products\\/jacket\\/1-jacket-1.jpg\",\"\\/images\\/products\\/jacket\\/10-jacket-10.jpg\"],\"sizeOptions\":[{\"label\":\"S\",\"stock\":2},{\"label\":\"M\",\"stock\":4},{\"label\":\"L\",\"stock\":5},{\"label\":\"XL\",\"stock\":3},{\"label\":\"XXL\",\"stock\":1}]}','S:2 | M:4 | L:5 | XL:3 | XXL:1',50000.00,1450000.00,15,'Baik · Seam-Seal Steril & Rapat','/images/products/jacket/1-jacket-1.jpg',1,1),(4,5,'GR-EQ//BOT-04','Salomon Quest 4 GTX','SALOMON','Upper: Nubuck Leather + GORE-TEX Membrane · Outsole: All-Terrain Contagrip · 4D Advanced Chassis.','{\"categoryKey\":\"Sepatu\",\"elevGrade\":\"CONTAGRIP · ANKLE LOCK\",\"specs\":\"Upper: Nubuck Leather + GORE-TEX Membrane · Outsole: All-Terrain Contagrip · 4D Advanced Chassis.\",\"hasSize\":true,\"sizeLabel\":\"Ukuran Sepatu (EUR)\",\"defaultSize\":\"42\",\"rentedStock\":2,\"gallery\":[\"\\/images\\/products\\/hiking-shoes\\/1-hiking-shoes-1.jpg\",\"\\/images\\/products\\/hiking-shoes\\/10-hiking-shoes-10.jpg\"],\"sizeOptions\":[{\"label\":\"39\",\"stock\":1},{\"label\":\"40\",\"stock\":2},{\"label\":\"41\",\"stock\":3},{\"label\":\"42\",\"stock\":4},{\"label\":\"43\",\"stock\":2},{\"label\":\"44\",\"stock\":1}]}','39:1 | 40:2 | 41:3 | 42:4 | 43:2 | 44:1',55000.00,1120000.00,13,'Baik · Outsole Tebal & Steril','/images/products/hiking-shoes/1-hiking-shoes-1.jpg',1,1),(5,3,'GR-EQ//SLB-05','Naturehike Polar Down','NATUREHIKE','Comfort Rating: 0°C s.d. -5°C · Inner: Thermal Down & Fleece · Outer: 400T Water-Repellent Nylon.','{\"categoryKey\":\"Sleeping Bag\",\"elevGrade\":\"-5°C · THERMAL MUMMY\",\"specs\":\"Comfort Rating: 0°C s.d. -5°C · Inner: Thermal Down & Fleece · Outer: 400T Water-Repellent Nylon.\",\"hasSize\":true,\"sizeLabel\":\"Ukuran Panjang Badan\",\"defaultSize\":\"Regular (≤175cm)\",\"rentedStock\":2,\"gallery\":[\"\\/images\\/products\\/sleeping-bag\\/1-sleeping-bag-1.jpg\",\"\\/images\\/products\\/sleeping-bag\\/2-sleeping-bag-2.jpg\"],\"sizeOptions\":[{\"label\":\"Regular (≤175cm)\",\"stock\":6},{\"label\":\"Long (≤190cm)\",\"stock\":4}]}','Regular (≤175cm):6 | Long (≤190cm):4',30000.00,420000.00,10,'Baik · Sanitasi Uap & Bersih','/images/products/sleeping-bag/1-sleeping-bag-1.jpg',1,1),(6,6,'GR-EQ//STV-06','Kovea Spider Pro','KOVEA','Daya Api: 3200W Anti-Flare Preheating Tube · Material: Stainless & Aluminum · Berat Total: 480g.','{\"categoryKey\":\"Masak & Lampu\",\"elevGrade\":\"3200W · ROTARY FLAME\",\"specs\":\"Daya Api: 3200W Anti-Flare Preheating Tube · Material: Stainless & Aluminum · Berat Total: 480g.\",\"hasSize\":false,\"sizeLabel\":\"Paket Standar\",\"defaultSize\":\"All-Size (Set Cookset)\",\"rentedStock\":1,\"gallery\":[\"\\/images\\/products\\/stove-portable\\/1-stove-portable-1.jpg\",\"\\/images\\/products\\/headlamp\\/1-headlamp-1.jpg\"],\"sizeOptions\":[{\"label\":\"All-Size (Set Cookset)\",\"stock\":5}]}','All-Size (Set Cookset):5',25000.00,310000.00,5,'Baik · Pemantik Piezo Aktif','/images/products/stove-portable/1-stove-portable-1.jpg',1,1),(7,1,'GR-EQ//TND-07','Naturehike Cloud Up Ultralight','NATUREHIKE','Flysheet: 20D Silicone Coated Nylon PU 4000mm · Pole: 7001 Aluminum Y-Structure · Bobot: 1.45 kg.','{\"categoryKey\":\"Tenda\",\"elevGrade\":\"ULTRALIGHT 20D · SILNYLON\",\"specs\":\"Flysheet: 20D Silicone Coated Nylon PU 4000mm · Pole: 7001 Aluminum Y-Structure · Bobot: 1.45 kg.\",\"hasSize\":true,\"sizeLabel\":\"Kapasitas Ultralight\",\"defaultSize\":\"2P Ultralight\",\"rentedStock\":2,\"gallery\":[\"\\/images\\/products\\/tenda\\/3-tenda-3.jpg\",\"\\/images\\/products\\/tenda\\/4-tenda-4.jpg\",\"\\/images\\/products\\/tenda\\/5-tenda-5.jpg\"],\"sizeOptions\":[{\"label\":\"1P Solo\",\"stock\":2},{\"label\":\"2P Ultralight\",\"stock\":5},{\"label\":\"3P Trek\",\"stock\":3}]}','1P Solo:2 | 2P Ultralight:5 | 3P Trek:3',70000.00,1480000.00,10,'Baik · Frame DAC Y-Pole & Footprint Lengkap','/images/products/tenda/3-tenda-3.jpg',1,1),(8,1,'GR-EQ//TND-08','REI Co-op Base Camp Dome','REI CO-OP','Struktur 4-Pole Geodesic Dome · 2 Pintu Vestibule Luas · Rainfly 75D Polyester Taffeta PU 3500mm.','{\"categoryKey\":\"Tenda\",\"elevGrade\":\"BASECAMP DOME · WIND-SHIELD\",\"specs\":\"Struktur 4-Pole Geodesic Dome · 2 Pintu Vestibule Luas · Rainfly 75D Polyester Taffeta PU 3500mm.\",\"hasSize\":true,\"sizeLabel\":\"Kapasitas Tim \\/ Keluarga\",\"defaultSize\":\"4P Dome\",\"rentedStock\":1,\"gallery\":[\"\\/images\\/products\\/tenda\\/6-tenda-6.jpg\",\"\\/images\\/products\\/tenda\\/7-tenda-7.jpg\",\"\\/images\\/products\\/tenda\\/8-tenda-8.jpg\"],\"sizeOptions\":[{\"label\":\"4P Dome\",\"stock\":3},{\"label\":\"6P Expedition\",\"stock\":2}]}','4P Dome:3 | 6P Expedition:2',110000.00,2450000.00,5,'Baik · 4-Pole Geodesic Tahan Angin Kencang','/images/products/tenda/6-tenda-6.jpg',1,1),(9,2,'GR-EQ//CRR-09','Deuter Aircontact Core','DEUTER','Material: 500D Textura Polyamide · Sistem Torso VariQuick Adjustable · Y-Frame Aluminum · Bukaan Depan J-Zip.','{\"categoryKey\":\"Carrier\",\"elevGrade\":\"AIRCONTACT · VARIQUICK\",\"specs\":\"Material: 500D Textura Polyamide · Sistem Torso VariQuick Adjustable · Y-Frame Aluminum · Bukaan Depan J-Zip.\",\"hasSize\":true,\"sizeLabel\":\"Kapasitas Liter\",\"defaultSize\":\"50+10L\",\"rentedStock\":2,\"gallery\":[\"\\/images\\/products\\/backpack-carrier\\/3-backpack-carrier-3.jpg\",\"\\/images\\/products\\/backpack-carrier\\/4-backpack-carrier-4.jpg\",\"\\/images\\/products\\/backpack-carrier\\/5-backpack-carrier-5.jpg\"],\"sizeOptions\":[{\"label\":\"50+10L\",\"stock\":4},{\"label\":\"60+10L\",\"stock\":3},{\"label\":\"70+10L\",\"stock\":2}]}','50+10L:4 | 60+10L:3 | 70+10L:2',65000.00,1380000.00,9,'Baik · Busa Aircontact & Raincover Lengkap','/images/products/backpack-carrier/3-backpack-carrier-3.jpg',1,1),(10,2,'GR-EQ//CRR-10','Gregory Zulu Trekking Pack','GREGORY','FreeFloat Dynamic Suspension · 400D Ripstop Polyester · Kantong Hipbelt Lebar · Kompatibel Water Bladder 3L.','{\"categoryKey\":\"Carrier\",\"elevGrade\":\"FREEFLOAT · SUMMIT PACK\",\"specs\":\"FreeFloat Dynamic Suspension · 400D Ripstop Polyester · Kantong Hipbelt Lebar · Kompatibel Water Bladder 3L.\",\"hasSize\":true,\"sizeLabel\":\"Kapasitas Daypack \\/ Semi-Carrier\",\"defaultSize\":\"45L Multi-Day\",\"rentedStock\":1,\"gallery\":[\"\\/images\\/products\\/backpack-carrier\\/6-backpack-carrier-6.jpg\",\"\\/images\\/products\\/backpack-carrier\\/7-backpack-carrier-7.jpg\",\"\\/images\\/products\\/backpack-carrier\\/8-backpack-carrier-8.jpg\"],\"sizeOptions\":[{\"label\":\"35L Summit\",\"stock\":3},{\"label\":\"45L Multi-Day\",\"stock\":5},{\"label\":\"55L Trek\",\"stock\":2}]}','35L Summit:3 | 45L Multi-Day:5 | 55L Trek:2',45000.00,980000.00,10,'Baik · Jaring Ventilasi Punggung Kencang','/images/products/backpack-carrier/6-backpack-carrier-6.jpg',1,1),(11,3,'GR-EQ//SLB-11','Eiger Sleep Sack Mummy 600','EIGER','Insulasi: Hollow Fiber Dacron 600g · Comfort: 5°C · Extreme: -2°C · Ritsleting Anti-Snag Dua Arah.','{\"categoryKey\":\"Sleeping Bag\",\"elevGrade\":\"THERMAL HOOD · SLEEP SYSTEM\",\"specs\":\"Insulasi: Hollow Fiber Dacron 600g · Comfort: 5°C · Extreme: -2°C · Ritsleting Anti-Snag Dua Arah.\",\"hasSize\":true,\"sizeLabel\":\"Ukuran Kantong Tidur\",\"defaultSize\":\"Regular (205×75cm)\",\"rentedStock\":2,\"gallery\":[\"\\/images\\/products\\/sleeping-bag\\/3-sleeping-bag-3.jpg\",\"\\/images\\/products\\/sleeping-bag\\/4-sleeping-bag-4.jpg\"],\"sizeOptions\":[{\"label\":\"Regular (205×75cm)\",\"stock\":6},{\"label\":\"Large (220×80cm)\",\"stock\":4}]}','Regular (205×75cm):6 | Large (220×80cm):4',25000.00,365000.00,10,'Baik · Ritsleting 2-Arah & Bersih Wangi','/images/products/sleeping-bag/3-sleeping-bag-3.jpg',1,1),(12,3,'GR-EQ//SLB-12','Sea to Summit Ultralight Mat & Pillow','SEA TO SUMMIT','Air Sprung Cells 40D Ripstop Nylon · Termasuk Pompa Airstream Sack & Bantal Aeros Ultralight · Berat 480g.','{\"categoryKey\":\"Sleeping Bag\",\"elevGrade\":\"R-VALUE 4.2 · ULTRALIGHT PAD\",\"specs\":\"Air Sprung Cells 40D Ripstop Nylon · Termasuk Pompa Airstream Sack & Bantal Aeros Ultralight · Berat 480g.\",\"hasSize\":true,\"sizeLabel\":\"Paket Matras & Bantal\",\"defaultSize\":\"Regular Pad + Pillow\",\"rentedStock\":1,\"gallery\":[\"\\/images\\/products\\/sleeping-bag\\/5-sleeping-bag-5.jpg\",\"\\/images\\/products\\/sleeping-bag\\/2-sleeping-bag-2.jpg\"],\"sizeOptions\":[{\"label\":\"Regular Pad + Pillow\",\"stock\":5},{\"label\":\"Large Pad + Pillow\",\"stock\":3}]}','Regular Pad + Pillow:5 | Large Pad + Pillow:3',22000.00,490000.00,8,'Baik · Katup Multi-Function Anti Bocor','/images/products/sleeping-bag/5-sleeping-bag-5.jpg',1,1),(13,4,'GR-EQ//JKT-13','The North Face Summit Down Parka','THE NORTH FACE','Insulasi: 700-Fill ProDown Water-Repellent · Shell: Pertex Quantum Ripstop Windproof · Kantong Internal Goggle.','{\"categoryKey\":\"Jaket\",\"elevGrade\":\"700-FILL DOWN · SUMMIT THERMAL\",\"specs\":\"Insulasi: 700-Fill ProDown Water-Repellent · Shell: Pertex Quantum Ripstop Windproof · Kantong Internal Goggle.\",\"hasSize\":true,\"sizeLabel\":\"Ukuran Jaket Down\",\"defaultSize\":\"L\",\"rentedStock\":2,\"gallery\":[\"\\/images\\/products\\/jacket\\/2-jacket-2.jpg\",\"\\/images\\/products\\/jacket\\/3-jacket-3.jpg\",\"\\/images\\/products\\/jacket\\/4-jacket-4.jpg\"],\"sizeOptions\":[{\"label\":\"S\",\"stock\":2},{\"label\":\"M\",\"stock\":3},{\"label\":\"L\",\"stock\":4},{\"label\":\"XL\",\"stock\":3}]}','S:2 | M:3 | L:4 | XL:3',55000.00,1580000.00,12,'Baik · Loft Bulu Angsa Mengembang Penuh','/images/products/jacket/2-jacket-2.jpg',1,1),(14,4,'GR-EQ//JKT-14','Patagonia Torrentshell 3L Jacket','PATAGONIA','H2No Performance Standard 3-Layer Waterproof/Breathable · 100% Recycled Nylon Ripstop · Dual Pit-Zips.','{\"categoryKey\":\"Jaket\",\"elevGrade\":\"H2NO SHELL · ALPINE ANORAK\",\"specs\":\"H2No Performance Standard 3-Layer Waterproof\\/Breathable · 100% Recycled Nylon Ripstop · Dual Pit-Zips.\",\"hasSize\":true,\"sizeLabel\":\"Ukuran Jaket (Unisex)\",\"defaultSize\":\"M\",\"rentedStock\":2,\"gallery\":[\"\\/images\\/products\\/jacket\\/5-jacket-5.jpg\",\"\\/images\\/products\\/jacket\\/6-jacket-6.jpg\",\"\\/images\\/products\\/jacket\\/7-jacket-7.jpg\"],\"sizeOptions\":[{\"label\":\"S\",\"stock\":3},{\"label\":\"M\",\"stock\":4},{\"label\":\"L\",\"stock\":5},{\"label\":\"XL\",\"stock\":2}]}','S:3 | M:4 | L:5 | XL:2',45000.00,1220000.00,14,'Baik · Lapisan DWR Anti-Air Aktif','/images/products/jacket/5-jacket-5.jpg',1,1),(15,5,'GR-EQ//BOT-15','Merrell Moab 3 Mid GTX','MERRELL','Pig Suede Leather & Breathable Mesh · GORE-TEX Waterproof Membrane · Vibram TC5+ Outsole 5mm Lug.','{\"categoryKey\":\"Sepatu\",\"elevGrade\":\"VIBRAM TC5+ · MID WATERPROOF\",\"specs\":\"Pig Suede Leather & Breathable Mesh · GORE-TEX Waterproof Membrane · Vibram TC5+ Outsole 5mm Lug.\",\"hasSize\":true,\"sizeLabel\":\"Ukuran Sepatu (EUR)\",\"defaultSize\":\"42\",\"rentedStock\":2,\"gallery\":[\"\\/images\\/products\\/hiking-shoes\\/2-hiking-shoes-2.jpg\",\"\\/images\\/products\\/hiking-shoes\\/3-hiking-shoes-3.jpg\",\"\\/images\\/products\\/hiking-shoes\\/4-hiking-shoes-4.jpg\"],\"sizeOptions\":[{\"label\":\"39\",\"stock\":2},{\"label\":\"40\",\"stock\":3},{\"label\":\"41\",\"stock\":3},{\"label\":\"42\",\"stock\":4},{\"label\":\"43\",\"stock\":3},{\"label\":\"44\",\"stock\":2}]}','39:2 | 40:3 | 41:3 | 42:4 | 43:3 | 44:2',50000.00,1050000.00,17,'Baik · Sol Vibram & Insole Nyaman','/images/products/hiking-shoes/2-hiking-shoes-2.jpg',1,1),(16,5,'GR-EQ//TRS-16','Salomon Speedcross 6 Trail Run','SALOMON','Mud Contagrip Deep Chevron Lugs · EnergyCell+ Midsole · SensiFit Construction · Quicklace One-Pull.','{\"categoryKey\":\"Sepatu\",\"elevGrade\":\"QUICKLACE · MUD CONTAGRIP\",\"specs\":\"Mud Contagrip Deep Chevron Lugs · EnergyCell+ Midsole · SensiFit Construction · Quicklace One-Pull.\",\"hasSize\":true,\"sizeLabel\":\"Ukuran Trail Run (EUR)\",\"defaultSize\":\"41\",\"rentedStock\":1,\"gallery\":[\"\\/images\\/products\\/trail-run-shoes\\/1-trail-run-shoes-1.jpg\",\"\\/images\\/products\\/trail-run-shoes\\/2-trail-run-shoes-2.jpg\",\"\\/images\\/products\\/trail-run-shoes\\/3-trail-run-shoes-3.jpg\"],\"sizeOptions\":[{\"label\":\"39\",\"stock\":2},{\"label\":\"40\",\"stock\":3},{\"label\":\"41\",\"stock\":4},{\"label\":\"42\",\"stock\":4},{\"label\":\"43\",\"stock\":2}]}','39:2 | 40:3 | 41:4 | 42:4 | 43:2',45000.00,990000.00,15,'Baik · Sistem Quicklace & Lug Tajam','/images/products/trail-run-shoes/1-trail-run-shoes-1.jpg',1,1),(17,5,'GR-EQ//TRS-17','Hoka Speedgoat 5 Trail Shoes','HOKA','Vibram Megagrip with Traction Lug 5mm · Double-Layer Jacquard Engineered Mesh · Late-Stage Meta-Rocker.','{\"categoryKey\":\"Sepatu\",\"elevGrade\":\"VIBRAM MEGAGRIP · MAX CUSHION\",\"specs\":\"Vibram Megagrip with Traction Lug 5mm · Double-Layer Jacquard Engineered Mesh · Late-Stage Meta-Rocker.\",\"hasSize\":true,\"sizeLabel\":\"Ukuran Sepatu (EUR)\",\"defaultSize\":\"42\",\"rentedStock\":1,\"gallery\":[\"\\/images\\/products\\/trail-run-shoes\\/4-trail-run-shoes-4.jpg\",\"\\/images\\/products\\/trail-run-shoes\\/5-trail-run-shoes-5.jpg\",\"\\/images\\/products\\/trail-run-shoes\\/6-trail-run-shoes-6.jpg\"],\"sizeOptions\":[{\"label\":\"40\",\"stock\":2},{\"label\":\"41\",\"stock\":3},{\"label\":\"42\",\"stock\":3},{\"label\":\"43\",\"stock\":2},{\"label\":\"44\",\"stock\":1}]}','40:2 | 41:3 | 42:3 | 43:2 | 44:1',48000.00,1080000.00,11,'Baik · Bantalan CMEVA Empuk & Megagrip Utuh','/images/products/trail-run-shoes/4-trail-run-shoes-4.jpg',1,1),(18,6,'GR-EQ//STV-18','Jetboil Flash Cooking System','JETBOIL','Mendidihkan 0.5L Air dalam 100 Detik · FluxRing Heat Exchanger · Lapisan Neoprene dengan Indikator Suhu.','{\"categoryKey\":\"Masak & Lampu\",\"elevGrade\":\"FLUXRING · 100-SEC BOIL\",\"specs\":\"Mendidihkan 0.5L Air dalam 100 Detik · FluxRing Heat Exchanger · Lapisan Neoprene dengan Indikator Suhu.\",\"hasSize\":true,\"sizeLabel\":\"Kapasitas Cup FluxRing\",\"defaultSize\":\"1.0L FluxRing Set\",\"rentedStock\":1,\"gallery\":[\"\\/images\\/products\\/stove-portable\\/2-stove-portable-2.jpg\",\"\\/images\\/products\\/stove-portable\\/3-stove-portable-3.jpg\",\"\\/images\\/products\\/stove-portable\\/4-stove-portable-4.jpg\"],\"sizeOptions\":[{\"label\":\"1.0L FluxRing Set\",\"stock\":4},{\"label\":\"1.8L Sumo Group Set\",\"stock\":2}]}','1.0L FluxRing Set:4 | 1.8L Sumo Group Set:2',35000.00,780000.00,6,'Baik · Indikator Panas Thermochromatic Aktif','/images/products/stove-portable/2-stove-portable-2.jpg',1,1),(19,6,'GR-EQ//HDL-19','Black Diamond Spot 400 Headlamp','BLACK DIAMOND','Output Maks: 400–450 Lumens · Jarak Sorot: 100m · Mode Red Night-Vision · PowerTap Touch · IP67 Waterproof.','{\"categoryKey\":\"Masak & Lampu\",\"elevGrade\":\"450 LUMENS · IP67 WATERPROOF\",\"specs\":\"Output Maks: 400–450 Lumens · Jarak Sorot: 100m · Mode Red Night-Vision · PowerTap Touch · IP67 Waterproof.\",\"hasSize\":true,\"sizeLabel\":\"Paket Baterai\",\"defaultSize\":\"Unit + Rechargeable BD1500\",\"rentedStock\":3,\"gallery\":[\"\\/images\\/products\\/headlamp\\/1-headlamp-1.jpg\",\"\\/images\\/products\\/headlamp\\/2-headlamp-2.jpg\",\"\\/images\\/products\\/headlamp\\/3-headlamp-3.jpg\"],\"sizeOptions\":[{\"label\":\"Unit + Rechargeable BD1500\",\"stock\":8},{\"label\":\"Unit + Extra Pack AAA\",\"stock\":5}]}','Unit + Rechargeable BD1500:8 | Unit + Extra Pack AAA:5',18000.00,380000.00,13,'Baik · Baterai Penuh 100% & Strap Elastis Bersih','/images/products/headlamp/1-headlamp-1.jpg',1,1),(20,6,'GR-EQ//FLS-20','Fenix PD36R Pro Tactical Flashlight','FENIX','Output: 1600 Lumens · Jarak Sorot: 283 Meter · Baterai 21700 Li-ion 5000mAh (Tahan s.d. 42 Jam Eco) · IP68.','{\"categoryKey\":\"Masak & Lampu\",\"elevGrade\":\"1600 LUMENS · USB-C TACTICAL\",\"specs\":\"Output: 1600 Lumens · Jarak Sorot: 283 Meter · Baterai 21700 Li-ion 5000mAh (Tahan s.d. 42 Jam Eco) · IP68.\",\"hasSize\":true,\"sizeLabel\":\"Paket Senter & Diffuser\",\"defaultSize\":\"Senter + Baterai 5000mAh\",\"rentedStock\":1,\"gallery\":[\"\\/images\\/products\\/flashlight\\/1-flashlight-1.jpg\",\"\\/images\\/products\\/flashlight\\/2-flashlight-2.jpg\",\"\\/images\\/products\\/flashlight\\/3-flashlight-3.jpg\"],\"sizeOptions\":[{\"label\":\"Senter + Baterai 5000mAh\",\"stock\":6},{\"label\":\"Senter + Lampion Diffuser\",\"stock\":4}]}','Senter + Baterai 5000mAh:6 | Senter + Lampion Diffuser:4',20000.00,460000.00,10,'Baik · Bodi A6061-T6 Aluminum & Baterai Penuh','/images/products/flashlight/1-flashlight-1.jpg',1,1),(21,7,'GR-EQ//TRK-21','Black Diamond Trail Pro Trekking Pole','BLACK DIAMOND','7075 Aluminum & Carbon Lower Shaft · FlickLock Pro Metal Lever · Cork Ergonomic Grip · Panjang 65–140 cm.','{\"categoryKey\":\"Trekking & Aksesori\",\"elevGrade\":\"CARBON Z-POLE · FLICKLOCK PRO\",\"specs\":\"7075 Aluminum & Carbon Lower Shaft · FlickLock Pro Metal Lever · Cork Ergonomic Grip · Panjang 65–140 cm.\",\"hasSize\":true,\"sizeLabel\":\"Pilihan Paket Pole\",\"defaultSize\":\"Sepasang (2 Batang \\/ Pair)\",\"rentedStock\":3,\"gallery\":[\"\\/images\\/products\\/tracking-pole\\/1-tracking-pole-1.jpg\",\"\\/images\\/products\\/tracking-pole\\/2-tracking-pole-2.jpg\",\"\\/images\\/products\\/tracking-pole\\/3-tracking-pole-3.jpg\"],\"sizeOptions\":[{\"label\":\"1 Batang (Single Pole)\",\"stock\":6},{\"label\":\"Sepasang (2 Batang \\/ Pair)\",\"stock\":7}]}','1 Batang (Single Pole):6 | Sepasang (2 Batang / Pair):7',20000.00,410000.00,13,'Baik · Pengunci FlickLock Pro & Mud Basket Utuh','/images/products/tracking-pole/1-tracking-pole-1.jpg',1,1),(22,7,'GR-EQ//GLV-22','The North Face Montana Gore-Tex Gloves','THE NORTH FACE','DryVent & Windstopper Insert · Heatseeker Eco Thermal Insulation · Etip Touchscreen Compatible Thumb & Index.','{\"categoryKey\":\"Trekking & Aksesori\",\"elevGrade\":\"WINDSTOPPER · E-TIP TOUCH\",\"specs\":\"DryVent & Windstopper Insert · Heatseeker Eco Thermal Insulation · Etip Touchscreen Compatible Thumb & Index.\",\"hasSize\":true,\"sizeLabel\":\"Ukuran Sarung Tangan\",\"defaultSize\":\"L\",\"rentedStock\":2,\"gallery\":[\"\\/images\\/products\\/gloves\\/1-gloves-1.jpg\",\"\\/images\\/products\\/gloves\\/2-gloves-2.jpg\",\"\\/images\\/products\\/gloves\\/3-gloves-3.jpg\"],\"sizeOptions\":[{\"label\":\"M\",\"stock\":4},{\"label\":\"L\",\"stock\":6},{\"label\":\"XL\",\"stock\":3}]}','M:4 | L:6 | XL:3',15000.00,285000.00,13,'Baik · Bagian Dalam Fleece Hangat & Steril','/images/products/gloves/1-gloves-1.jpg',1,1),(23,7,'GR-EQ//HAT-23','Eiger Rimba Tropic Field Hat','EIGER','Ripstop Quick-Dry Nylon · UPF 50+ Sun Protection · Mesh Side Vents · Adjustable Chin Strap Anti-Terbang.','{\"categoryKey\":\"Trekking & Aksesori\",\"elevGrade\":\"UPF 50+ · TROPICAL VENT\",\"specs\":\"Ripstop Quick-Dry Nylon · UPF 50+ Sun Protection · Mesh Side Vents · Adjustable Chin Strap Anti-Terbang.\",\"hasSize\":true,\"sizeLabel\":\"Ukuran Lingkar Kepala\",\"defaultSize\":\"M\\/L (56–58cm)\",\"rentedStock\":1,\"gallery\":[\"\\/images\\/products\\/hat\\/1-hat-1.jpg\",\"\\/images\\/products\\/hat\\/2-hat-2.jpg\",\"\\/images\\/products\\/hat\\/3-hat-3.jpg\"],\"sizeOptions\":[{\"label\":\"M\\/L (56–58cm)\",\"stock\":8},{\"label\":\"XL (59–61cm)\",\"stock\":4}]}','M/L (56–58cm):8 | XL (59–61cm):4',12000.00,175000.00,12,'Baik · Sudah Dicuci Steril & Chin-Strap Lengkap','/images/products/hat/1-hat-1.jpg',1,1),(24,7,'GR-EQ//TRP-24','Ulanzi Zero Y Carbon Travel Tripod','ULANZI','Full Carbon Fiber Legs · Bobot Hanya 1.1 kg · Tinggi Maks 156 cm · Beban Maks 18 kg · Termasuk Holder Smartphone.','{\"categoryKey\":\"Trekking & Aksesori\",\"elevGrade\":\"CARBON TRAVEL · 360 BALLHEAD\",\"specs\":\"Full Carbon Fiber Legs · Bobot Hanya 1.1 kg · Tinggi Maks 156 cm · Beban Maks 18 kg · Termasuk Holder Smartphone.\",\"hasSize\":true,\"sizeLabel\":\"Paket Mount Kamera \\/ HP\",\"defaultSize\":\"Tripod + Arca Plate + Clamp HP\",\"rentedStock\":1,\"gallery\":[\"\\/images\\/products\\/tripod\\/1-tripod-1.jpg\",\"\\/images\\/products\\/tripod\\/2-tripod-2.jpg\",\"\\/images\\/products\\/tripod\\/3-tripod-3.jpg\"],\"sizeOptions\":[{\"label\":\"Tripod + Arca Plate + Clamp HP\",\"stock\":4},{\"label\":\"Tripod + Ballhead Pro\",\"stock\":2}]}','Tripod + Arca Plate + Clamp HP:4 | Tripod + Ballhead Pro:2',30000.00,650000.00,6,'Baik · Kaki Carbon Ringan & Kunci Flip Rapat','/images/products/tripod/1-tripod-1.jpg',1,1);
/*!40000 ALTER TABLE `produk` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stok_barang`
--

DROP TABLE IF EXISTS `stok_barang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stok_barang` (
  `id_stok` int unsigned NOT NULL AUTO_INCREMENT,
  `id_produk` int unsigned NOT NULL,
  `id_user` int unsigned DEFAULT NULL,
  `ukuran_terkait` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `jenis_perubahan` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jumlah_perubahan` int NOT NULL DEFAULT '0',
  `tanggal_perubahan` datetime NOT NULL,
  `keterangan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id_stok`),
  KEY `stok_barang_id_produk_foreign` (`id_produk`),
  KEY `stok_barang_id_user_foreign` (`id_user`),
  CONSTRAINT `stok_barang_id_produk_foreign` FOREIGN KEY (`id_produk`) REFERENCES `produk` (`id_produk`) ON DELETE CASCADE,
  CONSTRAINT `stok_barang_id_user_foreign` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stok_barang`
--

LOCK TABLES `stok_barang` WRITE;
/*!40000 ALTER TABLE `stok_barang` DISABLE KEYS */;
INSERT INTO `stok_barang` VALUES (1,1,1,'2P','SERVIS',1,'2026-12-03 20:34:40','1 unit Eiger Stormhaven (Size 2P) ditandai Perlu Servis oleh Salman (Gudang).'),(2,1,1,'2P','DISEWA',-4,'2026-12-03 20:34:40','Arc\'teryx Beta AR (Size L) diserahkan ke Heikmatiar (#GR-2026-0041).'),(3,1,1,'2P','KEMBALI',1,'2026-12-03 20:34:40','Eiger Stormhaven (Size 4P) dikembalikan kondisi BAIK oleh Queenza.');
/*!40000 ALTER TABLE `stok_barang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id_user` int unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_lengkap` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_hp` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pelanggan',
  `status_aktif` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id_user`),
  UNIQUE KEY `users_username_unique` (`username`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','$2y$12$ZVkHmwDci4pt9mC/RpFGeuQy0vLppzhmVTX1m5lzqtP/zSCpzeRY6','Kiandra Gagah','kiandra@gearora.id','0812-0000-1111','admin',1),(2,'salman','$2y$12$QoGIIA2WmsHupBjqIPSXVeyVEBT9TSB25vlehGsfHlcES515wbPt.','Salman','salman.gudang@gearora.id','0812-0000-1111','petugas_gudang',1),(3,'queenza','$2y$12$joheDmL4erhDVuZGtRTOkeVydBrJmA0zTnok2E4FmOS9nbxdbV/nC','Queenza','queenza.owner@gearora.id','0812-0000-1111','pemilik_usaha',1),(4,'heikmatiar','$2y$12$PChJsp7qpAp2uz1D3D83e.8o3g0RzW0L2hatcEBthNw5W2u0ryXFy','Heikmatiar Rabbaniy','541251139@student.smktelkom-pwt.sch.id','0812-3456-7890','pelanggan',1),(5,'queenza_1','$2y$12$h4ztp/R1IUhJVhn1uPBX6u6JubB7ezEx83Fj0XQrFe9VNQT11ACS6','Queenza','queenza@student.smktelkom-pwt.sch.id','0813-9876-5432','pelanggan',1),(6,'bima.sakti','$2y$12$SrWEdI/iXF7vPm3SdTJ53uxvC6VLlZCJRov.ogDKwO3A8aqC4ocem','Bima Sakti','bima.sakti@gmail.com','0857-1122-3344','pelanggan',1),(7,'raka.trek','$2y$12$Va/9hsMnkqzLpSL9eQKLb.14I9rWj8WsAyJWvPzGdle.H88PRoa5K','Raka Pratama','raka.trek@gmail.com','0821-7788-9900','pelanggan',1);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-03 20:34:41
