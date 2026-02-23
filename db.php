<?php   

$servername = "127.0.0.1";

 $username = "821620231016";
 $password = "2FHJWc27n2o";
 $dbname   = 'db_821620231016';

// $user = "root";
// $pass = "";
// $database = "filmdb";



// $conn = mysqli_connect($servername, $user, $pass, $database);


 $conn = mysqli_connect($servername,$username,$password,$dbname);

if (!$conn) {
    die("Bağlantı hatası: " . mysqli_connect_error());
}

mysqli_set_charset($conn, "utf8mb4");
?>
