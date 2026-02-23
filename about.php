<?php
require_once 'config.php';
$page_title = "Hakkında - CineLog";
include 'header.php';
?>

<div class="container mx-auto px-4 py-16">
    <div class="max-w-4xl mx-auto bg-card rounded-2xl p-8 border border-gray-800 shadow-2xl">
        <h1 class="text-4xl font-black text-primary mb-8 border-b border-gray-700 pb-4">Hakkında</h1>
        <div class="prose prose-invert max-w-none text-gray-400 leading-loose space-y-6">
            <p class="text-xl text-white">
                CineLog, sinema tutkunları için tasarlanmış modern bir keşif platformudur.
            </p>
            <p>
                Amacımız, kullanıcılara film ve diziler hakkında en güncel bilgileri, fragmanları ve kullanıcı yorumlarını en şık ve hızlı şekilde sunmaktır. Platformumuz tamamen modern web teknolojileri ile geliştirilmiş olup, her cihazda kusursuz bir deneyim sunmayı amaçlar.
            </p>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-8 py-8">
                <div class="bg-dark/50 p-6 rounded-xl border border-gray-700">
                    <h3 class="text-primary font-bold mb-2 flex items-center gap-2">
                        <i class="fas fa-bolt"></i> Hızlı Keşif
                    </h3>
                    <p class="text-sm">Gelişmiş arama ve filtreleme seçenekleri ile aradığınız içeriğe saniyeler içinde ulaşın.</p>
                </div>
                <div class="bg-dark/50 p-6 rounded-xl border border-gray-700">
                    <h3 class="text-primary font-bold mb-2 flex items-center gap-2">
                        <i class="fas fa-comments"></i> Etkileşim
                    </h3>
                    <p class="text-sm">Kullanıcı yorumları ve puanlama sistemi ile topluluğun görüşlerini öğrenin.</p>
                </div>
            </div>
        </div>
    </div>
</div>

<?php include 'footer.php'; ?>
