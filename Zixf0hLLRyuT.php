<?php
/**
 * PHP script to handle form processing
 * This script processes form data, validates it, and saves it to a file
 */

// Function to generate a random string
function generateRandomString($length = 10) {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $charactersLength = strlen($characters);
    $randomString = '';
    for ($i = 0; $i < $length; $i++) {
        $randomString .= $characters[rand(0, $charactersLength - 1)];
    }
    return $randomString;
}

// Check if form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Process form data
    $name = isset($_POST['name']) ? htmlspecialchars($_POST['name']) : '';
    $email = isset($_POST['email']) ? htmlspecialchars($_POST['email']) : '';
    $message = isset($_POST['message']) ? htmlspecialchars($_POST['message']) : '';
    
    // Basic validation
    $errors = [];
    if (empty($name)) {
        $errors[] = "Name is required";
    }
    if (empty($email)) {
        $errors[] = "Email is required";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format";
    }
    if (empty($message)) {
        $errors[] = "Message is required";
    }
    
    if (empty($errors)) {
        // Save form data to a file
        $data = [
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        ];
        
        // Generate random filename
        $randomFileName = 'form_data_' . generateRandomString() . '.txt';
        $filePath = __DIR__ . '/' . $randomFileName;
        
        // Save data to file
        $fileContent = "Form Submission Data:\n";
        $fileContent .= "Name: " . $data['name'] . "\n";
        $fileContent .= "Email: " . $data['email'] . "\n";
        $fileContent .= "Message: " . $data['message'] . "\n";
        $fileContent .= "Timestamp: " . $data['timestamp'] . "\n";
        $fileContent .= "------------------------\n";
        
        file_put_contents($filePath, $fileContent, FILE_APPEND | LOCK_EX);
        
        echo "<h2>Form submitted successfully!</h2>";
        echo "<p>Data saved to file: <strong>" . $randomFileName . "</strong></p>";
        echo "<p><a href='form.html'>Submit another form</a></p>";
    } else {
        // Display errors
        echo "<h2>Errors occurred:</h2>";
        echo "<ul>";
        foreach ($errors as $error) {
            echo "<li>" . $error . "</li>";
        }
        echo "</ul>";
        echo "<p><a href='form.html'>Go back to form</a></p>";
    }
} else {
    // If accessed directly without POST, redirect or show error
    echo "<p>Direct access not allowed. Please submit the form.</p>";
    echo "<p><a href='form.html'>Go to form</a></p>";
}
?>