    </main>
    <footer class="bg-darker border-t border-gray-800 py-6 text-gray-500 mt-auto">
        <div class="container mx-auto px-4 flex flex-col md:flex-row justify-between items-center gap-4 text-sm">
            <div class="flex items-center gap-2 text-primary font-bold">
                <i class="fas fa-film"></i> CineLog
            </div>
            <div class="flex gap-6">
                <a href="index.php" class="hover:text-primary transition">Ana Sayfa</a>
                <a href="search.php" class="hover:text-primary transition">Türler</a>
                <a href="about.php" class="hover:text-primary transition">Hakkında</a>
                <a href="report.php" class="hover:text-primary transition">Rapor</a>
            </div>
            <div class="text-xs">
                &copy; <?php echo date('Y'); ?> CineLog. Tüm Hakları Saklıdır.
            </div>
        </div>
    </footer>
    <script>
        // Smooth fade-in for page content
        $(document).ready(function() {
            $('main').css('opacity', 0).animate({ opacity: 1 }, 500);
        });
    </script>
</body>
</html>
