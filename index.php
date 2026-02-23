<?php
ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);
require_once 'config.php';

// Determine page title based on filter
$type = isset($_GET['type']) ? $_GET['type'] : null;
if ($type == 'movie') {
    $page_title = "Filmler - CineLog";
    $heading = "Filmler";
} elseif ($type == 'series') {
    $page_title = "Diziler - CineLog";
    $heading = "Diziler";
} else {
    $page_title = "CineLog - Ana Sayfa";
    $heading = "Yeni Eklenenler";
}

include 'header.php';

// Slider için en yüksek puanlı 10 içerik (Sadece ana sayfa için)
$show_slider = !$type;
if ($show_slider) {
    $slider_query = "SELECT * FROM contents ORDER BY imdb_score DESC LIMIT 10";
    $slider_result = mysqli_query($conn, $slider_query);
}
?>

<?php if ($show_slider): ?>
<!-- Home Slider (Top Rated) -->
<section class="relative">
    <div class="fotorama" 
         data-width="100%" 
         data-ratio="16/9" 
         data-maxheight="650"
         data-fit="cover" 
         data-autoplay="6000"
         data-arrows="true"
         data-click="false"
         data-swipe="true"
         data-loop="true"
         data-transition="dissolve"
         data-nav="none">
        <?php while($s = mysqli_fetch_assoc($slider_result)): 
            $year = $s['release_date'] ? date('Y', strtotime($s['release_date'])) : 'N/A';
            $type_label = ($s['type'] == 'movie') ? 'FİLM' : 'DİZİ';
            $caption_html = '<div class="text-left">' .
                                '<div class="flex items-center gap-3 mb-2">' .
                                    '<span class="bg-primary text-darker px-2 py-0.5 rounded text-[10px] font-black uppercase">' . $type_label . '</span>' .
                                    '<span class="text-white/80 text-xs font-bold"><i class="fas fa-calendar-alt mr-1"></i>' . $year . '</span>' .
                                    '<span class="text-yellow-500 text-xs font-bold"><i class="fas fa-star mr-1"></i>' . $s['imdb_score'] . '</span>' .
                                '</div>' .
                                '<h2 class="text-2xl md:text-4xl font-black text-white mb-4 uppercase tracking-tighter">' . htmlspecialchars($s['title']) . '</h2>' .
                                '<a href="detail.php?id=' . $s['id'] . '" class="inline-flex items-center gap-2 bg-primary hover:bg-white text-darker px-6 py-2 rounded-full font-bold text-sm transition-all transform hover:scale-105">' .
                                    '<i class="fas fa-play text-xs"></i> Hemen İncele' .
                                '</a>' .
                            '</div>';
        ?>
            <div data-img="<?php echo !empty($s['backdrop_url']) ? $s['backdrop_url'] : $s['poster_url']; ?>">
                <div class="hidden fotorama-custom-caption"><?php echo $caption_html; ?></div>
            </div>
        <?php endwhile; ?>
    </div>
</section>

<style>
    .fotorama__caption {
        background: linear-gradient(to top, rgba(0,0,0,0.9) 0%, rgba(0,0,0,0.4) 50%, transparent 100%) !important;
        bottom: 0 !important; left: 0 !important; right: 0 !important;
        padding: 80px 5% 40px !important; width: 100% !important;
    }
    .fotorama__caption__wrap { background: none !important; color: white !important; max-width: 800px; }
    .fotorama__arr { background-color: rgba(0,0,0,0.5); border-radius: 50%; width: 40px; height: 40px; margin-top: -20px; }
    .fotorama__arr:hover { background-color: #00cccc; }
</style>

<script>
$(document).ready(function() {
    $('.fotorama').on('fotorama:show', function (e, fotorama) {
        var customCaption = fotorama.activeFrame.$stageFrame.find('.fotorama-custom-caption').html();
        if(customCaption) { fotorama.activeFrame.caption = customCaption; }
    });
});
</script>
<?php endif; ?>

<div class="container mx-auto px-4 py-12">
    <div class="flex justify-between items-center mb-8">
        <h2 class="text-3xl font-bold border-l-4 border-primary pl-4"><?php echo $heading; ?></h2>
    </div>

    <!-- AJAX Content Grid -->
    <div id="content-grid" class="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-5 xl:grid-cols-6 gap-6">
        <!-- Items will be loaded via AJAX -->
    </div>

    <!-- Load More Button -->
    <div class="text-center mt-10" id="load-more-container">
        <button id="load-more-btn" class="bg-primary/10 hover:bg-primary text-primary hover:text-white px-8 py-3 rounded-full font-bold transition-all transform hover:scale-105 border border-primary/30">
            <i class="fas fa-plus mr-2"></i> Daha Fazla Göster
        </button>
        <div id="loading-spinner" class="hidden">
            <i class="fas fa-spinner fa-spin text-2xl text-primary"></i>
        </div>
    </div>
</div>

<script>
$(document).ready(function() {
    var currentPage = 0;
    var isLoading = false;
    var hasMore = true;
    var contentType = "<?php echo $type ?? ''; ?>";

    function loadContent() {
        if (isLoading || !hasMore) return;
        
        isLoading = true;
        currentPage++;
        $('#loading-spinner').removeClass('hidden');
        $('#load-more-btn').addClass('hidden');

        $.ajax({
            url: 'fetch_content.php',
            data: { page: currentPage, type: contentType },
            dataType: 'json',
            success: function(response) {
                if (response.items && response.items.length > 0) {
                    response.items.forEach(function(item) {
                        var year = item.release_date ? new Date(item.release_date).getFullYear() : 'N/A';
                        var typeLabel = item.type === 'movie' ? 'Film' : 'Dizi';
                        var html = `
                            <a href="detail.php?id=${item.id}" class="group block bg-card rounded-lg overflow-hidden border border-gray-800 hover:border-primary transition-all duration-300 transform hover:-translate-y-2 shadow-lg">
                                <div class="relative poster-aspect overflow-hidden">
                                    <img src="${item.poster_url || 'img/no-poster.jpg'}" alt="${item.title}" class="w-full h-full object-cover transition duration-500 group-hover:scale-110">
                                    <div class="absolute inset-0 bg-gradient-to-t from-black via-transparent to-transparent opacity-0 group-hover:opacity-100 transition duration-300 flex items-end p-4">
                                        <span class="bg-primary text-darker font-bold px-3 py-1 rounded-full text-xs flex items-center gap-1">
                                            <i class="fas fa-play text-[10px]"></i> İzle
                                        </span>
                                    </div>
                                    <div class="absolute top-2 right-2 bg-black/70 backdrop-blur-md px-2 py-1 rounded text-xs font-bold text-primary border border-primary/20">
                                        <i class="fas fa-star text-yellow-500 mr-1"></i> ${parseFloat(item.imdb_score).toFixed(1)}
                                    </div>
                                </div>
                                <div class="p-3">
                                    <h3 class="font-semibold text-sm line-clamp-1 group-hover:text-primary transition">${item.title}</h3>
                                    <p class="text-gray-500 text-xs mt-1">${year} &bull; ${typeLabel}</p>
                                </div>
                            </a>
                        `;
                        $('#content-grid').append(html);
                    });
                }
                
                hasMore = response.has_more;
                if (!hasMore) {
                    $('#load-more-container').html('<p class="text-gray-500 text-sm italic">Tüm içerikler yüklendi.</p>');
                }
            },
            complete: function() {
                isLoading = false;
                $('#loading-spinner').addClass('hidden');
                if (hasMore) {
                    $('#load-more-btn').removeClass('hidden');
                }
            }
        });
    }

    // Initial load
    loadContent();

    // Load more on button click
    $('#load-more-btn').on('click', function() {
        loadContent();
    });
});
</script>

<?php include 'footer.php'; ?>
