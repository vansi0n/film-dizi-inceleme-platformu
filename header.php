<?php require_once 'config.php'; ?>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?php echo isset($page_title) ? $page_title : 'CineLog'; ?></title>
    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
    <!-- jQuery -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    
    <!-- Fotorama -->
    <link  href="https://cdnjs.cloudflare.com/ajax/libs/fotorama/4.6.4/fotorama.css" rel="stylesheet">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/fotorama/4.6.4/fotorama.js"></script>

    <!-- DataTables -->
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/jquery.dataTables.min.css">
    <link rel="stylesheet" href="https://cdn.datatables.net/responsive/2.5.0/css/responsive.dataTables.min.css">
    <script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>

    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        primary: '#00cccc',
                        dark: '#1a1a1a',
                        darker: '#121212',
                        card: '#242424',
                    }
                }
            }
        }
    </script>
    <style>
        body { background-color: #1a1a1a; color: #e0e0e0; font-family: 'Inter', sans-serif; }
        .backdrop-aspect { aspect-ratio: 16/9; }
        .poster-aspect { aspect-ratio: 2/3; }
        .text-primary { color: #00cccc; }
        .bg-primary { background-color: #00cccc; }
        ::-webkit-scrollbar { width: 8px; }
        ::-webkit-scrollbar-track { background: #121212; }
        ::-webkit-scrollbar-thumb { background: #333; border-radius: 4px; }
        ::-webkit-scrollbar-thumb:hover { background: #00cccc; }
        
        /* Modern Slider Styles */
        .fotorama__caption { background: linear-gradient(transparent, rgba(0,0,0,0.9)); bottom: 0; padding: 40px 20px 20px; }
        .fotorama__caption__wrap { background: none; font-size: 24px; font-weight: 700; color: #00cccc; }
    </style>
</head>
<body class="flex flex-col min-h-screen">
    <nav class="bg-darker border-b border-gray-800 sticky top-0 z-50">
        <div class="container mx-auto px-4 py-3 flex justify-between items-center">
            <a href="index.php" class="text-2xl font-bold text-primary flex items-center gap-2">
                <i class="fas fa-film"></i> CineLog
            </a>
            <div class="hidden md:flex items-center gap-6 text-sm font-medium">
                <a href="index.php" class="hover:text-primary transition">Ana Sayfa</a>
                <a href="index.php?type=movie" class="hover:text-primary transition">Filmler</a>
                <a href="index.php?type=series" class="hover:text-primary transition">Diziler</a>
                <a href="search.php" class="hover:text-primary transition">Türler</a>
                <a href="about.php" class="hover:text-primary transition">Hakkında</a>
                <a href="report.php" class="hover:text-primary transition font-bold text-primary">Rapor</a>
            </div>
            <div class="flex items-center gap-4 relative">
                <div class="relative hidden sm:block">
                    <input type="text" id="ajax-search-input" placeholder="Film, dizi veya tür ara..." class="bg-card border border-gray-700 rounded-full py-1 px-4 pl-10 text-sm focus:outline-none focus:border-primary transition w-64" autocomplete="off">
                    <i class="fas fa-search absolute left-3 top-1/2 -translate-y-1/2 text-gray-500 text-xs"></i>
                    
                    <!-- AJAX Arama Sonuçları -->
                    <div id="search-results" class="hidden absolute top-full left-0 right-0 mt-2 bg-card border border-gray-800 rounded-xl shadow-2xl z-[100] overflow-hidden">
                        <div id="results-content" class="max-h-96 overflow-y-auto"></div>
                        <div class="p-2 border-t border-gray-800 text-center">
                            <a href="javascript:void(0)" onclick="$('#search-form').submit()" class="text-xs text-primary hover:underline">Tüm sonuçları gör</a>
                        </div>
                    </div>
                </div>
                <button class="md:hidden text-gray-300" onclick="$('#mobile-menu').toggleClass('hidden')">
                    <i class="fas fa-bars text-xl"></i>
                </button>
            </div>
            
            <form id="search-form" action="search.php" method="GET" class="hidden">
                <input type="hidden" name="q" id="final-search-query">
            </form>
        </div>
        <div id="mobile-menu" class="hidden bg-card p-4 border-t border-gray-700 md:hidden">
            <a href="index.php" class="block py-2">Ana Sayfa</a>
            <a href="index.php?type=movie" class="block py-2">Filmler</a>
            <a href="search.php" class="block py-2">Türler</a>
            <a href="about.php" class="block py-2">Hakkında</a>
            <a href="report.php" class="block py-2 text-primary font-bold">Rapor</a>
        </div>
    </nav>

    <script>
    $(document).ready(function() {
        let searchTimer;
        const searchInput = $('#ajax-search-input');
        const resultsBox = $('#search-results');
        const resultsContent = $('#results-content');

        searchInput.on('input', function() {
            clearTimeout(searchTimer);
            const query = $(this).val().trim();

            if (query.length < 2) {
                resultsBox.addClass('hidden');
                return;
            }

            searchTimer = setTimeout(function() {
                $.ajax({
                    url: 'ajax_search.php',
                    data: { q: query },
                    success: function(data) {
                        if (data.trim() !== '') {
                            resultsContent.html(data);
                            resultsBox.removeClass('hidden');
                        } else {
                            resultsBox.addClass('hidden');
                        }
                    }
                });
            }, 300);
        });

        $(document).on('click', function(e) {
            if (!$(e.target).closest('.relative').length) {
                resultsBox.addClass('hidden');
            }
        });
        
        searchInput.on('keypress', function(e) {
            if (e.which == 13) {
                $('#final-search-query').val($(this).val());
                $('#search-form').submit();
            }
        });
    });
    </script>
    <main class="flex-grow">
