<?php
require_once 'config.php';
$page_title = "Proje Raporu - CineLog";
include 'header.php';
?>

<div class="container mx-auto px-4 py-16 max-w-5xl">
    <div class="text-center mb-16">
        <h1 class="text-5xl font-black text-primary mb-4 tracking-tight">PROJE RAPORU</h1>
        <div class="h-1 w-24 bg-primary mx-auto rounded-full"></div>
        <p class="text-gray-400 mt-6 text-xl">CineLog - Film ve Dizi Keşif Platformu</p>
    </div>

    <div class="grid grid-cols-1 md:grid-cols-2 gap-12 mb-16">
        <section class="bg-card p-8 rounded-2xl border border-gray-800 shadow-xl">
            <h2 class="text-2xl font-bold mb-6 flex items-center gap-3">
                <i class="fas fa-align-left text-primary"></i> Proje Özeti
            </h2>
            <p class="text-gray-400 leading-relaxed">
                CineLog, modern bir sinema kataloğu sitesidir. Kullanıcılara en popüler film ve dizileri şık bir arayüzle sunmayı hedefler. Sitede dinamik bir slider, kategori filtreleme, detaylı içerik sayfaları, YouTube fragman entegrasyonu ve kalıcı bir yorum sistemi bulunmaktadır.
            </p>
        </section>

        <section class="bg-card p-8 rounded-2xl border border-gray-800 shadow-xl text-primary">
            <h2 class="text-2xl font-bold mb-6 flex items-center gap-3 text-white">
                <i class="fas fa-microchip text-primary"></i> Teknolojiler
            </h2>
            <div class="flex flex-wrap gap-3">
                <span class="bg-primary/10 border border-primary/20 px-4 py-2 rounded-lg font-bold">PHP 8.x</span>
                <span class="bg-primary/10 border border-primary/20 px-4 py-2 rounded-lg font-bold">MySQL</span>
                <span class="bg-primary/10 border border-primary/20 px-4 py-2 rounded-lg font-bold">JavaScript (ES6+)</span>
                <span class="bg-primary/10 border border-primary/20 px-4 py-2 rounded-lg font-bold">jQuery</span>
                <span class="bg-primary/10 border border-primary/20 px-4 py-2 rounded-lg font-bold">Fotorama.js</span>
                <span class="bg-primary/10 border border-primary/20 px-4 py-2 rounded-lg font-bold">FontAwesome</span>
            </div>
        </section>
    </div>

    <section class="bg-card p-8 rounded-2xl border border-gray-800 shadow-xl mb-16">
        <h2 class="text-2xl font-bold mb-8 flex items-center gap-3">
            <i class="fas fa-database text-primary"></i> Veritabanı (ER) Diyagramı
        </h2>
        <div class="bg-dark rounded-xl p-8 border border-gray-700">
            <div class="flex justify-center">
                <img src="db_diagram.png" alt="Veritabanı ER Diyagramı" class="max-w-full h-auto rounded-lg shadow-lg border border-gray-600">
            </div>
            <div class="mt-8 text-center text-xs text-gray-600">
                <i class="fas fa-info-circle mr-1"></i> Şemada ana tablolar ve önemli ilişkiler gösterilmiştir.
            </div>
        </div>
    </section>

    <section class="bg-card p-8 rounded-2xl border border-gray-800 shadow-xl mb-16">
        <h2 class="text-2xl font-bold mb-6 flex items-center gap-3">
            <i class="fas fa-palette text-primary"></i> Kullanılan Template
        </h2>
        <div class="flex items-center gap-6">
            <div class="flex-1">
                <h3 class="text-xl font-semibold text-white mb-2">Catalog-Z Template</h3>
                <p class="text-gray-400 mb-4">Bu proje, TemplateMo tarafından sunulan ücretsiz "Catalog-Z" template'i referans alınarak geliştirilmiştir.</p>
                <a href="https://templatemo.com/tm-556-catalog-z" target="_blank" rel="noopener noreferrer" class="inline-flex items-center gap-2 bg-primary/10 border border-primary/30 text-primary px-4 py-2 rounded-lg hover:bg-primary/20 transition-colors">
                    <i class="fas fa-external-link-alt"></i>
                    Template Sayfasını Ziyaret Et
                </a>
            </div>
            <div class="hidden md:block">
          <section class="bg-card p-8 rounded-2xl border border-gray-800 shadow-xl mb-16">
        <h2 class="text-2xl font-bold mb-6 flex items-center gap-3">
            <i class="fab fa-youtube text-primary"></i> Site Tanıtım Videosu
        </h2>
        
        <div class="relative w-full overflow-hidden rounded-xl border border-gray-700 shadow-lg" style="padding-top: 56.25%;">
            <iframe 
                class="absolute top-0 left-0 w-full h-full"
                src="https://www.youtube.com/embed/tsppGo99_sg" 
                title="CineLog Tanıtım Videosu" 
                frameborder="0" 
                allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" 
                allowfullscreen>
            </iframe>
        </div>
        
        <div class="mt-4 text-center">
            <p class="text-gray-400 text-sm">
                Videoyu görüntüleyemiyorsanız 
                <a href="https://youtu.be/tsppGo99_sg" target="_blank" class="text-primary hover:underline">buraya tıklayarak</a> 
                YouTube üzerinden izleyebilirsiniz.
            </p>
        </div>
    </section>
                    YouTube'da İzle
                </a>
            </div>
            <div class="hidden md:block">
                <i class="fab fa-youtube text-6xl text-red-500/30"></i>
            </div>
        </div>
    </section>
</div>

<?php include 'footer.php'; ?>
