<?php
require_once 'config.php';

$page = isset($_GET['page']) ? (int)$_GET['page'] : 1;
$per_page = 18; // 6 columns x 3 rows
$offset = ($page - 1) * $per_page;

$type = isset($_GET['type']) ? mysqli_real_escape_string($conn, $_GET['type']) : null;
$genre_id = isset($_GET['genre']) ? (int)$_GET['genre'] : null;
$search = isset($_GET['s']) ? mysqli_real_escape_string($conn, $_GET['s']) : null;

$where = "WHERE 1=1";
if ($type) $where .= " AND type = '$type'";
if ($search) $where .= " AND (title LIKE '%$search%' OR original_title LIKE '%$search%')";
if ($genre_id) {
    $where .= " AND id IN (SELECT content_id FROM content_genres WHERE genre_id = $genre_id)";
}

// Get total count for "has more" check
$count_query = "SELECT COUNT(*) as total FROM contents $where";
$count_result = mysqli_query($conn, $count_query);
$total = mysqli_fetch_assoc($count_result)['total'];
$has_more = ($offset + $per_page) < $total;

// Fetch items
$content_query = "SELECT * FROM contents $where ORDER BY imdb_score DESC LIMIT $per_page OFFSET $offset";
$content_result = mysqli_query($conn, $content_query);

$items = [];
while ($row = mysqli_fetch_assoc($content_result)) {
    $items[] = $row;
}

// Return JSON for AJAX
header('Content-Type: application/json');
echo json_encode([
    'items' => $items,
    'has_more' => $has_more,
    'page' => $page,
    'total' => $total
]);
?>
