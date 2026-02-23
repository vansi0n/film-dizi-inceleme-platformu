<?php
require_once 'config.php';
$page_title = "Türlere Göre Keşfet - CineLog";
include 'header.php';

// Fetch all genres for the filter pills
$genres_result = $conn->query("SELECT * FROM genres ORDER BY name ASC");
$genres = [];
while ($g = $genres_result->fetch_assoc()) {
    $genres[] = $g;
}

$search_query = isset($_GET['q']) ? $_GET['q'] : '';
?>

<div class="container mx-auto px-4 py-12">
    <div class="mb-8">
        <h1 class="text-3xl font-bold text-white mb-2">Türlere Göre Keşfet</h1>
        <p class="text-gray-400">Bir veya birden fazla tür seçerek içerikleri filtreleyin.</p>
    </div>

    <!-- Genre Pills -->
    <div class="mb-8 flex flex-wrap gap-2" id="genre-filters">
        <?php foreach ($genres as $genre): ?>
        <button type="button" 
                class="genre-pill px-4 py-2 rounded-full text-sm font-bold border transition-all duration-200
                       bg-card border-gray-700 text-gray-400 hover:border-primary hover:text-primary"
                data-genre-id="<?php echo $genre['id']; ?>"
                data-genre-name="<?php echo htmlspecialchars($genre['name']); ?>">
            <?php echo htmlspecialchars($genre['name']); ?>
        </button>
        <?php endforeach; ?>
        <button type="button" id="clear-filters" 
                class="px-4 py-2 rounded-full text-sm font-bold border border-red-500/30 text-red-400 bg-red-500/10 hover:bg-red-500/20 transition hidden">
            <i class="fas fa-times mr-1"></i> Filtreleri Temizle
        </button>
    </div>

    <div class="bg-card p-6 rounded-2xl border border-gray-800 shadow-2xl overflow-hidden">
        <table id="search-table" class="display responsive nowrap w-full text-sm text-gray-300">
            <thead>
                <tr class="text-primary uppercase tracking-wider border-b border-gray-700">
                    <th class="py-4 px-2">Poster</th>
                    <th class="py-4 px-2 text-left">Başlık</th>
                    <th class="py-4 px-2 text-left">Türler</th>
                    <th class="py-4 px-2">Tip</th>
                    <th class="py-4 px-2">IMDb</th>
                    <th class="py-4 px-2">İşlem</th>
                </tr>
            </thead>
            <tbody>
                <?php
                $sql = "SELECT c.*, GROUP_CONCAT(g.name SEPARATOR ', ') as genre_names,
                               GROUP_CONCAT(g.id SEPARATOR ',') as genre_ids
                        FROM contents c 
                        LEFT JOIN content_genres cg ON c.id = cg.content_id 
                        LEFT JOIN genres g ON cg.genre_id = g.id 
                        GROUP BY c.id";
                $result = $conn->query($sql);
                
                if ($result->num_rows > 0) {
                    while($row = $result->fetch_assoc()) {
                        $type_label = ($row['type'] == 'movie') ? 'Film' : 'Dizi';
                        $type_color = ($row['type'] == 'movie') ? 'bg-blue-500/20 text-blue-400' : 'bg-purple-500/20 text-purple-400';
                        $poster = !empty($row['poster_url']) ? $row['poster_url'] : 'img/no-poster.jpg';
                        ?>
                        <tr class="border-b border-gray-800 hover:bg-white/5 transition" data-genre-ids="<?php echo $row['genre_ids']; ?>">
                            <td class="py-3 px-2 text-center">
                                <img src="<?php echo $poster; ?>" alt="Poster" class="w-12 h-18 object-cover rounded shadow-md border border-gray-700 mx-auto">
                            </td>
                            <td class="py-3 px-2 font-semibold text-white">
                                <div><?php echo htmlspecialchars($row['title']); ?></div>
                                <div class="text-xs text-gray-500"><?php echo htmlspecialchars($row['original_title']); ?></div>
                            </td>
                            <td class="py-3 px-2 text-gray-400">
                                <?php echo htmlspecialchars($row['genre_names']); ?>
                            </td>
                            <td class="py-3 px-2 text-center">
                                <span class="px-2 py-1 rounded-md text-[10px] font-bold uppercase <?php echo $type_color; ?>">
                                    <?php echo $type_label; ?>
                                </span>
                            </td>
                            <td class="py-3 px-2 text-center font-bold text-yellow-500">
                                <i class="fas fa-star text-xs mr-1"></i><?php echo isset($row['imdb_score']) ? number_format($row['imdb_score'], 1) : '0.0'; ?>
                            </td>
                            <td class="py-3 px-2 text-center">
                                <a href="detail.php?id=<?php echo $row['id']; ?>" class="bg-primary/10 hover:bg-primary text-primary hover:text-white px-3 py-1 rounded-full text-xs font-bold transition">
                                    İncele
                                </a>
                            </td>
                        </tr>
                        <?php
                    }
                }
                ?>
            </tbody>
        </table>
    </div>
</div>

<style>
    .genre-pill.active {
        background-color: rgba(0, 204, 204, 0.2);
        border-color: #00cccc;
        color: #00cccc;
    }
    .dataTables_wrapper .dataTables_length select,
    .dataTables_wrapper .dataTables_filter input {
        background-color: #1a1a1a;
        border: 1px solid #333;
        color: #fff;
        border-radius: 8px;
        padding: 4px 12px;
        outline: none;
    }
    .dataTables_wrapper .dataTables_filter input:focus { border-color: #00cccc; }
    .dataTables_wrapper .dataTables_info { color: #666; margin-top: 20px; }
    .dataTables_wrapper .dataTables_paginate .paginate_button {
        color: #fff !important;
        border-radius: 6px !important;
        border: none !important;
    }
    .dataTables_wrapper .dataTables_paginate .paginate_button.current {
        background: #00cccc !important;
        color: #fff !important;
    }
    .dataTables_wrapper .dataTables_paginate .paginate_button:hover { background: #333 !important; }
    table.dataTable.no-footer { border-bottom: 1px solid #333; }
</style>

<script>
$(document).ready(function() {
    var table = $('#search-table').DataTable({
        responsive: true,
        pageLength: 20,
        language: {
            "search": "Tabloda Ara:",
            "lengthMenu": "_MENU_ kayıt göster",
            "zeroRecords": "Eşleşen sonuç bulunamadı.",
            "info": "_TOTAL_ içerikten _START_ - _END_ arası gösteriliyor",
            "infoEmpty": "Kayıt yok",
            "infoFiltered": "(_MAX_ kayıt içerisinden filtrelendi)",
            "paginate": { "first": "İlk", "last": "Son", "next": "Sonraki", "previous": "Önceki" }
        },
        order: [[4, 'desc']]
    });

    var selectedGenres = [];

    // Genre pill click handler
    $('.genre-pill').on('click', function() {
        var genreId = $(this).data('genre-id').toString();
        
        if ($(this).hasClass('active')) {
            $(this).removeClass('active');
            selectedGenres = selectedGenres.filter(g => g !== genreId);
        } else {
            $(this).addClass('active');
            selectedGenres.push(genreId);
        }

        filterTable();
        $('#clear-filters').toggleClass('hidden', selectedGenres.length === 0);
    });

    // Clear all filters
    $('#clear-filters').on('click', function() {
        selectedGenres = [];
        $('.genre-pill').removeClass('active');
        $(this).addClass('hidden');
        filterTable();
    });

    function filterTable() {
        if (selectedGenres.length === 0) {
            // Show all
            $.fn.dataTable.ext.search.pop();
            table.draw();
            return;
        }

        // Custom filter: row must contain ALL selected genres
        $.fn.dataTable.ext.search = [];
        $.fn.dataTable.ext.search.push(function(settings, data, dataIndex) {
            var row = table.row(dataIndex).node();
            var rowGenreIds = $(row).data('genre-ids');
            if (!rowGenreIds) return false;
            
            var rowGenres = rowGenreIds.toString().split(',');
            
            // Check if ALL selected genres are present in this row
            for (var i = 0; i < selectedGenres.length; i++) {
                if (rowGenres.indexOf(selectedGenres[i]) === -1) {
                    return false;
                }
            }
            return true;
        });
        table.draw();
    }

    // If there's a search query from header, apply it
    var initialSearch = "<?php echo addslashes($search_query); ?>";
    if (initialSearch) {
        table.search(initialSearch).draw();
    }
});
</script>

<?php include 'footer.php'; ?>
