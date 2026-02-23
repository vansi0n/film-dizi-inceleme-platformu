<?php
require_once 'config.php';

$q = isset($_GET['q']) ? mysqli_real_escape_string($conn, $_GET['q']) : '';

if (strlen($q) < 2) {
    exit;
}

$query = "SELECT DISTINCT c.id, c.title, c.original_title, c.poster_url, c.imdb_score, c.type 
          FROM contents c
          LEFT JOIN content_genres cg ON c.id = cg.content_id
          LEFT JOIN genres g ON cg.genre_id = g.id
          WHERE c.title LIKE '%$q%' 
             OR c.original_title LIKE '%$q%' 
             OR g.name LIKE '%$q%'
          LIMIT 8";
$result = mysqli_query($conn, $query);

if (mysqli_num_rows($result) > 0) {
    while ($row = mysqli_fetch_assoc($result)) {
        $type_label = $row['type'] == 'movie' ? 'Film' : 'Dizi';
        echo '
        <a href="detail.php?id=' . $row['id'] . '" class="flex items-center gap-3 p-3 hover:bg-white/5 transition border-b border-gray-800 last:border-0">
            <div class="w-10 h-14 flex-shrink-0">
                <img src="' . $row['poster_url'] . '" class="w-full h-full object-cover rounded shadow" alt="">
            </div>
            <div class="flex-grow min-w-0">
                <div class="font-bold text-sm text-gray-100 truncate">' . $row['title'] . '</div>
                <div class="text-[10px] text-gray-500 uppercase tracking-wider">' . $type_label . ' &bull; ' . $row['imdb_score'] . '</div>
            </div>
        </a>';
    }
} else {
    echo '<div class="p-4 text-center text-gray-500 text-sm italic">Sonuç bulunamadı...</div>';
}
?>
