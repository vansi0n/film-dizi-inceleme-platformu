<?php
// ---- YORUM FORMU İŞLEME ----
// Bu bölüm, form gönderildiğinde çalışır.
// Gerçek bir uygulamada, bu veriler bir veritabanına kaydedilmelidir.

$yorum_mesaji = ""; // Başlangıçta mesaj boş
$name = ""; // Sticky form için isim
$film_slug = $_GET['film'] ?? 'film-adi-yok'; // URL'den film adını al

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Form verilerini al (Güvenlik için basit temizleme)
    $name = htmlspecialchars($_POST['comment_name']);
    $message = htmlspecialchars($_POST['comment_message']);
    $puan = htmlspecialchars($_POST['puan']); // Puanı al
    // Hangi film için yorum yapıldığını al
    $comment_film_slug = htmlspecialchars($_POST['film_slug']); 

    // Basit doğrulama
    if (!empty($name) && !empty($message) && !empty($puan)) {
        // ---- VERİTABANI KAYIT NOKTASI ----
        // Normalde burada veritabanına kayıt kodu olurdu:
        // ornek_veritabani_kaydet($comment_film_slug, $name, $message, $puan);
        
        // Simülasyon: Başarı mesajı ayarla
        $yorum_mesaji = "Teşekkürler, $name! Yorumunuz ('$message') ve puanınız (10 üzerinden $puan) '$comment_film_slug' filmi için başarıyla gönderildi (Ancak henüz veritabanına kaydedilmiyor).";
        
        // Formu temizle
        $name = ""; // Adı tekrar girmesi için boşaltabilir veya dolu bırakabiliriz. Şimdilik dolu bırakalım.
    } else {
        $yorum_mesaji = "Lütfen isim, puan ve yorum alanlarının tümünü doldurun.";
    }
}

// ---- FİLM BİLGİLERİNİ ALMA ----
// URL'den gelen 'film' parametresine göre bilgileri seç
// Bu da normalde veritabanından çekilir. Şimdilik bir dizi (array) ile simüle ediyoruz.

$filmler_db = [
    'esaretin-bedeli' => ['ad' => 'Esaretin Bedeli', 'img' => 'img/img-03-big.jpg', 'yil' => 1994, 'puan' => 9.3],
    'baba' => ['ad' => 'Baba', 'img' => 'img/img-04-big.jpg', 'yil' => 1972, 'puan' => 9.2],
    'kara-sovalye' => ['ad' => 'Kara Şövalye', 'img' => 'img/img-05-big.jpg', 'yil' => 2008, 'puan' => 9.0],
    '12-ofkeli-adam' => ['ad' => '12 Öfkeli Adam', 'img' => 'img/img-06-big.jpg', 'yil' => 1957, 'puan' => 9.0],
    'schindlerin-listesi' => ['ad' => 'Schindler\'in Listesi', 'img' => 'img/img-01-big.jpg', 'yil' => 1993, 'puan' => 9.0],
    'kralin-donusu' => ['ad' => 'Yüzüklerin Efendisi: Kralın Dönüşü', 'img' => 'img/img-02-big.jpg', 'yil' => 2003, 'puan' => 9.0],
    'ucuz-roman' => ['ad' => 'Ucuz Roman', 'img' => 'img/img-07-big.jpg', 'yil' => 1994, 'puan' => 8.9],
    'iyi-kotu-cirkin' => ['ad' => 'İyi, Kötü ve Çirkin', 'img' => 'img/img-08-big.jpg', 'yil' => 1966, 'puan' => 8.8],
    'forrest-gump' => ['ad' => 'Forrest Gump', 'img' => 'img/img-09-big.jpg', 'yil' => 1994, 'puan' => 8.8],
    'dovus-kulubu' => ['ad' => 'Dövüş Kulübü', 'img' => 'img/img-10-big.jpg', 'yil' => 1999, 'puan' => 8.8],
    'baslangic' => ['ad' => 'Başlangıç', 'img' => 'img/img-11-big.jpg', 'yil' => 2010, 'puan' => 8.8],
    'matrix' => ['ad' => 'Matrix', 'img' => 'img/img-12-big.jpg', 'yil' => 1999, 'puan' => 8.7],
    'yedi' => ['ad' => 'Yedi', 'img' => 'img/img-13-big.jpg', 'yil' => 1995, 'puan' => 8.6],
    'kuzularin-sessizligi' => ['ad' => 'Kuzuların Sessizliği', 'img' => 'img/img-14-big.jpg', 'yil' => 1991, 'puan' => 8.6],
    'yildizlararasi' => ['ad' => 'Yıldızlararası', 'img' => 'img/img-15-big.jpg', 'yil' => 2014, 'puan' => 8.7],
    'parazit' => ['ad' => 'Parazit', 'img' => 'img/img-16-big.jpg', 'yil' => 2019, 'puan' => 8.5],
    'film-adi-yok' => ['ad' => 'Film Bulunamadı', 'img' => 'img/img-01-big.jpg', 'yil' => '??', 'puan' => '??']
];

// URL'den gelen slug'a göre doğru filmi seç
$film = $filmler_db[$film_slug] ?? $filmler_db['film-adi-yok'];

?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!-- Başlık dinamik olarak ayarlandı -->
    <title>CineLog - <?php echo htmlspecialchars($film['ad']); ?></title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="fontawesome/css/all.min.css">
    <link rel="stylesheet" href="css/templatemo-style.css">
</head>
<body>
    <!-- Page Loader -->
    <div id="loader-wrapper">
        <div id="loader"></div>
        <div class="loader-section section-left"></div>
        <div class="loader-section section-right"></div>
    </div>
    <nav class="navbar navbar-expand-lg">
        <div class="container-fluid">
            <a class="navbar-brand" href="index.php"> <!-- .php olarak güncellendi -->
                <i class="fas fa-film mr-2"></i>
                CineLog
            </a>
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
                <i class="fas fa-bars"></i>
            </button>
            <div class="collapse navbar-collapse" id="navbarSupportedContent">
            <ul class="navbar-nav ml-auto mb-2 mb-lg-0">
                <li class="nav-item">
                    <!-- Bu bir "photo" detay sayfası olduğu için Filmler'u aktif yaptık -->
                    <a class="nav-link nav-link-1 active" aria-current="page" href="index.php">Filmler</a> <!-- .php olarak güncellendi -->
                </li>
                <li class="nav-item">
                    <a class="nav-link nav-link-2" href="videos.php">Diziler</a> <!-- .php olarak güncellendi -->
                </li>
                <li class="nav-item">
                    <a class="nav-link nav-link-3" href="turler.php">Türler</a> <!-- .php olarak güncellendi -->
                </li>
                <li class="nav-item">
                    <a class="nav-link nav-link-4" href="about.php">About</a> <!-- .php olarak güncellendi -->
                </li>
                <li class="nav-item">
                    <a class="nav-link nav-link-5" href="contact.php">Contact</a> <!-- .php olarak güncellendi -->
                </li>
            </ul>
            </div>
        </div>
    </nav>

    <div class="tm-hero d-flex justify-content-center align-items-center" data-parallax="scroll" data-image-src="img/hero.jpg">
        <form class="d-flex tm-search-form">
            <input class="form-control tm-search-input" type="search" placeholder="Search" aria-label="Search">
            <button class="btn btn-outline-success tm-search-btn" type="submit">
                <i class="fas fa-search"></i>
            </button>
        </form>
    </div>

    <div class="container-fluid tm-container-content tm-mt-60">
        <div class="row mb-4">
            <!-- Film adı dinamik olarak eklendi -->
            <h2 class="col-12 tm-text-primary"><?php echo htmlspecialchars($film['ad']); ?></h2>
        </div>
        <div class="row tm-mb-90">            
            <div class="col-xl-8 col-lg-7 col-md-6 col-sm-12">
                <!-- Film resmi dinamik olarak eklendi -->
                <img src="<?php echo htmlspecialchars($film['img']); ?>" alt="<?php echo htmlspecialchars($film['ad']); ?>" class="img-fluid">
            </div>
            <div class="col-xl-4 col-lg-5 col-md-6 col-sm-12">
                <div class="tm-bg-gray tm-video-details">
                    <p class="mb-4">
                        Bu film hakkında kısa bir açıklama buraya gelecek. Açıklama metni de veritabanından çekilebilir.
                    </p>
                    <!-- "İndir/Satın Al" butonu kaldırıldı -->
                    <div class="mb-4 d-flex flex-wrap">
                        <div class="mr-4 mb-2">
                            <!-- Film puanı dinamik olarak eklendi -->
                            <span class="tm-text-gray-dark">IMDb Puanı: </span><span class="tm-text-primary"><?php echo htmlspecialchars($film['puan']); ?></span>
                        </div>
                        <div class="mr-4 mb-2">
                             <!-- Film yılı dinamik olarak eklendi -->
                            <span class="tm-text-gray-dark">Çıkış Yılı: </span><span class="tm-text-primary"><?php echo htmlspecialchars($film['yil']); ?></span>
                        </div>
                    </div>
                    <div class="mb-4">
                        <h3 class="tm-text-gray-dark mb-3">Etiketler</h3>
                        <!-- Etiketler de dinamik olabilir -->
                        <a href="#" class="tm-text-primary mr-4 mb-2 d-inline-block">Dram</a>
                        <a href="#" class="tm-text-primary mr-4 mb-2 d-inline-block">Suç</a>
                    </div>
                </div>
            </div>
        </div>

        <!-- YORUM BÖLÜMÜ BAŞLANGIÇ -->
        <div class="row mb-4">
            <h2 class="col-12 tm-text-primary">
                Yorumlar
            </h2>
        </div>
        <div class="row tm-mb-74">
            <div class="col-12">
                
                <!-- Örnek Yorum 1 (Normalde veritabanından döngü ile gelir) -->
                <div class="tm-bg-gray p-4 mb-3">
                    <h5 class="tm-text-primary mb-2">Ahmet Yılmaz</h5>
                    <p class="mb-2"><strong>Tarih:</strong> 25 Ekim 2025</p>
                    <p>
                        Bu film bir başyapıt! Kesinlikle izlenmesi gereken filmler listemde ilk sırada. Oyunculuklar harika.
                    </p>
                </div>

                <!-- Örnek Yorum 2 -->
                <div class="tm-bg-gray p-4 mb-3">
                    <h5 class="tm-text-primary mb-2">Elif Kaya</h5>
                    <p class="mb-2"><strong>Tarih:</strong> 24 Ekim 2025</p>
                    <p>
                        Filmi çok beğendim, sonu çok etkileyiciydi. Müzikler de bir harikaydı.
                    </p>
                </div>

                <!-- YENİ YORUM FORMU -->
                <div class="row mt-5">
                    <div class="col-12">
                        <h3 class="tm-text-primary mb-4">Yorumunuzu Paylaşın</h3>

                        <!-- Yorum Gönderme Formu -->
                        <form id="comment-form" action="photo-detail.php?film=<?php echo $film_slug; ?>" method="POST" class="tm-contact-form">
                            
                            <!-- Başarı veya Hata Mesajı -->
                            <?php if (!empty($yorum_mesaji)): ?>
                                <div class="alert alert-info mb-3">
                                    <?php echo $yorum_mesaji; ?>
                                </div>
                            <?php endif; ?>

                            <!-- YENİ EKLENEN PUANLAMA ALANI -->
                            <div class="form-group">
                                <label for="puan" class="tm-text-primary h5">Puanınız (10 üzerinden):</label>
                                <select class="form-control rounded-0" id="puan" name="puan" required>
                                    <option value="">Seçin...</option>
                                    <option value="10">10 - Mükemmel</option>
                                    <option value="9">9 - Çok İyi</option>
                                    <option value="8">8 - İyi</option>
                                    <option value="7">7 - Ortalama Üstü</option>
                                    <option value="6">6 - Ortalama</option>
                                    <option value="5">5 - İdare Eder</option>
                                    <option value="4">4 - Zayıf</option>
                                    <option value="3">3 - Kötü</option>
                                    <option value="2">2 - Çok Kötü</option>
                                    <option value="1">1 - Berbat</option>
                                </select>
                            </div>

                            <div class="form-group">
                                <input type="text" name="comment_name" class="form-control rounded-0" placeholder="İsminiz" value="<?php echo htmlspecialchars($name); ?>" required />
                            </div>
                            
                            <div class="form-group">
                                <textarea rows="8" name="comment_message" class="form-control rounded-0" placeholder="Yorumunuz" required=></textarea>
                            </div>

                            <!-- Hangi film olduğunu gizli olarak gönder -->
                            <input type="hidden" name="film_slug" value="<?php echo htmlspecialchars($film_slug); ?>">

                            <div class="form-group tm-text-right">
                                <button type="submit" class="btn btn-primary">Yorumu Gönder</button>
                            </div>
                        </form>
                    </div>
                </div>

            </div>
        </div>
        <!-- YORUM BÖLÜMÜ BİTİŞ -->

        <!-- İlgili Filmler Kısmı -->
        <div class="row mb-4">
            <h2 class="col-12 tm-text-primary">
                İlgili Diğer Filmler
            </h2>
        </div>
        <div class="row mb-3 tm-gallery">
            <!-- ... ilgili filmler buraya eklenebilir ... -->
        </div> 
    </div> <!-- container-fluid, tm-container-content -->

    <footer class="tm-bg-gray pt-5 pb-3 tm-text-gray tm-footer">
        <!-- ... footer içeriği ... -->
    </footer>
    
    <!-- jQuery CDN'i ($ is not defined hatasını düzeltmek için) -->
    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    <script src="js/plugins.js"></script>
    <script>
        $(window).on("load", function() {
            $('body').addClass('loaded');
        });
    </script>
</body>
</html>





