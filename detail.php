<?php 
require_once 'config.php';

// URL'den ID al
$id = isset($_GET['id']) ? (int)$_GET['id'] : 0;

// Fetch Title Data from DB
$query = "SELECT *, YEAR(release_date) as release_year, imdb_score as rating FROM contents WHERE id = $id";
$result = mysqli_query($conn, $query);
$item = mysqli_fetch_assoc($result);

if (!$item) {
    header("Location: index.php");
    exit;
}

// Fetch Genres
$genres = [];
$g_query = "SELECT g.name FROM genres g JOIN content_genres cg ON g.id = cg.genre_id WHERE cg.content_id = $id";
$g_result = mysqli_query($conn, $g_query);
while($g = mysqli_fetch_assoc($g_result)) {
    $genres[] = $g['name'];
}

// Fetch Cast
$cast = [];
$c_query = "SELECT a.name, a.photo_url, ca.character_name as role FROM actors a JOIN content_cast ca ON a.id = ca.actor_id WHERE ca.content_id = $id";
$c_result = mysqli_query($conn, $c_query);
while($c = mysqli_fetch_assoc($c_result)) {
    $cast[] = [
        'name' => $c['name'],
        'photo' => $c['photo_url'],
        'role' => $c['role']
    ];
}

// Yorum Gönderme İşlemi
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['submit_comment'])) {
    $comment_user = !empty($_POST['comment_user']) ? htmlspecialchars($_POST['comment_user']) : 'Anonim';
    $comment_text = htmlspecialchars($_POST['comment']);
    $comment_rating = (int)$_POST['rating'];
    
    // Not: user_id artık null olabilir, o yüzden hazırlıklı sorgu
    $stmt = mysqli_prepare($conn, "INSERT INTO reviews (content_id, user_name, comment, rating) VALUES (?, ?, ?, ?)");
    mysqli_stmt_bind_param($stmt, "issi", $id, $comment_user, $comment_text, $comment_rating);
    mysqli_stmt_execute($stmt);
    mysqli_stmt_close($stmt);
    
    header("Location: detail.php?id=" . $id);
    exit;
}

// Yorumları Veritabanından Getir
$current_comments = [];
$comments_query = "SELECT user_name as user, comment as text, rating, DATE_FORMAT(created_at, '%Y-%m-%d') as date 
                  FROM reviews WHERE content_id = $id ORDER BY created_at DESC";
$comments_result = mysqli_query($conn, $comments_query);
while($c = mysqli_fetch_assoc($comments_result)) {
    $current_comments[] = $c;
}

$page_title = $item['title'] . " - CineLog";
include 'header.php';
?>

<!-- Hero Detail Section -->
<div class="relative min-h-[500px] flex items-end">
    <div class="absolute inset-0 z-0 bg-black">
        <?php if (!empty($item['backdrop_url'])): ?>
            <img src="<?php echo $item['backdrop_url']; ?>" class="w-full h-full object-cover">
        <?php endif; ?>
        <div class="absolute inset-0 bg-gradient-to-t from-dark via-dark/60 to-transparent"></div>
    </div>
    
    <div class="container mx-auto px-4 z-10 pb-12">
        <div class="flex flex-col md:flex-row gap-8 items-center md:items-end">
            <div class="w-64 flex-shrink-0 shadow-2xl rounded-lg overflow-hidden border-2 border-primary/20 bg-card">
                <img src="<?php echo $item['poster_url']; ?>" class="w-full poster-aspect object-cover">
            </div>
            <div class="flex-grow text-center md:text-left">
                <div class="flex flex-wrap gap-2 justify-center md:justify-start mb-4">
                    <?php foreach($genres as $g): ?>
                        <span class="bg-primary/20 text-primary border border-primary/30 px-3 py-1 rounded-full text-xs font-semibold capitalize"><?php echo $g; ?></span>
                    <?php endforeach; ?>
                </div>
                <h1 class="text-4xl md:text-6xl font-black mb-4"><?php echo $item['title']; ?></h1>
                <?php if ($item['original_title'] && $item['original_title'] !== $item['title']): ?>
                    <p class="text-gray-400 text-lg mb-4 italic"><?php echo $item['original_title']; ?></p>
                <?php endif; ?>
                <div class="flex items-center gap-6 justify-center md:justify-start text-sm text-gray-300 font-medium">
                    <span class="flex items-center gap-2"><i class="fas fa-calendar text-primary"></i> <?php echo $item['release_year']; ?></span>
                    <span class="flex items-center gap-2"><i class="fas fa-star text-yellow-500"></i> <?php echo $item['rating']; ?> / 10</span>
                    <span class="flex items-center gap-2"><i class="fas fa-clock text-primary"></i> <?php echo $item['duration_minutes']; ?> dk</span>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="container mx-auto px-4 py-12">
    <div class="grid grid-cols-1 lg:grid-cols-3 gap-12">
        <div class="lg:col-span-2 space-y-12">
            <section>
                <h2 class="text-2xl font-bold mb-6 flex items-center gap-3">
                    <i class="fas fa-info-circle text-primary"></i> Hikaye
                </h2>
                <p class="text-gray-400 leading-loose text-lg">
                    <?php echo $item['description']; ?>
                </p>
            </section>

            <?php if ($item['trailer_url']): ?>
            <section>
                <h2 class="text-2xl font-bold mb-6 flex items-center gap-3">
                    <i class="fab fa-youtube text-red-600"></i> Fragman
                </h2>
                <div class="rounded-xl overflow-hidden shadow-2xl border border-gray-800 backdrop-aspect overflow-hidden bg-black">
                    <iframe class="w-full h-full" src="<?php echo $item['trailer_url']; ?>" frameborder="0" allowfullscreen></iframe>
                </div>
            </section>
            <?php endif; ?>

            <?php if (!empty($cast)): ?>
            <section>
                <h2 class="text-2xl font-bold mb-6 flex items-center gap-3">
                    <i class="fas fa-users text-primary"></i> Oyuncular
                </h2>
                <div class="grid grid-cols-2 sm:grid-cols-4 gap-6">
                    <?php foreach($cast as $actor): ?>
                    <div class="text-center group">
                        <div class="w-full aspect-square rounded-full overflow-hidden mb-4 border-2 border-transparent group-hover:border-primary transition duration-300">
                            <img src="<?php echo $actor['photo'] ?: 'https://via.placeholder.com/150'; ?>" class="w-full h-full object-cover group-hover:scale-110 transition duration-500">
                        </div>
                        <h4 class="font-bold text-sm text-white"><?php echo $actor['name']; ?></h4>
                        <p class="text-xs text-gray-500 mt-1"><?php echo $actor['role']; ?></p>
                    </div>
                    <?php endforeach; ?>
                </div>
            </section>
            <?php endif; ?>
        </div>

        <div class="space-y-8">
            <section class="bg-card rounded-2xl p-6 border border-gray-800 shadow-xl">
                <h2 class="text-xl font-bold mb-6 border-b border-gray-700 pb-4 flex items-center justify-between">
                    Yorumlar <span class="bg-primary/20 text-primary text-xs px-2 py-1 rounded"><?php echo count($current_comments); ?></span>
                </h2>
                
                <form action="" method="POST" class="space-y-4 mb-8">
                    <input type="hidden" name="submit_comment" value="1">
                    <div>
                        <input type="text" name="comment_user" placeholder="İsminiz" class="w-full bg-dark border border-gray-700 rounded-lg py-2 px-4 focus:outline-none focus:border-primary transition text-white">
                    </div>
                    <div class="flex gap-4">
                        <div class="flex-grow">
                            <textarea name="comment" required placeholder="Düşüncelerinizi paylaşın..." class="w-full h-24 bg-dark border border-gray-700 rounded-lg py-2 px-4 focus:outline-none focus:border-primary transition text-white"></textarea>
                        </div>
                        <div class="w-20">
                            <select name="rating" class="w-full bg-dark border border-gray-700 rounded-lg py-2 px-2 focus:outline-none focus:border-primary transition text-center font-bold text-yellow-500">
                                <?php for($i=10; $i>=1; $i--): ?>
                                    <option value="<?php echo $i; ?>"><?php echo $i; ?></option>
                                <?php endfor; ?>
                            </select>
                        </div>
                    </div>
                    <button type="submit" class="w-full bg-primary hover:bg-cyan-400 text-darker font-bold py-3 rounded-lg transition-all shadow-lg hover:shadow-cyan-500/20 active:scale-95">
                        Gönder
                    </button>
                </form>

                <div class="space-y-6 max-h-[500px] overflow-y-auto pr-2 custom-scrollbar">
                    <?php if (empty($current_comments)): ?>
                        <p class="text-gray-500 text-center py-8">Henüz yorum yapılmamış. İlk yorumu sen yap!</p>
                    <?php else: ?>
                        <?php foreach($current_comments as $c): ?>
                        <div class="bg-dark/50 rounded-xl p-4 border border-gray-800 hover:border-gray-700 transition">
                            <div class="flex justify-between items-start mb-2">
                                <span class="font-bold text-sm text-primary"><?php echo $c['user']; ?></span>
                                <span class="text-yellow-500 font-bold text-xs bg-yellow-500/10 px-2 py-1 rounded">
                                    <i class="fas fa-star text-[10px]"></i> <?php echo $c['rating']; ?>
                                </span>
                            </div>
                            <p class="text-gray-400 text-sm leading-relaxed mb-3">
                                <?php echo $c['text']; ?>
                            </p>
                            <div class="text-[10px] text-gray-600 uppercase tracking-widest text-right">
                                <?php echo $c['date']; ?>
                            </div>
                        </div>
                        <?php endforeach; ?>
                    <?php endif; ?>
                </div>
            </section>
        </div>
    </div>
</div>

<?php include 'footer.php'; ?>
