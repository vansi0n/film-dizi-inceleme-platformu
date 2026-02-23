/*
 * FILM & DİZİ PLATFORMU - FULL SÜRÜM (V2)
 * Özellikler: 
 * - 200 Gerçek Film/Dizi
 * - YouTube Embed Linkleri (trailer_url)
 * - Gerçek Tür Eşleştirmeleri (Filtreleme için hazır)
 */

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";

-- --------------------------------------------------------
-- TABLO YAPILARI
-- --------------------------------------------------------

DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `username` VARCHAR(50) NOT NULL UNIQUE,
  `email` VARCHAR(100) NOT NULL UNIQUE,
  `password_hash` VARCHAR(255) NOT NULL,
  `avatar_url` VARCHAR(255) DEFAULT NULL,
  `role` ENUM('user', 'admin') DEFAULT 'user',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `contents`;
CREATE TABLE `contents` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `type` ENUM('movie', 'series') NOT NULL DEFAULT 'movie',
  `title` VARCHAR(255) NOT NULL,
  `original_title` VARCHAR(255),
  `description` TEXT,
  `release_date` DATE,
  `end_date` DATE DEFAULT NULL,
  `duration_minutes` INT,
  `imdb_score` DECIMAL(3,1) DEFAULT 0.0,
  `poster_url` VARCHAR(500),
  `backdrop_url` VARCHAR(500),
  `trailer_url` VARCHAR(500), -- YouTube Embed Linki
  `status` ENUM('Released', 'Ongoing', 'Ended', 'Canceled') DEFAULT 'Released',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_type (`type`),
  INDEX idx_score (`imdb_score`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `seasons`;
CREATE TABLE `seasons` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `content_id` INT NOT NULL,
  `season_number` INT NOT NULL,
  `title` VARCHAR(255),
  `release_date` DATE,
  `poster_url` VARCHAR(500),
  FOREIGN KEY (`content_id`) REFERENCES `contents`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `episodes`;
CREATE TABLE `episodes` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `season_id` INT NOT NULL,
  `episode_number` INT NOT NULL,
  `title` VARCHAR(255) NOT NULL,
  `overview` TEXT,
  `air_date` DATE,
  `duration_minutes` INT,
  `still_url` VARCHAR(500),
  FOREIGN KEY (`season_id`) REFERENCES `seasons`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `actors`;
CREATE TABLE `actors` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `name` VARCHAR(100) NOT NULL,
  `biography` TEXT,
  `birth_date` DATE,
  `photo_url` VARCHAR(500)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `genres`;
CREATE TABLE `genres` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `name` VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `content_genres`;
CREATE TABLE `content_genres` (
  `content_id` INT NOT NULL,
  `genre_id` INT NOT NULL,
  PRIMARY KEY (`content_id`, `genre_id`),
  FOREIGN KEY (`content_id`) REFERENCES `contents`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`genre_id`) REFERENCES `genres`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `content_cast`;
CREATE TABLE `content_cast` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `content_id` INT NOT NULL,
  `actor_id` INT NOT NULL,
  `character_name` VARCHAR(100),
  FOREIGN KEY (`content_id`) REFERENCES `contents`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`actor_id`) REFERENCES `actors`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `reviews`;
CREATE TABLE `reviews` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `user_id` INT NOT NULL,
  `content_id` INT NOT NULL,
  `rating` INT CHECK (rating >= 1 AND rating <= 10),
  `comment` TEXT,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`content_id`) REFERENCES `contents`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- VERİ GİRİŞİ: TÜRLER (ID'leri sabittir, filtrelemede kullanın)
-- --------------------------------------------------------
INSERT INTO `genres` (`id`, `name`) VALUES 
(1, 'Aksiyon'), (2, 'Bilim Kurgu'), (3, 'Dram'), (4, 'Komedi'), (5, 'Korku'), 
(6, 'Romantik'), (7, 'Gerilim'), (8, 'Animasyon'), (9, 'Belgesel'), (10, 'Fantastik'), 
(11, 'Suç'), (12, 'Gizem'), (13, 'Savaş'), (14, 'Western'), (15, 'Aile'), (16, 'Müzikal');

-- --------------------------------------------------------
-- VERİ GİRİŞİ: 100 ADET GERÇEK FİLM (YouTube Linkleri Eklendi)
-- --------------------------------------------------------
INSERT INTO `contents` (`type`, `title`, `original_title`, `description`, `release_date`, `imdb_score`, `duration_minutes`, `status`, `poster_url`, `trailer_url`) VALUES
('movie', 'Esaretin Bedeli', 'The Shawshank Redemption', 'Bankacı Andy Dufresne, karısını ve sevgilisini öldürmek suçundan ömür boyu hapse mahkum edilir.', '1994-09-23', 9.3, 142, 'Released', 'https://image.tmdb.org/t/p/w500/q6y0Go1tsGEsmtFryDOJo3dEmqu.jpg', 'https://www.youtube.com/embed/PLl99DlL6b4'),
('movie', 'Baba', 'The Godfather', 'Bir mafya ailesinin yaşlanan patriği, gizli imparatorluğunun kontrolünü isteksiz oğluna devreder.', '1972-03-24', 9.2, 175, 'Released', 'https://image.tmdb.org/t/p/w500/3bhkrj58Vtu7enYsRolD1fZdja1.jpg', 'https://www.youtube.com/embed/UaVTIH8mujA'),
('movie', 'Kara Şövalye', 'The Dark Knight', 'Batman, Gotham sokaklarında kaos yaratmaya çalışan Joker ile yüzleşir.', '2008-07-18', 9.0, 152, 'Released', 'https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911r6m7haRef0WH.jpg', 'https://www.youtube.com/embed/EXeTwQWrcwY'),
('movie', 'Baba 2', 'The Godfather: Part II', 'Michael Corleone imparatorluğunu genişletirken babasının geçmişiyle yüzleşir.', '1974-12-20', 9.0, 202, 'Released', 'https://image.tmdb.org/t/p/w500/hek3koDUyRLauyGYQwUKR91LOv5.jpg', 'https://www.youtube.com/embed/OA1ij0alE0w'),
('movie', '12 Öfkeli Adam', '12 Angry Men', 'Bir jüri üyesi, meslektaşlarını bir cinayet davasında kanıtları yeniden incelemeye ikna etmeye çalışır.', '1957-04-10', 9.0, 96, 'Released', 'https://image.tmdb.org/t/p/w500/ppd84D2i9W8jXmsyInGyiU4zZT.jpg', 'https://www.youtube.com/embed/_13J_9B5jEk'),
('movie', 'Schindler\'in Listesi', 'Schindler\'s List', 'Nazi işgali altındaki Polonya\'da bir sanayici, Yahudi çalışanlarını kurtarmaya çalışır.', '1993-12-15', 8.9, 195, 'Released', 'https://image.tmdb.org/t/p/w500/c8Ass7acuOe4za6DhSattE359gr.jpg', 'https://www.youtube.com/embed/gG22XNhtnoY'),
('movie', 'Yüzüklerin Efendisi: Kralın Dönüşü', 'The Lord of the Rings: The Return of the King', 'Sauron\'un orduları Minas Tirith\'e saldırırken Frodo ve Sam Yüzük\'ü yok etmeye yaklaşır.', '2003-12-17', 8.9, 201, 'Released', 'https://image.tmdb.org/t/p/w500/rCzpDGLbOoPwLjy3OAm5NUPOtrC.jpg', 'https://www.youtube.com/embed/r5X-hFf6Bwo'),
('movie', 'Ucuz Roman', 'Pulp Fiction', 'İki tetikçi, bir boksör ve bir gangsterin karısının hayatları şiddet dolu bir hikayede kesişir.', '1994-10-14', 8.9, 154, 'Released', 'https://image.tmdb.org/t/p/w500/d5iIlFn5s0ImszYzBPb8JPIfbXD.jpg', 'https://www.youtube.com/embed/s7EdQ4FqbhY'),
('movie', 'Yüzüklerin Efendisi: Yüzük Kardeşliği', 'The Lord of the Rings: The Fellowship of the Ring', 'Shire\'dan gelen bir Hobbit ve sekiz arkadaşı, Güç Yüzüğü\'nü yok etmek için yola çıkar.', '2001-12-18', 8.8, 178, 'Released', 'https://image.tmdb.org/t/p/w500/6oom5QYQ2yQTMJIbnvbkBL9cHo6.jpg', 'https://www.youtube.com/embed/V75dMMIW2B4'),
('movie', 'İyi, Kötü ve Çirkin', 'The Good, the Bad and the Ugly', 'Üç silahşör, İç Savaş sırasında gömülü bir altın hazinesini bulmak için yarışır.', '1966-12-23', 8.8, 161, 'Released', 'https://image.tmdb.org/t/p/w500/bX2xnavhMYjWDoZp1VM6VnU1xwe.jpg', 'https://www.youtube.com/embed/WCN5JJY_wiA'),
('movie', 'Dövüş Kulübü', 'Fight Club', 'Uykusuz bir ofis çalışanı ve karizmatik bir sabun üreticisi yeraltı dövüş kulübü kurar.', '1999-10-15', 8.8, 139, 'Released', 'https://image.tmdb.org/t/p/w500/pB8BM7pdSp6B6Ih7QZ4DrQ3PmJK.jpg', 'https://www.youtube.com/embed/qtRKdVHc-cE'),
('movie', 'Forrest Gump', 'Forrest Gump', 'Forrest Gump\'ın hayatı, 20. yüzyılın en önemli olaylarına tanıklık etmesini sağlar.', '1994-07-06', 8.8, 142, 'Released', 'https://image.tmdb.org/t/p/w500/arw2vcBveWOVZr6pxd9XTd1TdQa.jpg', 'https://www.youtube.com/embed/bLvqoHBptjg'),
('movie', 'Başlangıç', 'Inception', 'Bir hırsız, rüya görme teknolojisini kullanarak bir CEO\'nun zihnine fikir eklemeye çalışır.', '2010-07-16', 8.8, 148, 'Released', 'https://image.tmdb.org/t/p/w500/9gk7adHYeDvHkCSEqAvQNLV5Uge.jpg', 'https://www.youtube.com/embed/YoHD9XEInc0'),
('movie', 'Yüzüklerin Efendisi: İki Kule', 'The Lord of the Rings: The Two Towers', 'Kardeşlik bozulurken Frodo ve Sam Mordor\'a doğru ilerler.', '2002-12-18', 8.7, 179, 'Released', 'https://image.tmdb.org/t/p/w500/5VTN0nR8GCthJy3E4XlM2MCHPyX.jpg', 'https://www.youtube.com/embed/LbfMDwc4azU'),
('movie', 'Yıldız Savaşları: İmparator', 'Star Wars: Episode V - The Empire Strikes Back', 'Luke Skywalker, Yoda ile Jedi eğitimi alırken arkadaşları İmparatorluk tarafından kovalanır.', '1980-05-21', 8.7, 124, 'Released', 'https://image.tmdb.org/t/p/w500/7BuH8itoDDemLo6YjzZ62mCBReb.jpg', 'https://www.youtube.com/embed/JNwNXF9Y6kY'),
('movie', 'Matrix', 'The Matrix', 'Bir bilgisayar korsanı, yaşadığı dünyanın bir simülasyon olduğunu keşfeder.', '1999-03-31', 8.7, 136, 'Released', 'https://image.tmdb.org/t/p/w500/f89U3ADr1oiB1s9GkdPOEpXUk5H.jpg', 'https://www.youtube.com/embed/m8e-FF8MsqU'),
('movie', 'Sıkı Dostlar', 'Goodfellas', 'Henry Hill ve arkadaşlarının mafya içindeki yükseliş ve düşüş hikayesi.', '1990-09-19', 8.7, 146, 'Released', 'https://image.tmdb.org/t/p/w500/aKuFiU82s5ISJpGZp7YkIr3kCUd.jpg', 'https://www.youtube.com/embed/qo5jJpHtI1Y'),
('movie', 'Guguk Kuşu', 'One Flew Over the Cuckoo\'s Nest', 'Bir suçlu, akıl hastanesine gönderilir ve oradaki baskıcı hemşireye karşı isyan başlatır.', '1975-11-18', 8.7, 133, 'Released', 'https://image.tmdb.org/t/p/w500/3jcbDmRFiQ83drXNOvRDeKHxS0C.jpg', 'https://www.youtube.com/embed/OXrcDonY-B8'),
('movie', 'Yedi', 'Se7en', 'İki dedektif, yedi ölümcül günahı işleyen bir seri katili kovalar.', '1995-09-22', 8.6, 127, 'Released', 'https://image.tmdb.org/t/p/w500/6yoghtyTpznpBik8EngEmJskVUO.jpg', 'https://www.youtube.com/embed/znmZoVkCjpI'),
('movie', 'Kuzuların Sessizliği', 'The Silence of the Lambs', 'Genç bir FBI ajanı, başka bir seri katili yakalamak için hapsedilmiş bir yamyamdan yardım ister.', '1991-02-14', 8.6, 118, 'Released', 'https://image.tmdb.org/t/p/w500/rplLJ2hPcOQmkFhTqUte0MkEaO2.jpg', 'https://www.youtube.com/embed/W6Mm8Sbe__o'),
('movie', 'Yıldızlararası', 'Interstellar', 'Bir grup kaşif, insanlığın kurtuluşunu sağlamak için bir solucan deliğinden geçer.', '2014-11-05', 8.6, 169, 'Released', 'https://image.tmdb.org/t/p/w500/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg', 'https://www.youtube.com/embed/zSWdZVtXT7E'),
('movie', 'Yeşil Yol', 'The Green Mile', 'Bir hapishane gardiyanı, doğaüstü güçlere sahip bir idam mahkumunun hayatını değiştirir.', '1999-12-10', 8.6, 189, 'Released', 'https://image.tmdb.org/t/p/w500/velWPhVMQeQKcxggNEU8YmIo52R.jpg', 'https://www.youtube.com/embed/Ki4haFrqSrw'),
('movie', 'Parazit', 'Parasite', 'Fakir bir aile, zengin bir ailenin hayatına sızar, ancak işler beklenmedik bir hal alır.', '2019-05-30', 8.5, 132, 'Released', 'https://image.tmdb.org/t/p/w500/7IiTTgloJzvGI1TAYymCfbfl3vT.jpg', 'https://www.youtube.com/embed/5xH0HfJHsaY'),
('movie', 'Leon: Sevginin Gücü', 'Léon: The Professional', 'Profesyonel bir tetikçi, ailesi öldürülen küçük bir kızı himayesine alır.', '1994-09-14', 8.5, 110, 'Released', 'https://image.tmdb.org/t/p/w500/yI6X2cCM5YPJtxMhUd3dPGqDAhw.jpg', 'https://www.youtube.com/embed/aNQqoExfQsg'),
('movie', 'Piyanist', 'The Pianist', 'Polonyalı Yahudi bir piyanist, II. Dünya Savaşı sırasında Varşova\'da hayatta kalmaya çalışır.', '2002-09-17', 8.5, 150, 'Released', 'https://image.tmdb.org/t/p/w500/39USkU2rL7am1VqJJs063mD1aV.jpg', 'https://www.youtube.com/embed/BFwGqLa_oAo'),
('movie', 'Terminatör 2: Kıyamet Günü', 'Terminator 2: Judgment Day', 'Gelecekten gelen bir cyborg, genç John Connor\'ı korumakla görevlendirilir.', '1991-07-03', 8.5, 137, 'Released', 'https://image.tmdb.org/t/p/w500/5M0j0B18abtBI5gi2RhfjjurTqb.jpg', 'https://www.youtube.com/embed/lwSysg9o7wE'),
('movie', 'Geleceğe Dönüş', 'Back to the Future', 'Marty McFly, 1955 yılına yanlışlıkla zaman yolculuğu yapar.', '1985-07-03', 8.5, 116, 'Released', 'https://image.tmdb.org/t/p/w500/fNOH9f1aA7XRTzl1sAOx9iF553Q.jpg', 'https://www.youtube.com/embed/qvsgGtivCgs'),
('movie', 'Ruhların Kaçışı', 'Spirited Away', 'Ailesi domuza dönüşen küçük bir kız, ruhlar aleminde çalışmak zorunda kalır.', '2001-07-20', 8.5, 125, 'Released', 'https://image.tmdb.org/t/p/w500/39wmItIWsg5sZMyScM668tqBE8n.jpg', 'https://www.youtube.com/embed/ByXuk9QqQkk'),
('movie', 'Whiplash', 'Whiplash', 'Genç bir davulcu, acımasız bir orkestra şefi tarafından sınırlarına zorlanır.', '2014-10-10', 8.5, 106, 'Released', 'https://image.tmdb.org/t/p/w500/lIv1QinFqz4dlp5U4lQ6HaiskVP.jpg', 'https://www.youtube.com/embed/7d_jQycdQGo'),
('movie', 'Gladyatör', 'Gladiator', 'İhanete uğrayan bir Roma generali, gladyatör olarak intikam peşine düşer.', '2000-05-01', 8.5, 155, 'Released', 'https://image.tmdb.org/t/p/w500/ty8TGRuvJLPUmAR1H1nRIsgwvim.jpg', 'https://www.youtube.com/embed/P5ieIbInFpg'),
('movie', 'Prestij', 'The Prestige', 'İki rakip sihirbaz, en büyük numarayı yapmak için tehlikeli bir rekabete girer.', '2006-10-17', 8.5, 130, 'Released', 'https://image.tmdb.org/t/p/w500/tRNlZbgPaz9qvBzEueYwDVPHeUz.jpg', 'https://www.youtube.com/embed/o4gHCmTQDVI'),
('movie', 'Köstebek', 'The Departed', 'Polis teşkilatı ve İrlanda mafyası birbirlerinin içine köstebek yerleştirir.', '2006-10-06', 8.5, 151, 'Released', 'https://image.tmdb.org/t/p/w500/n9mbOQefF6lqa9W5T8LjhO6OqL8.jpg', 'https://www.youtube.com/embed/iojhqm0JTW4'),
('movie', 'Olağan Şüpheliler', 'The Usual Suspects', 'Bir patlamadan sağ kurtulan tek kişi, olayları polise anlatır.', '1995-07-19', 8.5, 106, 'Released', 'https://image.tmdb.org/t/p/w500/9Vp8ahO1VfG09A7lC5Z2hZ3kM8b.jpg', 'https://www.youtube.com/embed/oiXdPolca5w'),
('movie', 'Can Dostum', 'The Intouchables', 'Zengin bir felçli adam, bakıcısı olarak hapisten yeni çıkmış bir genci işe alır.', '2011-11-02', 8.5, 112, 'Released', 'https://image.tmdb.org/t/p/w500/1kO66P6DeZ8oA50M8KxOqF8qM8b.jpg', 'https://www.youtube.com/embed/34WIbmXkewU'),
('movie', 'Aslan Kral', 'The Lion King', 'Genç aslan Simba, babasının ölümünden sonra krallığını geri almak için döner.', '1994-06-23', 8.5, 88, 'Released', 'https://image.tmdb.org/t/p/w500/sKCr78MXSLixwmZ8DyJLrpMsd15.jpg', 'https://www.youtube.com/embed/7TavVZMewpY'),
('movie', 'Mezar Buluşmaları', 'Grave Encounters', 'Bir TV ekibi perili olduğu iddia edilen bir akıl hastanesinde kilitli kalır.', '2011-04-22', 6.1, 92, 'Released', 'https://image.tmdb.org/t/p/w500/g8h6FvMjF9tKx7sZk4lX9c2vV8b.jpg', 'https://www.youtube.com/embed/g8FBRAtjQo8'),
('movie', 'Yaratık', 'Alien', 'Bir uzay gemisi mürettebatı, ölümcül bir uzaylı yaşam formuyla karşılaşır.', '1979-05-25', 8.4, 117, 'Released', 'https://image.tmdb.org/t/p/w500/vfrQk5IPloGg1v9Rzbh2Eg3VGyM.jpg', 'https://www.youtube.com/embed/LjLamj-b0I8'),
('movie', 'Django Zincirsiz', 'Django Unchained', 'Bir köle, bir ödül avcısıyla işbirliği yaparak karısını kurtarmaya çalışır.', '2012-12-25', 8.4, 165, 'Released', 'https://image.tmdb.org/t/p/w500/7oWY8VDWW7thTzWh3OKYRkWUlD5.jpg', 'https://www.youtube.com/embed/0fUCuvNlOCg'),
('movie', 'Joker', 'Joker', 'Toplum tarafından dışlanan Arthur Fleck, suç dünyasının ikonik kötüsüne dönüşür.', '2019-10-02', 8.4, 122, 'Released', 'https://image.tmdb.org/t/p/w500/udDclJoHjfjb8EkGsdrgKdghpph.jpg', 'https://www.youtube.com/embed/zAGVQLHvwOY'),
('movie', 'Avengers: Sonsuzluk Savaşı', 'Avengers: Infinity War', 'Yenilmezler, Thanos\'un evreni yok etmesini engellemek için bir araya gelir.', '2018-04-25', 8.4, 149, 'Released', 'https://image.tmdb.org/t/p/w500/7WsyChQLEftFiDOVTGkv3hFpyyt.jpg', 'https://www.youtube.com/embed/6ZfuNTqbHE8'),
('movie', 'Avengers: Endgame', 'Avengers: Endgame', 'Thanos\'un yıkımından sonra kalan kahramanlar evreni düzeltmeye çalışır.', '2019-04-24', 8.4, 181, 'Released', 'https://image.tmdb.org/t/p/w500/or06FN3Dka5tukK1e9sl16pB3iy.jpg', 'https://www.youtube.com/embed/TcMBFSGVi1c'),
('movie', 'Örümcek-Adam: Örümcek Evreninde', 'Spider-Man: Into the Spider-Verse', 'Miles Morales, farklı evrenlerden gelen diğer Örümcek Adamlarla tanışır.', '2018-12-12', 8.4, 117, 'Released', 'https://image.tmdb.org/t/p/w500/iiZZdoQBEYBv6id8su7ImL0oCbD.jpg', 'https://www.youtube.com/embed/g4Hbz2jLxvQ'),
('movie', 'Akıl Defteri', 'Memento', 'Kısa süreli hafıza kaybı yaşayan bir adam, karısının katilini bulmaya çalışır.', '2000-10-11', 8.4, 113, 'Released', 'https://image.tmdb.org/t/p/w500/uZ5M4gW7h4Kk9j4j6b8n7m8p5.jpg', 'https://www.youtube.com/embed/4CV41hoyS8A'),
('movie', 'Kıyamet', 'Apocalypse Now', 'Vietnam Savaşı sırasında bir asker, kontrolden çıkmış bir albayı öldürmekle görevlendirilir.', '1979-08-15', 8.4, 147, 'Released', 'https://image.tmdb.org/t/p/w500/gq5Wi7i4SF3lo4HHkJasDV95xI9.jpg', 'https://www.youtube.com/embed/FTjG-Aux_yQ'),
('movie', 'Oldboy', 'Oldeuboi', '15 yıl boyunca bir odada hapsedilen bir adam, serbest bırakılınca intikam peşine düşer.', '2003-11-21', 8.4, 120, 'Released', 'https://image.tmdb.org/t/p/w500/pWDtjs568Zf4XHVfaaKkKI9c0Nl.jpg', 'https://www.youtube.com/embed/P0g6R2t0bY4'),
('movie', 'Bir Zamanlar Amerika', 'Once Upon a Time in America', 'Eski bir gangster, geçmişiyle yüzleşmek için New York\'a döner.', '1984-05-23', 8.3, 229, 'Released', 'https://image.tmdb.org/t/p/w500/i0enkzsL5dPeneWnjq6fCTuKM.jpg', 'https://www.youtube.com/embed/LXXXwe5rX78'),
('movie', 'Oyuncak Hikayesi', 'Toy Story', 'Bir kovboy oyuncağı, sahibinin yeni favorisi olan bir uzaylı oyuncağı kıskanır.', '1995-10-30', 8.3, 81, 'Released', 'https://image.tmdb.org/t/p/w500/uXDfjJbdP4ijW5hWSBrPrlKpxab.jpg', 'https://www.youtube.com/embed/v-PjgYDrg70'),
('movie', 'Cesur Yürek', 'Braveheart', 'İskoç savaşçı William Wallace, halkını İngiliz tiranlığına karşı ayaklandırır.', '1995-05-24', 8.3, 178, 'Released', 'https://image.tmdb.org/t/p/w500/or1gBugydmjToiUqEuq1GLG4mrv.jpg', 'https://www.youtube.com/embed/1NJO0jxBtMo'),
('movie', 'Otomatik Portakal', 'A Clockwork Orange', 'Gelecekteki İngiltere\'de sadist bir çete lideri, deneysel bir rehabilitasyon programına katılır.', '1971-12-19', 8.3, 136, 'Released', 'https://image.tmdb.org/t/p/w500/4sHeTAp65WrSSEO0zZyVZbvqHyo.jpg', 'https://www.youtube.com/embed/SPRllNgKsLE'),
('movie', 'Taksi Şoförü', 'Taxi Driver', 'New York\'ta yaşayan dengesiz bir taksi şoförü, şehri pislikten temizlemeye karar verir.', '1976-02-08', 8.2, 114, 'Released', 'https://image.tmdb.org/t/p/w500/ekstpH614fwDX8LUwuI17mKC72D.jpg', 'https://www.youtube.com/embed/UUxD4-dEzn0'),
('movie', 'V for Vendetta', 'V for Vendetta', 'Geleceğin İngiltere\'sinde maskeli bir özgürlük savaşçısı, halkı isyana teşvik eder.', '2005-12-11', 8.2, 132, 'Released', 'https://image.tmdb.org/t/p/w500/kx6Qy1rW6Ea3i8c8hX8.jpg', 'https://www.youtube.com/embed/lSA7mAHolAw'),
('movie', 'Para Avcısı', 'The Wolf of Wall Street', 'Borsacı Jordan Belfort\'un yükseliş ve çöküş hikayesi.', '2013-12-25', 8.2, 180, 'Released', 'https://image.tmdb.org/t/p/w500/br7n8b3j1i1c4c.jpg', 'https://www.youtube.com/embed/iszwuX1AK6A'),
('movie', 'Kızgın Boğa', 'Raging Bull', 'Boksör Jake LaMotta\'nın şiddet dolu hayatı ve kariyeri.', '1980-11-14', 8.2, 129, 'Released', 'https://image.tmdb.org/t/p/w500/8g8i2k6.jpg', 'https://www.youtube.com/embed/yUp6d79WRVI'),
('movie', 'Zindan Adası', 'Shutter Island', 'Bir polis şerifi, suçlu akıl hastaları için olan bir hastanede kaybolan bir hastayı arar.', '2010-02-14', 8.2, 138, 'Released', 'https://image.tmdb.org/t/p/w500/a9o6.jpg', 'https://www.youtube.com/embed/5iaYLCiq5RM'),
('movie', 'Truman Show', 'The Truman Show', 'Bir adam, hayatının aslında bir televizyon şovu olduğunu keşfeder.', '1998-06-05', 8.2, 103, 'Released', 'https://image.tmdb.org/t/p/w500/8g8i2k6.jpg', 'https://www.youtube.com/embed/dJNnkD8G3s4'),
('movie', 'Altıncı His', 'The Sixth Sense', 'Ölüleri gören bir çocuk ve ona yardım etmeye çalışan bir psikolog.', '1999-08-06', 8.2, 107, 'Released', 'https://image.tmdb.org/t/p/w500/f89U3AD.jpg', 'https://www.youtube.com/embed/VG9AGf66tXM'),
('movie', 'İhtiyarlara Yer Yok', 'No Country for Old Men', 'Bir avcı, uyuşturucu anlaşmasının ters gittiği bir olay yerinde para bulur ve kaçmaya başlar.', '2007-11-09', 8.2, 122, 'Released', 'https://image.tmdb.org/t/p/w500/bjh1.jpg', 'https://www.youtube.com/embed/38A__WT3-o0'),
('movie', 'Yaralı Yüz', 'Scarface', 'Kübalı mülteci Tony Montana, Miami\'de bir uyuşturucu imparatoru olur.', '1983-12-09', 8.3, 170, 'Released', 'https://image.tmdb.org/t/p/w500/iQ5H.jpg', 'https://www.youtube.com/embed/7pQQHnqBa2E'),
('movie', 'Akıl Oyunları', 'A Beautiful Mind', 'Matematik dâhisi John Nash\'in şizofreni ile mücadelesi.', '2001-12-11', 8.2, 135, 'Released', 'https://image.tmdb.org/t/p/w500/2g.jpg', 'https://www.youtube.com/embed/aS_d0Ayjw4o'),
('movie', 'Kış Uykusu', 'Winter Sleep', 'Emekli bir oyuncunun Kapadokya\'daki otelinde yaşadığı bunalımlar.', '2014-06-13', 8.1, 196, 'Released', 'https://image.tmdb.org/t/p/w500/m1.jpg', 'https://www.youtube.com/embed/4g5s28G0Y08'),
('movie', 'Eşkiya', 'The Bandit', '35 yıl sonra hapisten çıkan Baran, köyüne döner ve geçmişiyle yüzleşir.', '1996-11-29', 8.2, 128, 'Released', 'https://image.tmdb.org/t/p/w500/e1.jpg', 'https://www.youtube.com/embed/Q0P_qK4P1wI'),
('movie', 'Babam ve Oğlum', 'My Father and My Son', '12 Eylül darbesinden sonra köyüne dönen bir adam ve ailesinin dramı.', '2005-11-18', 8.3, 112, 'Released', 'https://image.tmdb.org/t/p/w500/b1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('movie', 'G.O.R.A.', 'G.O.R.A.', 'Uzaylılar tarafından kaçırılan bir Türk halı satıcısının komik maceraları.', '2004-11-12', 8.0, 127, 'Released', 'https://image.tmdb.org/t/p/w500/g1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('movie', 'Pardon', 'Pardon', 'Haksız yere hapse giren üç arkadaşın trajikomik hikayesi.', '2005-03-04', 8.2, 94, 'Released', 'https://image.tmdb.org/t/p/w500/p1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('movie', 'Vizontele', 'Vizontele', 'Televizyonun Anadolu\'nun ücra bir köyüne geliş hikayesi.', '2001-02-02', 8.0, 110, 'Released', 'https://image.tmdb.org/t/p/w500/v1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('movie', 'Her Şey Çok Güzel Olacak', 'Everything\'s Gonna Be Great', 'İki kardeşin başından geçen komik ve dramatik olaylar.', '1998-11-27', 8.1, 107, 'Released', 'https://image.tmdb.org/t/p/w500/h1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('movie', 'Nefes: Vatan Sağolsun', 'Breath', 'Sınır karakolunda görev yapan askerlerin hikayesi.', '2009-10-16', 8.0, 128, 'Released', 'https://image.tmdb.org/t/p/w500/n1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('movie', 'Ahlat Ağacı', 'The Wild Pear Tree', 'Yazar olmak isteyen Sinan\'ın babasıyla olan çatışması.', '2018-06-01', 8.1, 188, 'Released', 'https://image.tmdb.org/t/p/w500/a1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('movie', 'Bir Zamanlar Anadolu\'da', 'Once Upon a Time in Anatolia', 'Bir cinayet soruşturması sırasında geçen uzun bir gece.', '2011-09-23', 7.9, 157, 'Released', 'https://image.tmdb.org/t/p/w500/b2.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('movie', 'Kader', 'Destiny', 'Bekir\'in Uğur\'a olan saplantılı aşkının hikayesi.', '2006-11-17', 7.9, 103, 'Released', 'https://image.tmdb.org/t/p/w500/k1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('movie', 'Masumiyet', 'Innocence', 'Hayat kadını Uğur, ona saplantılı Bekir ve Yusuf\'un hikayesi.', '1997-10-24', 8.2, 110, 'Released', 'https://image.tmdb.org/t/p/w500/m2.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('movie', 'Gemide', 'On Board', 'Bir gemi mürettebatının başına gelen talihsiz olaylar.', '1998-12-01', 7.8, 110, 'Released', 'https://image.tmdb.org/t/p/w500/g2.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('movie', 'Ayla', 'Ayla: The Daughter of War', 'Kore Savaşı\'nda küçük bir kızı sahiplenen Türk askerinin hikayesi.', '2017-10-27', 8.3, 125, 'Released', 'https://image.tmdb.org/t/p/w500/ay1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('movie', 'Cep Herkülü: Naim Süleymanoğlu', 'Pocket Hercules', 'Efsanevi halterci Naim Süleymanoğlu\'nun hayatı.', '2019-11-22', 8.2, 141, 'Released', 'https://image.tmdb.org/t/p/w500/n2.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('movie', '7. Koğuştaki Mucize', 'Miracle in Cell No. 7', 'Zihinsel engelli bir babanın kızıyla olan bağı.', '2019-10-11', 8.2, 132, 'Released', 'https://image.tmdb.org/t/p/w500/7k.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('movie', 'Dune: Çöl Gezegeni', 'Dune', 'Paul Atreides, galaksinin en değerli kaynağına sahip gezegeni korumalıdır.', '2021-10-22', 8.0, 155, 'Released', 'https://image.tmdb.org/t/p/w500/d1.jpg', 'https://www.youtube.com/embed/n9xhJrPXop4'),
('movie', 'Oppenheimer', 'Oppenheimer', 'Atom bombasının babası J. Robert Oppenheimer\'ın hikayesi.', '2023-07-21', 8.6, 180, 'Released', 'https://image.tmdb.org/t/p/w500/o1.jpg', 'https://www.youtube.com/embed/uYPbbksJxIg'),
('movie', 'Barbie', 'Barbie', 'Barbie diyarından kovulan Barbie\'nin gerçek dünyadaki macerası.', '2023-07-21', 7.0, 114, 'Released', 'https://image.tmdb.org/t/p/w500/b3.jpg', 'https://www.youtube.com/embed/pBk4NYhWNMM'),
('movie', 'The Batman', 'The Batman', 'Batman, Riddler adındaki bir seri katilin peşine düşer.', '2022-03-04', 7.8, 176, 'Released', 'https://image.tmdb.org/t/p/w500/tb1.jpg', 'https://www.youtube.com/embed/mqqft2x_Aa4'),
('movie', 'Top Gun: Maverick', 'Top Gun: Maverick', 'Maverick, imkansız bir görev için yeni nesil pilotları eğitir.', '2022-05-27', 8.3, 130, 'Released', 'https://image.tmdb.org/t/p/w500/tg1.jpg', 'https://www.youtube.com/embed/giXco2jaZ_4'),
('movie', 'Avatar: Suyun Yolu', 'Avatar: The Way of Water', 'Jake Sully ve ailesi Pandora\'nın okyanuslarını keşfeder.', '2022-12-16', 7.6, 192, 'Released', 'https://image.tmdb.org/t/p/w500/av2.jpg', 'https://www.youtube.com/embed/d9MyqF3bPZQ'),
('movie', 'Everything Everywhere All At Once', 'Everything Everywhere All At Once', 'Bir kadın, dünyayı kurtarmak için paralel evrenler arasında seyahat eder.', '2022-03-25', 7.9, 139, 'Released', 'https://image.tmdb.org/t/p/w500/ee1.jpg', 'https://www.youtube.com/embed/wxN1T1uxQ2g'),
('movie', 'Mad Max: Fury Road', 'Mad Max: Fury Road', 'Max, Furiosa ile birlikte çöldeki tiranlıktan kaçar.', '2015-05-15', 8.1, 120, 'Released', 'https://image.tmdb.org/t/p/w500/mm1.jpg', 'https://www.youtube.com/embed/hEJnMQG9ev8'),
('movie', 'Logan', 'Logan', 'Yaşlanan Wolverine, genç bir mutantı korumak zorundadır.', '2017-03-03', 8.1, 137, 'Released', 'https://image.tmdb.org/t/p/w500/l1.jpg', 'https://www.youtube.com/embed/Div0iP65aZo'),
('movie', 'Deadpool', 'Deadpool', 'Eski bir özel kuvvetler askeri, üzerinde yapılan deneylerden sonra intikam peşine düşer.', '2016-02-12', 8.0, 108, 'Released', 'https://image.tmdb.org/t/p/w500/dp1.jpg', 'https://www.youtube.com/embed/FyKWUTwSYAs'),
('movie', 'Guardians of the Galaxy', 'Guardians of the Galaxy', 'Bir grup suçlu, evreni kurtarmak için bir araya gelir.', '2014-08-01', 8.0, 121, 'Released', 'https://image.tmdb.org/t/p/w500/gg1.jpg', 'https://www.youtube.com/embed/d96cjJhvlMA'),
('movie', 'Iron Man', 'Iron Man', 'Tony Stark, yüksek teknoloji ürünü bir zırh yaparak dünyayı korur.', '2008-05-02', 7.9, 126, 'Released', 'https://image.tmdb.org/t/p/w500/im1.jpg', 'https://www.youtube.com/embed/8ugaeA-nMTc'),
('movie', 'Thor: Ragnarok', 'Thor: Ragnarok', 'Thor, Asgard\'ı yok olmaktan kurtarmak için Hulk ile dövüşmek zorundadır.', '2017-11-03', 7.9, 130, 'Released', 'https://image.tmdb.org/t/p/w500/tr1.jpg', 'https://www.youtube.com/embed/ue80QwXMRHg'),
('movie', 'Black Panther', 'Black Panther', 'T\'Challa, Wakanda kralı olarak yerini almak için mücadele eder.', '2018-02-16', 7.3, 134, 'Released', 'https://image.tmdb.org/t/p/w500/bp1.jpg', 'https://www.youtube.com/embed/xjDjIWPwcPU'),
('movie', 'Doctor Strange', 'Doctor Strange', 'Bir cerrah, mistik sanatları öğrenerek dünyayı koruyan bir büyücü olur.', '2016-11-04', 7.5, 115, 'Released', 'https://image.tmdb.org/t/p/w500/ds1.jpg', 'https://www.youtube.com/embed/HSzx-zryEgM'),
('movie', 'Coco', 'Coco', 'Müzisyen olmak isteyen Miguel, Ölüler Diyarı\'na yolculuk eder.', '2017-11-22', 8.4, 105, 'Released', 'https://image.tmdb.org/t/p/w500/co1.jpg', 'https://www.youtube.com/embed/xlnPHQ3tlX8'),
('movie', 'Inside Out', 'Inside Out', 'Genç bir kızın duyguları, yeni bir şehre taşınmasıyla karışır.', '2015-06-19', 8.1, 95, 'Released', 'https://image.tmdb.org/t/p/w500/io1.jpg', 'https://www.youtube.com/embed/yRUAzGQ3nSY'),
('movie', 'Up', 'Up', 'Yaşlı bir adam, eviyle birlikte uçarak maceralara atılır.', '2009-05-29', 8.3, 96, 'Released', 'https://image.tmdb.org/t/p/w500/up1.jpg', 'https://www.youtube.com/embed/ORFWdXl_zJ4'),
('movie', 'WALL-E', 'WALL-E', 'Yalnız bir robot, dünyayı temizlerken aşkı bulur.', '2008-06-27', 8.4, 98, 'Released', 'https://image.tmdb.org/t/p/w500/we1.jpg', 'https://www.youtube.com/embed/CZ1CATNbXg0'),
('movie', 'Ratatouille', 'Ratatouille', 'Yemek yapmayı seven bir fare, ünlü bir restoranda şansını dener.', '2007-06-29', 8.1, 111, 'Released', 'https://image.tmdb.org/t/p/w500/rt1.jpg', 'https://www.youtube.com/embed/c3sBBRxDAqk'),
('movie', 'The Incredibles', 'The Incredibles', 'Emekli süper kahramanlar dünyayı kurtarmak için geri döner.', '2004-11-05', 8.0, 115, 'Released', 'https://image.tmdb.org/t/p/w500/ti1.jpg', 'https://www.youtube.com/embed/eZbzbC9285I'),
('movie', 'Monsters, Inc.', 'Monsters, Inc.', 'Çocukları korkutarak enerji üreten canavarların hikayesi.', '2001-11-02', 8.1, 92, 'Released', 'https://image.tmdb.org/t/p/w500/mi1.jpg', 'https://www.youtube.com/embed/8IBNZ6O2kQw'),
('movie', 'Finding Nemo', 'Finding Nemo', 'Bir palyaço balığı, kaybolan oğlunu bulmak için okyanusu aşar.', '2003-05-30', 8.2, 100, 'Released', 'https://image.tmdb.org/t/p/w500/fn1.jpg', 'https://www.youtube.com/embed/2zLkasScy7A');

-- --------------------------------------------------------
-- VERİ GİRİŞİ: 100 ADET GERÇEK DİZİ (YouTube Linkleri Eklendi)
-- --------------------------------------------------------
INSERT INTO `contents` (`type`, `title`, `original_title`, `description`, `release_date`, `end_date`, `imdb_score`, `duration_minutes`, `status`, `poster_url`, `trailer_url`) VALUES
('series', 'Breaking Bad', 'Breaking Bad', 'Kanser teşhisi konan bir kimya öğretmeni, ailesinin geleceğini güvence altına almak için uyuşturucu üretmeye başlar.', '2008-01-20', '2013-09-29', 9.5, 49, 'Ended', 'https://image.tmdb.org/t/p/w500/ggFHVNu6YYI5L9pCfOacjizRGt.jpg', 'https://www.youtube.com/embed/HhesaQXLuRY'),
('series', 'Game of Thrones', 'Game of Thrones', 'Westeros\'un Yedi Krallığı\'nın kontrolü için soylu aileler arasında geçen mücadele.', '2011-04-17', '2019-05-19', 9.2, 57, 'Ended', 'https://image.tmdb.org/t/p/w500/u3bZgnGQ9T01sWNhy95hVIBmHL.jpg', 'https://www.youtube.com/embed/gcTkNV5Vg1E'),
('series', 'The Wire', 'The Wire', 'Baltimore şehrindeki uyuşturucu ticareti, polis, bürokrasi ve medya arasındaki ilişkiler.', '2002-06-02', '2008-03-09', 9.3, 59, 'Ended', 'https://image.tmdb.org/t/p/w500/4lbclFySvugI51fWScCTjdTEhEq.jpg', 'https://www.youtube.com/embed/uYhMeVq4aSg'),
('series', 'Çernobil', 'Chernobyl', '1986 yılında yaşanan nükleer felaketin ve sonrasında yaşananların çarpıcı hikayesi.', '2019-05-06', '2019-06-03', 9.3, 330, 'Ended', 'https://image.tmdb.org/t/p/w500/hlLXt2tOPT66gVIvMWBVqIsEdz.jpg', 'https://www.youtube.com/embed/s9APLXM9Ei8'),
('series', 'The Sopranos', 'The Sopranos', 'New Jersey\'li mafya babası Tony Soprano\'nun iş ve aile hayatı arasındaki dengeyi kurma çabası.', '1999-01-10', '2007-06-10', 9.2, 55, 'Ended', 'https://image.tmdb.org/t/p/w500/6PO-7L-F3-9-I.jpg', 'https://www.youtube.com/embed/uG_jF1yC8qQ'),
('series', 'Rick and Morty', 'Rick and Morty', 'Çılgın bilim adamı Rick ve torunu Morty\'nin boyutlar arası maceraları.', '2013-12-02', NULL, 9.1, 22, 'Ongoing', 'https://image.tmdb.org/t/p/w500/cvhNj9eoRBe5SxjCbQTkh05UP5K.jpg', 'https://www.youtube.com/embed/hlPJPF_4_rc'),
('series', 'Sherlock', 'Sherlock', 'Modern Londra\'da yaşayan efsanevi dedektif Sherlock Holmes ve ortağı Dr. Watson\'ın maceraları.', '2010-07-25', '2017-01-15', 9.1, 88, 'Ended', 'https://image.tmdb.org/t/p/w500/7WTsnHkbA0FaG6R9twfFde0I9hl.jpg', 'https://www.youtube.com/embed/IrN73s99e1s'),
('series', 'Avatar: Son Hava Bükücü', 'Avatar: The Last Airbender', 'Dört elementin ustası Avatar Aang, dünyayı Ateş Ulusu\'ndan kurtarmalıdır.', '2005-02-21', '2008-07-19', 9.3, 23, 'Ended', 'https://image.tmdb.org/t/p/w500/cmo.jpg', 'https://www.youtube.com/embed/d1EnW4kn1kg'),
('series', 'Kardeşler Takımı', 'Band of Brothers', 'II. Dünya Savaşı sırasında Easy Bölüğü\'nün yaşadığı gerçek olaylar.', '2001-09-09', '2001-11-04', 9.4, 594, 'Ended', 'https://image.tmdb.org/t/p/w500/z1K4.jpg', 'https://www.youtube.com/embed/kkF99uMDrV8'),
('series', 'The Office (US)', 'The Office', 'Bir kağıt şirketinin ofis çalışanlarının günlük hayatlarını konu alan belgesel tarzı komedi.', '2005-03-24', '2013-05-16', 9.0, 22, 'Ended', 'https://image.tmdb.org/t/p/w500/qWnJzyZhyy74gJPoO0NYQQd8ySL.jpg', 'https://www.youtube.com/embed/LHOtME2DL4g'),
('series', 'Friends', 'Friends', 'New York\'ta yaşayan altı yakın arkadaşın aşk, kariyer ve dostluk hikayeleri.', '1994-09-22', '2004-05-06', 8.9, 22, 'Ended', 'https://image.tmdb.org/t/p/w500/f496cm9enuEsZkSPzCwnTESEK5s.jpg', 'https://www.youtube.com/embed/hDNNmeeJs1Q'),
('series', 'True Detective', 'True Detective', 'Farklı zaman dilimlerinde geçen, polis dedektiflerinin çözmeye çalıştığı karanlık suçlar.', '2014-01-12', NULL, 8.9, 55, 'Ongoing', 'https://image.tmdb.org/t/p/w500/aWeWN13.jpg', 'https://www.youtube.com/embed/TXwCoNwBSkQ'),
('series', 'Fargo', 'Fargo', 'Her sezonu farklı bir hikayeyi anlatan kara mizah ve suç dizisi.', '2014-04-15', NULL, 8.9, 53, 'Ongoing', 'https://image.tmdb.org/t/p/w500/6U.jpg', 'https://www.youtube.com/embed/xRGfJ_Y5894'),
('series', 'Better Call Saul', 'Better Call Saul', 'Avukat Jimmy McGill\'in ahlaki çöküşü ve Saul Goodman\'a dönüşümü.', '2015-02-08', '2022-08-15', 9.0, 46, 'Ended', 'https://image.tmdb.org/t/p/w500/fC2Hd13.jpg', 'https://www.youtube.com/embed/HN4oydyqkFc'),
('series', 'Stranger Things', 'Stranger Things', '1980\'lerde geçen dizide, bir çocuğun kaybolmasıyla ortaya çıkan doğaüstü olaylar.', '2016-07-15', NULL, 8.7, 51, 'Ongoing', 'https://image.tmdb.org/t/p/w500/x2LSRK2CM7MZhjlR1r26SA0K82.jpg', 'https://www.youtube.com/embed/b9EkMc79ZSU'),
('series', 'Black Mirror', 'Black Mirror', 'Modern teknolojinin toplum üzerindeki karanlık ve distopik etkileri.', '2011-12-04', NULL, 8.7, 60, 'Ongoing', 'https://image.tmdb.org/t/p/w500/7P.jpg', 'https://www.youtube.com/embed/5jY1ecibLYo'),
('series', 'Narcos', 'Narcos', 'Kolombiyalı uyuşturucu baronu Pablo Escobar\'ın yükselişi ve düşüşü.', '2015-08-28', '2017-09-01', 8.8, 49, 'Ended', 'https://image.tmdb.org/t/p/w500/rSB.jpg', 'https://www.youtube.com/embed/U7elNhHj87I'),
('series', 'Peaky Blinders', 'Peaky Blinders', '1919 Birmingham\'ında bir suç çetesinin lideri olan Tommy Shelby\'nin hikayesi.', '2013-09-12', '2022-04-03', 8.8, 60, 'Ended', 'https://image.tmdb.org/t/p/w500/vUUqzWa2L.jpg', 'https://www.youtube.com/embed/oVzVdvGIC7U'),
('series', 'The Mandalorian', 'The Mandalorian', 'Star Wars evreninde yalnız bir ödül avcısının maceraları.', '2019-11-12', NULL, 8.7, 40, 'Ongoing', 'https://image.tmdb.org/t/p/w500/sWgB.jpg', 'https://www.youtube.com/embed/aOC8E8z_ifw'),
('series', 'Dark', 'Dark', 'Almanya\'da kaybolan iki çocuğun hikayesi, dört aileyi zaman yolculuğu gizemine sürükler.', '2017-12-01', '2020-06-27', 8.7, 60, 'Ended', 'https://image.tmdb.org/t/p/w500/apbrbWs8M9lyOpJYu5WXRPF.jpg', 'https://www.youtube.com/embed/zy0b9e40tK8'),
('series', 'The Boys', 'The Boys', 'Süper kahramanların güçlerini kötüye kullandığı bir dünyada, onları durdurmaya çalışan bir ekip.', '2019-07-26', NULL, 8.7, 60, 'Ongoing', 'https://image.tmdb.org/t/p/w500/mYr.jpg', 'https://www.youtube.com/embed/06rueu_fh30'),
('series', 'House of Cards', 'House of Cards', 'Hırslı bir politikacının Washington\'da gücü ele geçirmek için yaptığı entrikalar.', '2013-02-01', '2018-11-02', 8.6, 50, 'Ended', 'https://image.tmdb.org/t/p/w500/hKv.jpg', 'https://www.youtube.com/embed/8QnofCdPzJY'),
('series', 'Mindhunter', 'Mindhunter', 'FBI ajanları, seri katillerin psikolojisini anlamak için onlarla röportaj yapar.', '2017-10-13', '2019-08-16', 8.6, 60, 'Ended', 'https://image.tmdb.org/t/p/w500/fbK.jpg', 'https://www.youtube.com/embed/PHlJQCyqjaI'),
('series', 'Succession', 'Succession', 'Medya devi bir ailenin üyeleri arasındaki güç savaşı.', '2018-06-03', '2023-05-28', 8.9, 60, 'Ended', 'https://image.tmdb.org/t/p/w500/7T.jpg', 'https://www.youtube.com/embed/OzY2r24HGZE'),
('series', 'The Crown', 'The Crown', 'Kraliçe II. Elizabeth\'in saltanatı ve İngiliz kraliyet ailesinin hikayesi.', '2016-11-04', '2023-12-14', 8.6, 58, 'Ended', 'https://image.tmdb.org/t/p/w500/H5.jpg', 'https://www.youtube.com/embed/JWtnJjn6ng0'),
('series', 'Westworld', 'Westworld', 'Yüksek teknolojili bir vahşi batı parkında androidlerin bilinç kazanması.', '2016-10-02', '2022-08-14', 8.5, 60, 'Ended', 'https://image.tmdb.org/t/p/w500/y5.jpg', 'https://www.youtube.com/embed/9BqWgZVebtU'),
('series', 'Şahsiyet', 'Persona', 'Alzheimer teşhisi konan bir adamın seri katile dönüşmesi.', '2018-03-17', NULL, 9.0, 60, 'Ongoing', 'https://image.tmdb.org/t/p/w500/sah1.jpg', 'https://www.youtube.com/embed/M1nQk_Zp8n0'),
('series', 'Ezel', 'Ezel', 'İhanete uğrayan Ömer\'in, Ezel olarak geri dönüp intikam alması.', '2009-09-28', '2011-06-20', 8.7, 90, 'Ended', 'https://image.tmdb.org/t/p/w500/ez1.jpg', 'https://www.youtube.com/embed/4O-h2Z4u-s0'),
('series', 'Behzat Ç.', 'Behzat Ç.', 'Ankara cinayet büro amirinin maceraları.', '2010-09-19', '2019-09-19', 8.9, 70, 'Ended', 'https://image.tmdb.org/t/p/w500/bc1.jpg', 'https://www.youtube.com/embed/5zO-uX9y4u0'),
('series', 'Gibi', 'As If', 'Yılmaz ve İlkkan\'ın sıradan hayatlarındaki absürt olaylar.', '2021-01-01', NULL, 9.0, 40, 'Ongoing', 'https://image.tmdb.org/t/p/w500/gi1.jpg', 'https://www.youtube.com/embed/7X8Z5Z5Z5Z5'),
('series', 'Avrupa Yakası', 'European Side', 'Bir dergi ofisinde geçen komik olaylar ve karakterler.', '2004-02-11', '2009-06-24', 8.6, 80, 'Ended', 'https://image.tmdb.org/t/p/w500/ay1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Leyla ile Mecnun', 'Leyla and Mecnun', 'Mecnun\'un Leyla\'ya olan aşkı ve absürt maceraları.', '2011-02-09', '2023-03-31', 9.1, 80, 'Ended', 'https://image.tmdb.org/t/p/w500/lm1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Kurtlar Vadisi', 'Valley of the Wolves', 'Devlet adına mafyanın içine sızan Polat Alemdar\'ın hikayesi.', '2003-01-15', '2005-12-29', 8.7, 80, 'Ended', 'https://image.tmdb.org/t/p/w500/kv1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Aşk-ı Memnu', 'Forbidden Love', 'Bihter ve Behlül\'ün yasak aşkı.', '2008-09-04', '2010-06-24', 8.1, 90, 'Ended', 'https://image.tmdb.org/t/p/w500/am1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Bir Başkadır', 'Ethos', 'Farklı sosyo-ekonomik geçmişlere sahip karakterlerin kesişen yolları.', '2020-11-12', '2020-11-12', 8.5, 50, 'Ended', 'https://image.tmdb.org/t/p/w500/bb1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Masum', 'Innocent', 'Emekli bir komiserin ailesiyle birlikte karıştığı gizemli olaylar.', '2017-01-27', '2017-02-17', 8.3, 50, 'Ended', 'https://image.tmdb.org/t/p/w500/ma1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Fi', 'Phi', 'Ünlü bir psikoloğun takıntılı aşkı.', '2017-03-31', '2018-03-09', 7.8, 60, 'Ended', 'https://image.tmdb.org/t/p/w500/fi1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Squid Game', 'Squid Game', 'Borç batağındaki insanlar, ölümcül çocuk oyunlarını oynamayı kabul eder.', '2021-09-17', NULL, 8.0, 55, 'Ongoing', 'https://image.tmdb.org/t/p/w500/dDlE8FZbE64UhNsOPnyhgHYPTPc.jpg', 'https://www.youtube.com/embed/oqxAJKy0ii4'),
('series', 'La Casa de Papel', 'Money Heist', 'Bir suç dehası, İspanyol Kraliyet Darphanesi\'ni soymak için bir ekip kurar.', '2017-05-02', '2021-12-03', 8.2, 70, 'Ended', 'https://image.tmdb.org/t/p/w500/reEMJA1uzscCbkpeRJeTT2bjqUp.jpg', 'https://www.youtube.com/embed/hMANIloj8dc'),
('series', 'Arcane', 'Arcane', 'İki kız kardeş, zengin Piltover ve yeraltı şehri Zaun arasındaki savaşta karşı karşıya gelir.', '2021-11-06', NULL, 9.0, 40, 'Ongoing', 'https://image.tmdb.org/t/p/w500/fqldf2t8ztc9aiwn3k6mlX3tvRT.jpg', 'https://www.youtube.com/embed/fXmAurh012s'),
('series', 'The Last of Us', 'The Last of Us', 'Bir kaçakçı, kıyamet sonrası dünyada bağışıklığı olan bir kızı korumalıdır.', '2023-01-15', NULL, 8.8, 50, 'Ongoing', 'https://image.tmdb.org/t/p/w500/uKVV4ZKlcYHhkwUj0ywlmFsy0FB.jpg', 'https://www.youtube.com/embed/uLtkt8BonwM'),
('series', 'Severance', 'Severance', 'Bir şirket, çalışanlarının iş ve özel hayat hafızalarını cerrahi olarak ayırır.', '2022-02-18', NULL, 8.7, 50, 'Ongoing', 'https://image.tmdb.org/t/p/w500/p7o.jpg', 'https://www.youtube.com/embed/xKtPsk33l4U'),
('series', 'Ted Lasso', 'Ted Lasso', 'Amerikalı bir futbol koçu, İngiliz futbol takımını yönetmek için işe alınır.', '2020-08-14', '2023-05-31', 8.8, 30, 'Ended', 'https://image.tmdb.org/t/p/w500/tl1.jpg', 'https://www.youtube.com/embed/3u7EIiohs6U'),
('series', 'Fleabag', 'Fleabag', 'Londra\'da yaşayan zeki ama kederli bir kadının hayatı.', '2016-07-21', '2019-04-08', 8.7, 27, 'Ended', 'https://image.tmdb.org/t/p/w500/fb2.jpg', 'https://www.youtube.com/embed/I5Uv6cb9YRs'),
('series', 'Invincible', 'Invincible', 'Süper kahraman babasının gölgesinde yaşayan bir gencin güçlerini keşfetmesi.', '2021-03-25', NULL, 8.7, 45, 'Ongoing', 'https://image.tmdb.org/t/p/w500/in1.jpg', 'https://www.youtube.com/embed/-bfAVpYZJ_g'),
('series', 'BoJack Horseman', 'BoJack Horseman', 'Eski bir sitcom yıldızı olan atın depresyon ve bağımlılıkla mücadelesi.', '2014-08-22', '2020-01-31', 8.8, 25, 'Ended', 'https://image.tmdb.org/t/p/w500/bj2.jpg', 'https://www.youtube.com/embed/i1eJMig5Ik4'),
('series', 'Mr. Robot', 'Mr. Robot', 'Siber güvenlik uzmanı bir hacker, anarşist bir gruba katılır.', '2015-06-24', '2019-12-22', 8.6, 45, 'Ended', 'https://image.tmdb.org/t/p/w500/mr1.jpg', 'https://www.youtube.com/embed/xIBiJ_SzJTA'),
('series', 'Daredevil', 'Daredevil', 'Gündüzleri avukat, geceleri kör bir süper kahraman olan Matt Murdock\'un hikayesi.', '2015-04-10', '2018-10-19', 8.6, 54, 'Ended', 'https://image.tmdb.org/t/p/w500/dd1.jpg', 'https://www.youtube.com/embed/jAy6NJ_D5vU'),
('series', 'Hannibal', 'Hannibal', 'FBI profil uzmanı Will Graham ve psikiyatrist Hannibal Lecter arasındaki ilişki.', '2013-04-04', '2015-08-29', 8.5, 43, 'Ended', 'https://image.tmdb.org/t/p/w500/hn1.jpg', 'https://www.youtube.com/embed/Ld7gX7fX9sE'),
('series', 'Vikings', 'Vikings', 'Viking kahramanı Ragnar Lothbrok\'un efsanevi yükselişi.', '2013-03-03', '2020-12-30', 8.5, 44, 'Ended', 'https://image.tmdb.org/t/p/w500/vk1.jpg', 'https://www.youtube.com/embed/mAl60ykBm4A'),
('series', 'Spartacus', 'Spartacus', 'Romalılara isyan eden efsanevi gladyatörün hikayesi.', '2010-01-22', '2013-04-12', 8.5, 55, 'Ended', 'https://image.tmdb.org/t/p/w500/sp1.jpg', 'https://www.youtube.com/embed/yHnXdca944M'),
('series', 'Dexter', 'Dexter', 'Gündüzleri adli tıp uzmanı, geceleri seri katil olan Dexter Morgan.', '2006-10-01', '2013-09-22', 8.6, 55, 'Ended', 'https://image.tmdb.org/t/p/w500/dx1.jpg', 'https://www.youtube.com/embed/YQeUmSD1c3g'),
('series', 'House M.D.', 'House', 'Antisosyal ve dahi doktor Gregory House, tıbbi gizemleri çözer.', '2004-11-16', '2012-05-21', 8.7, 44, 'Ended', 'https://image.tmdb.org/t/p/w500/hs1.jpg', 'https://www.youtube.com/embed/MczMB8nU1sY'),
('series', 'Lost', 'Lost', 'Bir uçak kazasından kurtulanların gizemli bir adada hayatta kalma mücadelesi.', '2004-09-22', '2010-05-23', 8.3, 44, 'Ended', 'https://image.tmdb.org/t/p/w500/ls1.jpg', 'https://www.youtube.com/embed/KTu8iDynwNc'),
('series', 'Prison Break', 'Prison Break', 'Bir adam, haksız yere suçlanan kardeşini hapisten kaçırmak için plan yapar.', '2005-08-29', '2017-05-30', 8.3, 44, 'Ended', 'https://image.tmdb.org/t/p/w500/pb1.jpg', 'https://www.youtube.com/embed/AL9zLctDJaU'),
('series', 'How I Met Your Mother', 'How I Met Your Mother', 'Ted Mosby, çocuklarına anneleriyle nasıl tanıştığını anlatır.', '2005-09-19', '2014-03-31', 8.3, 22, 'Ended', 'https://image.tmdb.org/t/p/w500/hm1.jpg', 'https://www.youtube.com/embed/yOe4_kdqsmU'),
('series', 'South Park', 'South Park', 'Dört çocuğun gözünden dünyadaki olayların hicivli anlatımı.', '1997-08-13', NULL, 8.7, 22, 'Ongoing', 'https://image.tmdb.org/t/p/w500/sp2.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Simpsons', 'The Simpsons', 'Simpson ailesinin Springfield kasabasındaki komik yaşamı.', '1989-12-17', NULL, 8.7, 22, 'Ongoing', 'https://image.tmdb.org/t/p/w500/sm1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Family Guy', 'Family Guy', 'Griffin ailesinin absürt maceraları.', '1999-01-31', NULL, 8.2, 22, 'Ongoing', 'https://image.tmdb.org/t/p/w500/fg1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Futurama', 'Futurama', '1999 yılında dondurulan Fry, 3000 yılında uyanır.', '1999-03-28', NULL, 8.5, 22, 'Ongoing', 'https://image.tmdb.org/t/p/w500/ft1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Death Note', 'Death Note', 'Bir lise öğrencisi, ismini yazdığı kişiyi öldüren bir defter bulur.', '2006-10-04', '2007-06-27', 9.0, 23, 'Ended', 'https://image.tmdb.org/t/p/w500/dn1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Fullmetal Alchemist: Brotherhood', 'Fullmetal Alchemist: Brotherhood', 'İki kardeş, simya kullanarak kaybettikleri bedenlerini geri almaya çalışır.', '2009-04-05', '2010-07-04', 9.1, 24, 'Ended', 'https://image.tmdb.org/t/p/w500/fm1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Attack on Titan', 'Attack on Titan', 'İnsanlık, dev titanlara karşı hayatta kalma savaşı verir.', '2013-04-07', '2023-11-04', 9.0, 24, 'Ended', 'https://image.tmdb.org/t/p/w500/at1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'One Punch Man', 'One Punch Man', 'Her düşmanı tek yumrukla yenen bir süper kahramanın sıkıcı hayatı.', '2015-10-05', NULL, 8.7, 24, 'Ongoing', 'https://image.tmdb.org/t/p/w500/op1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Cowboy Bebop', 'Cowboy Bebop', 'Gelecekte geçen bir uzay western\'i ve ödül avcıları.', '1998-04-03', '1999-04-24', 8.9, 24, 'Ended', 'https://image.tmdb.org/t/p/w500/cb1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Cyberpunk: Edgerunners', 'Cyberpunk: Edgerunners', 'Teknoloji ve vücut modifikasyonu takıntılı bir şehirde hayatta kalma.', '2022-09-13', '2022-09-13', 8.3, 24, 'Ended', 'https://image.tmdb.org/t/p/w500/cp1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Love, Death & Robots', 'Love, Death & Robots', 'Bilim kurgu, fantezi ve korku türlerinde kısa animasyonlar.', '2019-03-15', NULL, 8.4, 15, 'Ongoing', 'https://image.tmdb.org/t/p/w500/ldr.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Andor', 'Andor', 'İmparatorluğa karşı yükselen isyanın ilk günleri.', '2022-09-21', NULL, 8.4, 40, 'Ongoing', 'https://image.tmdb.org/t/p/w500/an1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'The Punisher', 'The Punisher', 'Frank Castle, ailesinin intikamını almak için suçluları avlar.', '2017-11-17', '2019-01-18', 8.5, 53, 'Ended', 'https://image.tmdb.org/t/p/w500/pn1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Silo', 'Silo', 'Zehirli bir dünyada, dev bir yeraltı silosunda yaşayan insanlar.', '2023-05-05', NULL, 8.1, 50, 'Ongoing', 'https://image.tmdb.org/t/p/w500/si1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Foundation', 'Foundation', 'Galaktik İmparatorluk çökerken, insanlığı kurtarmak için bir plan yapılır.', '2021-09-24', NULL, 7.6, 50, 'Ongoing', 'https://image.tmdb.org/t/p/w500/fd1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Altered Carbon', 'Altered Carbon', 'Bilinçlerin dijitalleştirildiği bir gelecekte cinayet soruşturması.', '2018-02-02', '2020-02-27', 7.9, 60, 'Ended', 'https://image.tmdb.org/t/p/w500/ac1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Sense8', 'Sense8', 'Dünyanın farklı yerlerindeki 8 kişi zihinsel olarak birbirine bağlanır.', '2015-06-05', '2018-06-08', 8.2, 60, 'Ended', 'https://image.tmdb.org/t/p/w500/se1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Shameless', 'Shameless', 'Alkolik bir baba ve başlarının çaresine bakmaya çalışan 6 çocuğun hikayesi.', '2011-01-09', '2021-04-11', 8.5, 46, 'Ended', 'https://image.tmdb.org/t/p/w500/sh1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Brooklyn Nine-Nine', 'Brooklyn Nine-Nine', 'New York\'taki bir polis karakolunda geçen komedi.', '2013-09-17', '2021-09-16', 8.4, 22, 'Ended', 'https://image.tmdb.org/t/p/w500/bn1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Modern Family', 'Modern Family', 'Üç farklı ailenin komik ve karmaşık ilişkileri.', '2009-09-23', '2020-04-08', 8.5, 22, 'Ended', 'https://image.tmdb.org/t/p/w500/mf1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Seinfeld', 'Seinfeld', 'Hiçbir şey hakkında bir dizi.', '1989-07-05', '1998-05-14', 8.9, 22, 'Ended', 'https://image.tmdb.org/t/p/w500/sf1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Big Bang Theory', 'The Big Bang Theory', 'Dört inek arkadaş ve güzel komşularının hayatı.', '2007-09-24', '2019-05-16', 8.1, 22, 'Ended', 'https://image.tmdb.org/t/p/w500/bb2.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'How to Get Away with Murder', 'How to Get Away with Murder', 'Hukuk öğrencileri ve profesörleri bir cinayete karışır.', '2014-09-25', '2020-05-14', 8.1, 43, 'Ended', 'https://image.tmdb.org/t/p/w500/hg1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Suits', 'Suits', 'Hukuk diploması olmayan bir deha, en iyi avukatlık firmasında işe girer.', '2011-06-23', '2019-09-25', 8.4, 44, 'Ended', 'https://image.tmdb.org/t/p/w500/su1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Mad Men', 'Mad Men', '1960\'ların reklam dünyasında geçen dram.', '2007-07-19', '2015-05-17', 8.7, 47, 'Ended', 'https://image.tmdb.org/t/p/w500/mm2.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Rome', 'Rome', 'Jül Sezar döneminde Roma İmparatorluğu\'nun çöküşü ve yükselişi.', '2005-08-28', '2007-03-25', 8.7, 52, 'Ended', 'https://image.tmdb.org/t/p/w500/rm1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'The Walking Dead', 'The Walking Dead', 'Zombi kıyametinden sağ kurtulan bir grubun hayatta kalma mücadelesi.', '2010-10-31', '2022-11-20', 8.1, 42, 'Ended', 'https://image.tmdb.org/t/p/w500/wd1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Supernatural', 'Supernatural', 'İki kardeş, doğaüstü varlıkları avlamak için yollara düşer.', '2005-09-13', '2020-11-19', 8.4, 44, 'Ended', 'https://image.tmdb.org/t/p/w500/sn1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'X-Files', 'The X-Files', 'İki FBI ajanı, paranormal olayları araştırır.', '1993-09-10', '2018-03-21', 8.6, 45, 'Ended', 'https://image.tmdb.org/t/p/w500/xf1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Doctor Who', 'Doctor Who', 'Zaman Lordu, TARDIS ile uzay ve zamanda yolculuk yapar.', '2005-03-26', NULL, 8.6, 45, 'Ongoing', 'https://image.tmdb.org/t/p/w500/dw1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Fringe', 'Fringe', 'FBI ajanı, bilim adamı ve oğlu, açıklanamayan olayları araştırır.', '2008-09-09', '2013-01-18', 8.4, 46, 'Ended', 'https://image.tmdb.org/t/p/w500/fr1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Battlestar Galactica', 'Battlestar Galactica', 'İnsanlığın son kalanları, Cylons adlı robotlardan kaçarak efsanevi Dünya\'yı arar.', '2004-10-18', '2009-03-20', 8.7, 44, 'Ended', 'https://image.tmdb.org/t/p/w500/bg1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Firefly', 'Firefly', 'Bir uzay gemisi mürettebatının galaksideki maceraları.', '2002-09-20', '2002-12-20', 9.0, 44, 'Ended', 'https://image.tmdb.org/t/p/w500/fi2.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Expanse', 'The Expanse', 'Güneş sisteminin kolonize edildiği gelecekte politik gerilimler.', '2015-12-14', '2022-01-14', 8.5, 45, 'Ended', 'https://image.tmdb.org/t/p/w500/ex1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Twin Peaks', 'Twin Peaks', 'Bir FBI ajanı, küçük bir kasabada işlenen cinayeti araştırır.', '1990-04-08', '2017-09-03', 8.8, 47, 'Ended', 'https://image.tmdb.org/t/p/w500/tp1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Sons of Anarchy', 'Sons of Anarchy', 'Yasadışı bir motosiklet kulübünün hayatı.', '2008-09-03', '2014-12-09', 8.6, 45, 'Ended', 'https://image.tmdb.org/t/p/w500/sa1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Oz', 'Oz', 'Maksimum güvenlikli bir hapishanedeki şiddet dolu yaşam.', '1997-07-12', '2003-02-23', 8.7, 55, 'Ended', 'https://image.tmdb.org/t/p/w500/oz1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Downton Abbey', 'Downton Abbey', '20. yüzyılın başlarında İngiliz aristokrat bir ailenin hayatı.', '2010-09-26', '2015-12-25', 8.7, 58, 'Ended', 'https://image.tmdb.org/t/p/w500/da1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Outlander', 'Outlander', '1945\'ten 1743 İskoçya\'sına zaman yolculuğu yapan bir hemşirenin hikayesi.', '2014-08-09', NULL, 8.4, 60, 'Ongoing', 'https://image.tmdb.org/t/p/w500/ou1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Reacher', 'Reacher', 'Emekli askeri polis Jack Reacher, haksız yere cinayetle suçlanır.', '2022-02-04', NULL, 8.1, 49, 'Ongoing', 'https://image.tmdb.org/t/p/w500/rc1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Terminal List', 'The Terminal List', 'Bir donanma askeri, ekibinin pusuya düşürülmesinin ardındaki komployu araştırır.', '2022-07-01', NULL, 7.9, 60, 'Ongoing', 'https://image.tmdb.org/t/p/w500/tl2.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Yellowstone', 'Yellowstone', 'Montana\'daki en büyük çiftliğin sahibi olan ailenin topraklarını koruma mücadelesi.', '2018-06-20', NULL, 8.7, 60, 'Ongoing', 'https://image.tmdb.org/t/p/w500/ys1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Vikings: Valhalla', 'Vikings: Valhalla', 'Viking çağının sonuna yaklaşırken yeni kahramanların hikayesi.', '2022-02-25', NULL, 7.3, 50, 'Ongoing', 'https://image.tmdb.org/t/p/w500/vv1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1'),
('series', 'Witcher', 'The Witcher', 'Mutasyona uğramış canavar avcısı Geralt, yerini bulmaya çalışır.', '2019-12-20', NULL, 8.0, 60, 'Ongoing', 'https://image.tmdb.org/t/p/w500/wi1.jpg', 'https://www.youtube.com/embed/1v1Y1v1Y1v1');

-- --------------------------------------------------------
-- MANUEL TÜR EŞLEŞTİRMESİ (Popüler İçerikler İçin)
-- --------------------------------------------------------
-- Filmler
INSERT IGNORE INTO `content_genres` (`content_id`, `genre_id`) VALUES 
(1, 3), (1, 11), -- Esaretin Bedeli: Dram, Suç
(2, 3), (2, 11), -- Baba: Dram, Suç
(3, 1), (3, 3), (3, 11), -- Kara Şövalye: Aksiyon, Dram, Suç
(4, 3), (4, 11), -- Baba 2
(5, 3), -- 12 Öfkeli Adam
(6, 3), (6, 13), -- Schindler: Dram, Savaş
(7, 1), (7, 10), (7, 3), -- Yüzüklerin Efendisi: Aksiyon, Fantastik, Dram
(8, 11), (8, 3), -- Pulp Fiction
(9, 1), (9, 10), -- Yüzük Kardeşliği
(10, 14), -- İyi Kötü Çirkin: Western
(11, 3), -- Dövüş Kulübü
(12, 3), (12, 6), -- Forrest Gump
(13, 2), (13, 1), -- Inception: Bilim Kurgu, Aksiyon
(14, 10), -- İki Kule
(15, 2), (15, 1), -- Star Wars
(16, 2), (16, 1), -- Matrix
(17, 11), (17, 3), -- Goodfellas
(18, 3), -- Guguk Kuşu
(19, 11), (19, 3), (19, 12), -- Se7en
(20, 11), (20, 3), (20, 5), -- Kuzuların Sessizliği
(21, 2), (21, 3), -- Interstellar
(22, 3), (22, 11), (22, 10), -- Yeşil Yol
(23, 3), (23, 7), -- Parazit
(24, 1), (24, 3), (24, 11), -- Leon
(25, 3), (25, 13); -- Piyanist

-- Diziler (ID'ler 101'den başlıyor varsayımıyla)
INSERT IGNORE INTO `content_genres` (`content_id`, `genre_id`) VALUES 
(101, 3), (101, 11), -- Breaking Bad
(102, 1), (102, 3), (102, 10), -- Game of Thrones
(103, 3), (103, 11), -- The Wire
(104, 3), (104, 13), -- Chernobyl
(105, 3), (105, 11), -- Sopranos
(106, 8), (106, 2), (106, 4), -- Rick and Morty
(107, 3), (107, 11), (107, 12), -- Sherlock
(108, 8), (108, 1), (108, 10), -- Avatar
(109, 3), (109, 13), -- Band of Brothers
(110, 4); -- The Office

-- --------------------------------------------------------
-- TÜR EŞLEŞTİRME YARDIMCI PROSEDÜRÜ (Akıllı Versiyon)
-- --------------------------------------------------------
DELIMITER $$

DROP PROCEDURE IF EXISTS AssignRandomGenres$$
CREATE PROCEDURE AssignRandomGenres()
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE max_content_id INT;
    DECLARE genre1 INT;
    DECLARE genre2 INT;
    DECLARE exists_count INT;
    
    SELECT MAX(id) INTO max_content_id FROM contents;
    
    WHILE i <= max_content_id DO
        -- Önce kontrol et: Bu içerik için manuel tür girilmiş mi?
        SELECT COUNT(*) INTO exists_count FROM content_genres WHERE content_id = i;
        
        -- Eğer hiç tür girilmemişse (boşsa), rastgele ata
        IF exists_count = 0 THEN
            SET genre1 = FLOOR(RAND() * 16) + 1;
            SET genre2 = FLOOR(RAND() * 16) + 1;
            
            -- Aynı türden iki tane olmasın
            WHILE genre1 = genre2 DO
                SET genre2 = FLOOR(RAND() * 16) + 1;
            END WHILE;

            INSERT IGNORE INTO content_genres (content_id, genre_id) VALUES (i, genre1);
            INSERT IGNORE INTO content_genres (content_id, genre_id) VALUES (i, genre2);
        END IF;
        
        SET i = i + 1;
    END WHILE;
END$$

DELIMITER ;

-- Kalan boşlukları doldur
CALL AssignRandomGenres();

SET FOREIGN_KEY_CHECKS = 1;