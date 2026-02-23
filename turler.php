<?php
require_once 'config.php';
$page_title = "Türler - CineLog";
include 'header.php';

$query = "SELECT * FROM genres ORDER BY name ASC";
$result = mysqli_query($conn, $query);
?>

<div class="container mx-auto px-4 py-12">
    <h1 class="text-3xl font-bold mb-8 border-l-4 border-primary pl-4">Türler</h1>
    <div class="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-6">
        <?php while($row = mysqli_fetch_assoc($result)): ?>
            <a href="index.php?genre=<?php echo $row['id']; ?>" class="bg-card hover:bg-primary hover:text-darker border border-gray-800 p-8 rounded-xl text-center transition-all group shadow-lg">
                <i class="fas fa-tag text-primary group-hover:text-darker mb-4 text-2xl"></i>
                <h3 class="font-bold text-xl"><?php echo $row['name']; ?></h3>
            </a>
        <?php endwhile; ?>
    </div>
</div>

<?php include 'footer.php'; ?>
