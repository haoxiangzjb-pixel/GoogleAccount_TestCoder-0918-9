<?php
// PHP script to handle form processing

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if the request method is POST
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Process form data
    $name = isset($_POST['name']) ? sanitizeInput($_POST['name']) : '';
    $email = isset($_POST['email']) ? sanitizeInput($_POST['email']) : '';
    $message = isset($_POST['message']) ? sanitizeInput($_POST['message']) : '';
    
    // Validation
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
    
    // If no errors, process the data
    if (empty($errors)) {
        // Here you could save to database, send email, etc.
        // For this example, we'll just save to a text file
        
        $data = "Name: " . $name . "\n";
        $data .= "Email: " . $email . "\n";
        $data .= "Message: " . $message . "\n";
        $data .= "Submitted at: " . date('Y-m-d H:i:s') . "\n";
        $data .= "-------------------------\n";
        
        // Save to file
        $filename = 'form_submissions_' . date('Y-m-d') . '.txt';
        file_put_contents($filename, $data, FILE_APPEND | LOCK_EX);
        
        // Success response
        echo "<!DOCTYPE html>
        <html>
        <head>
            <title>Form Submission Result</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; }
                .success { color: green; }
            </style>
        </head>
        <body>
            <h2>Form Submission Result</h2>
            <p class='success'>Thank you for your submission, " . $name . "!</p>
            <p>We have received your message and will contact you at " . $email . ".</p>
            <a href='form.html'>Submit another form</a>
        </body>
        </html>";
    } else {
        // Display errors
        echo "<!DOCTYPE html>
        <html>
        <head>
            <title>Form Errors</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; }
                .error { color: red; }
            </style>
        </head>
        <body>
            <h2>Form Errors</h2>
            <ul>";
        foreach ($errors as $error) {
            echo "<li class='error'>" . $error . "</li>";
        }
        echo "</ul>
            <a href='form.html'>Go back to form</a>
        </body>
        </html>";
    }
} else {
    // If not a POST request, show the form
    echo "<!DOCTYPE html>
    <html>
    <head>
        <title>Contact Form</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; }
            form { max-width: 500px; }
            label { display: block; margin-top: 15px; }
            input, textarea { width: 100%; padding: 8px; margin-top: 5px; }
            input[type='submit'] { background-color: #4CAF50; color: white; padding: 10px 15px; border: none; cursor: pointer; margin-top: 20px; }
            input[type='submit']:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <h2>Contact Form</h2>
        <form method='post' action='" . htmlspecialchars($_SERVER['PHP_SELF']) . "'>
            <label for='name'>Name:</label>
            <input type='text' id='name' name='name' required>
            
            <label for='email'>Email:</label>
            <input type='email' id='email' name='email' required>
            
            <label for='message'>Message:</label>
            <textarea id='message' name='message' rows='5' required></textarea>
            
            <input type='submit' value='Submit'>
        </form>
    </body>
    </html>";
}
?>