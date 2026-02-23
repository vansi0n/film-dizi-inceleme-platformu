<?php
// ---- SAYFALAMA LOGIĞI ----
// Toplam sayfa sayısını belirle (kullanıcı 5 istedi)
$toplam_sayfa = 5;

// Mevcut sayfayı URL'den al (GET metodu ile)
// Eğer 'sayfa' parametresi yoksa veya boşsa, varsayılan olarak 1. sayfa
$sayfa = isset($_GET['sayfa']) ? (int)$_GET['sayfa'] : 1;

// Geçersiz sayfa numaralarına karşı koruma
if ($sayfa < 1) {
    $sayfa = 1;
}
if ($sayfa > $toplam_sayfa) {
    $sayfa = $toplam_sayfa;
}

// "Önceki" ve "Sonraki" sayfa numaralarını hesapla
$onceki_sayfa = ($sayfa > 1) ? $sayfa - 1 : 1;
$sonraki_sayfa = ($sayfa < $toplam_sayfa) ? $sayfa + 1 : $toplam_sayfa;
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CineLog - Diziler (Sayfa <?php echo $sayfa; ?>)</title> <!-- İSİM DEĞİŞTİ -->
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="fontawesome/css/all.min.css">
    <link rel="stylesheet" href="css/templatemo-style.css">
<!--
    
TemplateMo 556 Catalog-Z

https://templatemo.com/tm-556-catalog-z

-->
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
            <a class="navbar-brand" href="index.php">
                <i class="fas fa-film mr-2"></i>
                CineLog <!-- İSİM DEĞİŞTİ -->
            </a>
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
                <i class="fas fa-bars"></i>
            </button>
            <div class="collapse navbar-collapse" id="navbarSupportedContent">
            <ul class="navbar-nav ml-auto mb-2 mb-lg-0">
                <li class="nav-item">
                    <a class="nav-link nav-link-1" href="index.php">Filmler</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link nav-link-2 active" aria-current="page" href="videos.php">Diziler</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link nav-link-3" href="turler.php">Türler</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link nav-link-4" href="about.php">About</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link nav-link-5" href="contact.php">Contact</a>
                </li>
            </ul>
            </div>
        </div>
    </nav>

    <!-- Orijinal videolu başlık yerine filmlerdeki gibi sabit resimli başlık -->
    <div class="tm-hero d-flex justify-content-center align-items-center" data-parallax="scroll" data-image-src="img/hero.jpg">
        <form class="d-flex tm-search-form">
            <input class="form-control tm-search-input" type="search" placeholder="Dizi Ara..." aria-label="Search">
            <button class="btn btn-outline-success tm-search-btn" type="submit">
                <i class="fas fa-search"></i>
            </button>
        </form>
    </div>

    <div class="container-fluid tm-container-content tm-mt-60">
        <div class="row mb-4">
            <h2 class="col-6 tm-text-primary">
                <!-- Başlık güncellendi -->
                En Beğenilen Diziler - Sayfa <?php echo $sayfa; ?>
            </h2>
            <div class="col-6 d-flex justify-content-end align-items-center">
                <form action="" class="tm-text-primary">
                    <!-- Sayfa numarası ve toplam sayfa dinamik hale getirildi -->
                    Sayfa <input type="text" value="<?php echo $sayfa; ?>" size="1" class="tm-input-paging tm-text-primary"> / <?php echo $toplam_sayfa; ?>
                </form>
            </div>
        </div>
        <div class="row tm-mb-90 tm-gallery">
            <!-- 
                GERÇEK BİR UYGULAMADA BURASI DEĞİŞİR
                Normalde burada veritabanından sadece o sayfaya ait diziler çekilir.
                Örn: "SELECT * FROM diziler LIMIT 16 OFFSET (sayfa_numarasi - 1) * 16"
                Şimdilik, hangi sayfada olursak olalım aynı 16 diziyi gösteriyoruz.
                Logic'in çalıştığını başlıktan ve sayfalama çubuğundan anlayabilirsiniz.
            -->
            <div class="col-xl-3 col-lg-4 col-md-6 col-sm-6 col-12 mb-5">
                <figure class="effect-ming tm-video-item">
                    <img src="img/img-01.jpg" alt="Breaking Bad" class="img-fluid">
                    <figcaption class="d-flex align-items-center justify-content-center">
                        <h2>Breaking Bad</h2>
                        <a href="video-detail.php?dizi=breaking-bad">Detaylar</a>
                    </figcaption>                    
                </figure>
                <div class="d-flex justify-content-between tm-text-gray">
                    <span>2008-2013</span>
                    <span>IMDb Puanı: 9.5</span>
                </div>
            </div>
            <div class="col-xl-3 col-lg-4 col-md-6 col-sm-6 col-12 mb-5">
                <figure class="effect-ming tm-video-item">
                    <img src="img/img-02.jpg" alt="Planet Earth II" class="img-fluid">
                    <figcaption class="d-flex align-items-center justify-content-center">
                        <h2>Planet Earth II</h2>
                        <a href="video-detail.php?dizi=planet-earth-2">Detaylar</a>
                    </figcaption>                    
                </figure>
                <div class="d-flex justify-content-between tm-text-gray">
                    <span>2016</span>
                    <span>IMDb Puanı: 9.5</span>
                </div>
            </div>
            <div class="col-xl-3 col-lg-4 col-md-6 col-sm-6 col-12 mb-5">
                <figure class="effect-ming tm-video-item">
                    <img src="img/img-03.jpg" alt="Band of Brothers" class="img-fluid">
                    <figcaption class="d-flex align-items-center justify-content-center">
                        <h2>Band of Brothers</h2>
                        <a href="video-detail.php?dizi=band-of-brothers">Detaylar</a>
                    </figcaption>                    
                </figure>
                <div class="d-flex justify-content-between tm-text-gray">
                    <span>2001</span>
                    <span>IMDb Puanı: 9.4</span>
                </div>
            </div>
            <div class="col-xl-3 col-lg-4 col-md-6 col-sm-6 col-12 mb-5">
                <figure class="effect-ming tm-video-item">
                    <img src="img/img-04.jpg" alt="Chernobyl" class="img-fluid">
                    <figcaption class="d-flex align-items-center justify-content-center">
                        <h2>Chernobyl</h2>
                        <a href="video-detail.php?dizi=chernobyl">Detaylar</a>
                    </figcaption>                    
                </figure>
                <div class="d-flex justify-content-between tm-text-gray">
                    <span>2019</span>
                    <span>IMDb Puanı: 9.3</span>
                </div>
            </div>
            <div class="col-xl-3 col-lg-4 col-md-6 col-sm-6 col-12 mb-5">
                <figure class="effect-ming tm-video-item">
                    <img src="img/img-05.jpg" alt="The Wire" class="img-fluid">
                    <figcaption class="d-flex align-items-center justify-content-center">
                        <h2>The Wire</h2>
                        <a href="video-detail.php?dizi=the-wire">Detaylar</a>
                    </figcaption>                    
                </figure>
                <div class="d-flex justify-content-between tm-text-gray">
                    <span>2002-2008</span>
                    <span>IMDb Puanı: 9.3</span>
                </div>
            </div>
            <div class="col-xl-3 col-lg-4 col-md-6 col-sm-6 col-12 mb-5">
                <figure class="effect-ming tm-video-item">
                    <img src="img/img-06.jpg" alt="Game of Thrones" class="img-fluid">
                    <figcaption class="d-flex align-items-center justify-content-center">
                        <h2>Game of Thrones</h2>
                        <a href="video-detail.php?dizi=game-of-thrones">Detaylar</a>
                    </figcaption>                    
                </figure>
                <div class="d-flex justify-content-between tm-text-gray">
                    <span>2011-2019</span>
                    <span>IMDb Puanı: 9.2</span>
                </div>
            </div>
            <div class="col-xl-3 col-lg-4 col-md-6 col-sm-6 col-12 mb-5">
                <figure class="effect-ming tm-video-item">
                    <img src="img/img-07.jpg" alt="The Sopranos" class="img-fluid">
                    <figcaption class="d-flex align-items-center justify-content-center">
                        <h2>The Sopranos</h2>
                        <a href="video-detail.php?dizi=the-sopranos">Detaylar</a>
                    </figcaption>                    
                </figure>
                <div class="d-flex justify-content-between tm-text-gray">
                    <span>1999-2007</span>
                    <span>IMDb Puanı: 9.2</span>
                </div>
            </div>
            <div class="col-xl-3 col-lg-4 col-md-6 col-sm-6 col-12 mb-5">
                <figure class="effect-ming tm-video-item">
                    <img src="img/img-08.jpg" alt="Rick and Morty" class="img-fluid">
                    <figcaption class="d-flex align-items-center justify-content-center">
                        <h2>Rick and Morty</h2>
                        <a href="video-detail.php?dizi=rick-and-morty">Detaylar</a>
                    </figcaption>                    
                </figure>
                <div class="d-flex justify-content-between tm-text-gray">
                    <span>2013-</span>
                    <span>IMDb Puanı: 9.1</span>
                </div>
            </div>
            <div class="col-xl-3 col-lg-4 col-md-6 col-sm-6 col-12 mb-5">
                <figure class="effect-ming tm-video-item">
                    <img src="img/img-09.jpg" alt="Sherlock" class="img-fluid">
                    <figcaption class="d-flex align-items-center justify-content-center">
                        <h2>Sherlock</h2>
                        <a href="video-detail.php?dizi=sherlock">Detaylar</a>
                    </figcaption>                    
                </figure>
                <div class="d-flex justify-content-between tm-text-gray">
                    <span>2010-2017</span>
                    <span>IMDb Puanı: 9.1</span>
                </div>
            </div>
            <div class="col-xl-3 col-lg-4 col-md-6 col-sm-6 col-12 mb-5">
                <figure class="effect-ming tm-video-item">
                    <img src="img/img-10.jpg" alt="Friends" class="img-fluid">
                    <figcaption class="d-flex align-items-center justify-content-center">
                        <h2>Friends</h2>
                        <a href="video-detail.php?dizi=friends">Detaylar</a>
                    </figcaption>                    
                </figure>
                <div class="d-flex justify-content-between tm-text-gray">
                    <span>1994-2004</span>
                    <span>IMDb Puanı: 8.9</span>
                </div>
            </div>
            <div class="col-xl-3 col-lg-4 col-md-6 col-sm-6 col-12 mb-5">
                <figure class="effect-ming tm-video-item">
                    <img src="img/img-11.jpg" alt="Peaky Blinders" class="img-fluid">
                    <figcaption class="d-flex align-items-center justify-content-center">
                        <h2>Peaky Blinders</h2>
                        <a href="video-detail.php?dizi=peaky-blinders">Detaylar</a>
                    </figcaption>                    
                </figure>
                <div class="d-flex justify-content-between tm-text-gray">
                    <span>2013-2022</span>
                    <span>IMDb Puanı: 8.8</span>
                </div>
            </div>
            <div class="col-xl-3 col-lg-4 col-md-6 col-sm-6 col-12 mb-5">
                <figure class="effect-ming tm-video-item">
                    <img src="img/img-12.jpg" alt="Black Mirror" class="img-fluid">
                    <figcaption class="d-flex align-items-center justify-content-center">
                        <h2>Black Mirror</h2>
                        <a href="video-detail.php?dizi=black-mirror">Detaylar</a>
                    </figcaption>                    
                </figure>
                <div class="d-flex justify-content-between tm-text-gray">
                    <span>2011-</span>
                    <span>IMDb Puanı: 8.7</span>
                </div>
            </div>
            <div class="col-xl-3 col-lg-4 col-md-6 col-sm-6 col-12 mb-5">
                <figure class="effect-ming tm-video-item">
                    <img src="img/img-13.jpg" alt="Stranger Things" class="img-fluid">
                    <figcaption class="d-flex align-items-center justify-content-center">
                        <h2>Stranger Things</h2>
                        <a href="video-detail.php?dizi=stranger-things">Detaylar</a>
                    </figcaption>                    
                </figure>
                <div class="d-flex justify-content-between tm-text-gray">
                    <span>2016-</span>
                    <span>IMDb Puanı: 8.7</span>
                </div>
            </div>
            <div class="col-xl-3 col-lg-4 col-md-6 col-sm-6 col-12 mb-5">
                <figure class="effect-ming tm-video-item">
                    <img src="img/img-14.jpg" alt="Dark" class="img-fluid">
                    <figcaption class="d-flex align-items-center justify-content-center">
                        <h2>Dark</h2>
                        <a href="video-detail.php?dizi=dark">Detaylar</a>
                    </figcaption>                    
                </figure>
                <div class="d-flex justify-content-between tm-text-gray">
                    <span>2017-2020</span>
                    <span>IMDb Puanı: 8.7</span>
                </div>
            </div>
            <div class="col-xl-3 col-lg-4 col-md-6 col-sm-6 col-12 mb-5">
                <figure class="effect-ming tm-video-item">
                    <img src="img/img-15.jpg" alt="The Crown" class="img-fluid">
                    <figcaption class="d-flex align-items-center justify-content-center">
                        <h2>The Crown</h2>
                        <a href="video-detail.php?dizi=the-crown">Detaylar</a>
                    </figcaption>                    
                </figure>
                <div class="d-flex justify-content-between tm-text-gray">
                    <span>2016-2023</span>
                    <span>IMDb Puanı: 8.7</span>
                </div>
            </div>
            <div class="col-xl-3 col-lg-4 col-md-6 col-sm-6 col-12 mb-5">
                <figure class="effect-ming tm-video-item">
                    <img src="img/img-16.jpg" alt="The Mandalorian" class="img-fluid">
                    <figcaption class="d-flex align-items-center justify-content-center">
                        <h2>The Mandalorian</h2>
                        <a href="video-detail.php?dizi=the-mandalorian">Detaylar</a>
                    </figcaption>                    
                </figure>
                <div class="d-flex justify-content-between tm-text-gray">
                    <span>2019-</span>
                    <span>IMDb Puanı: 8.7</span>
                </div>
            </div>         
        </div> <!-- row -->
        
        <!-- SAYFALAMA BÖLÜMÜ GÜNCELLENDİ -->
        <div class="row tm-mb-90">
            <div class="col-12 d-flex justify-content-between align-items-center tm-paging-col">
                
                <!-- Önceki Butonu: 1. sayfadaysa devre dışı bırak -->
                <a href="<?php echo ($sayfa > 1) ? 'videos.php?sayfa=' . $onceki_sayfa : 'javascript:void(0);'; ?>" 
                   class="btn btn-primary tm-btn-prev mb-2 <?php echo ($sayfa == 1) ? 'disabled' : ''; ?>">Önceki</a>
                
                <div class="tm-paging d-flex">
                    <?php
                    // Sayfa numaralarını döngü ile oluştur
                    for ($i = 1; $i <= $toplam_sayfa; $i++):
                    ?>
                        <a href="videos.php?sayfa=<?php echo $i; ?>" 
                           class="<?php echo ($i == $sayfa) ? 'active' : ''; ?> tm-paging-link"><?php echo $i; ?></a>
                    <?php
                    endfor;
                    ?>
                </div>
                
                <!-- Sonraki Butonu: Son sayfadaysa devre dışı bırak -->
                <a href="<?php echo ($sayfa < $toplam_sayfa) ? 'videos.php?sayfa=' . $sonraki_sayfa : 'javascript:void(0);'; ?>" 
                   class="btn btn-primary tm-btn-next <?php echo ($sayfa == $toplam_sayfa) ? 'disabled' : ''; ?>">Sonraki Sayfa</a>
            </div>            
        </div>
        <!-- SAYFALAMA BÖLÜMÜ BİTİŞ -->

    </div> <!-- container-fluid, tm-container-content -->

    <footer class="tm-bg-gray pt-5 pb-3 tm-text-gray tm-footer">
        <div class="container-fluid tm-container-small">
            <div class="row">
                <div class="col-lg-6 col-md-12 col-12 px-5 mb-5">
                    <h3 class="tm-text-primary mb-4 tm-footer-title">About CineLog</h3> <!-- İSİM DEĞİŞTİ -->
                    <p>CineLog is free Bootstrap 5 Alpha 2 HTML Template for video and photo websites. You can freely use this TemplateMo layout for a front-end integration with any kind of CMS website.</p> <!-- İSİM DEĞİŞTİ -->
                </div>
                <div class="col-lg-3 col-md-6 col-sm-6 col-12 px-5 mb-5">
                    <h3 class="tm-text-primary mb-4 tm-footer-title">Our Links</h3>
                    <ul class="tm-footer-links pl-0">
                        <li><a href="#">Advertise</a></li>
                        <li><a href="#">Support</a></li>
                        <li><a href="#">Our Company</a></li>
                        <li><a href="#">Contact</a></li>
                    </ul>
                </div>
                <div class="col-lg-3 col-md-6 col-sm-6 col-12 px-5 mb-5">
                    <ul class="tm-social-links d-flex justify-content-end pl-0 mb-5">
                        <li class="mb-2"><a href="https://facebook.com"><i class="fab fa-facebook"></i></a></li>
                        <li class="mb-2"><a href="https://twitter.com"><i class="fab fa-twitter"></i></a></li>
                        <li class="mb-2"><a href="https://instagram.com"><i class="fab fa-instagram"></i></a></li>
                        <li class="mb-2"><a href="https://pinterest.com"><i class="fab fa-pinterest"></i></a></li>
                    </ul>
                    <a href="#" class="tm-text-gray text-right d-block mb-2">Terms of Use</a>
                    <a href="#" class="tm-text-gray text-right d-block">Privacy Policy</a>
                </div>
            </div>
            <div class="row">
                <div class="col-lg-8 col-md-7 col-12 px-5 mb-3">
                    Copyright 2020 CineLog Company. All rights reserved. <!-- İSİM DEĞİŞTİ -->
                </div>
                <div class="col-lg-4 col-md-5 col-12 px-5 text-right">
                    Designed by <a href="https://templatemo.com" class="tm-text-gray" rel="sponsored" target="_parent">TemplateMo</a>
                </div>
            </div>
        </div>
    </footer>
    
    <!-- jQuery CDN'i eklendi ($ is not defined hatasını düzeltmek için) -->
    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    <script src="js/plugins.js"></script>
    <script>
        $(window).on("load", function() {
            $('body').addClass('loaded');
        });
    </script>
</body>
</html>



</body>
</html>




