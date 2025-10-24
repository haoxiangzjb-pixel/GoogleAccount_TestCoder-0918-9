<?php
/**
 * PHP Script to Connect to MySQL Database
 * 
 * This script demonstrates various methods to connect to a MySQL database
 * using both MySQLi and PDO extensions.
 */

// Database configuration
$servername = "localhost";  // Change this to your MySQL server address
$username = "your_username"; // Change this to your MySQL username
$password = "your_password"; // Change this to your MySQL password
$database = "your_database"; // Change this to your database name
$port = 3306;               // Default MySQL port

// Method 1: MySQLi Procedural
echo "<h2>Method 1: MySQLi Procedural</h2>\n";
$connection = mysqli_connect($servername, $username, $password, $database, $port);

// Check connection
if (!$connection) {
    die("Connection failed: " . mysqli_connect_error());
}
echo "Connected successfully using MySQLi Procedural<br>\n";

// Perform a simple query
$result = mysqli_query($connection, "SELECT VERSION() as mysql_version");
if ($result) {
    $row = mysqli_fetch_assoc($result);
    echo "MySQL Version: " . $row['mysql_version'] . "<br>\n";
    mysqli_free_result($result);
}

// Close connection
mysqli_close($connection);

// Method 2: MySQLi Object-Oriented
echo "<h2>Method 2: MySQLi Object-Oriented</h2>\n";
$mysqli = new mysqli($servername, $username, $password, $database, $port);

// Check connection
if ($mysqli->connect_error) {
    die("Connection failed: " . $mysqli->connect_error);
}
echo "Connected successfully using MySQLi Object-Oriented<br>\n";

// Perform a simple query
$result = $mysqli->query("SELECT NOW() as current_time");
if ($result) {
    $row = $result->fetch_assoc();
    echo "Current Time: " . $row['current_time'] . "<br>\n";
    $result->free();
}
$mysqli->close();

// Method 3: PDO (PHP Data Objects)
echo "<h2>Method 3: PDO</h2>\n";
try {
    $dsn = "mysql:host=$servername;port=$port;dbname=$database;charset=utf8mb4";
    $pdo = new PDO($dsn, $username, $password, [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES => false,
    ]);
    echo "Connected successfully using PDO<br>\n";
    
    // Perform a simple query
    $stmt = $pdo->query("SELECT USER() as current_user");
    $row = $stmt->fetch();
    echo "Current User: " . $row['current_user'] . "<br>\n";
    
} catch (PDOException $e) {
    echo "Connection failed: " . $e->getMessage() . "<br>\n";
}

echo "<p>All database connection methods completed.</p>\n";
?>