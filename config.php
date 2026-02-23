<?php

if (session_status() == PHP_SESSION_NONE) {
    @session_start();
}


if (!defined('SITE_NAME')) {
    define('SITE_NAME', 'CineLog');
}


if (!defined('BASE_URL')) {
    define('BASE_URL', 'http://fef.ogu.edu.tr/webler/821620231016/');
}


require_once 'db.php';
?>