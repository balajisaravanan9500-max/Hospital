<?php
// Database configuration
$db_host = getenv('DB_SERVER') ?: 'localhost';
$db_user = getenv('DB_USER') ?: 'root';
$db_pass = getenv('DB_PASS') ?: '';
$db_name = getenv('DB_NAME') ?: 'hms';

// Check if running in Docker
if (getenv('MYSQL_HOST')) {
    $db_host = 'mysql';
    $db_user = 'root';
    $db_pass = 'root';
}

define('DB_SERVER', $db_host);
define('DB_USER', $db_user);
define('DB_PASS', $db_pass);
define('DB_NAME', $db_name);

$con = mysqli_connect(DB_SERVER, DB_USER, DB_PASS, DB_NAME);

// Check connection
if (mysqli_connect_errno()) {
    echo "Failed to connect to MySQL: " . mysqli_connect_error();
    exit;
}

// Set charset to utf8
mysqli_set_charset($con, "utf8");
?>