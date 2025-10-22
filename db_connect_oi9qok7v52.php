<?php
/**
 * PHP Script to connect to MySQL Database
 * This script demonstrates different methods to connect to a MySQL database
 */

// Database configuration
$servername = "localhost";
$username = "your_username";
$password = "your_password";
$dbname = "your_database";

// Method 1: Using MySQLi (Procedural)
echo "<h3>Method 1: MySQLi Procedural</h3>";
$connection = mysqli_connect($servername, $username, $password, $dbname);

if (!$connection) {
    die("Connection failed: " . mysqli_connect_error());
}
echo "Connected successfully using MySQLi (Procedural)<br>";

// Close connection
mysqli_close($connection);

// Method 2: Using MySQLi (Object-Oriented)
echo "<h3>Method 2: MySQLi Object-Oriented</h3>";
$mysqli = new mysqli($servername, $username, $password, $dbname);

if ($mysqli->connect_error) {
    die("Connection failed: " . $mysqli->connect_error);
}
echo "Connected successfully using MySQLi (Object-Oriented)<br>";

// Close connection
$mysqli->close();

// Method 3: Using PDO
echo "<h3>Method 3: PDO</h3>";
try {
    $pdo = new PDO("mysql:host=$servername;dbname=$dbname", $username, $password);
    // Set the PDO error mode to exception
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    echo "Connected successfully using PDO<br>";
} catch(PDOException $e) {
    echo "Connection failed: " . $e->getMessage();
}

echo "<p>All methods completed.</p>";
?>