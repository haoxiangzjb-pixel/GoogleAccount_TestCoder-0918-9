<?php
/**
 * PHP script to handle form processing
 * Saves form data to a file with a random name
 */

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Check if the request method is POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process form data
    $formData = [];
    
    // Collect all form fields
    foreach ($_POST as $key => $value) {
        // Sanitize input data
        $formData[$key] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
    }
    
    // Generate a random filename
    $randomFileName = 'form_data_' . uniqid() . '.txt';
    $filePath = __DIR__ . '/' . $randomFileName;
    
    // Prepare data to save
    $dataToSave = "Form Submission Data\n";
    $dataToSave .= "Submitted at: " . date('Y-m-d H:i:s') . "\n";
    $dataToSave .= "------------------------\n";
    
    foreach ($formData as $field => $value) {
        $dataToSave .= "$field: $value\n";
    }
    
    $dataToSave .= "\n";
    
    // Save the form data to the randomly named file
    if (file_put_contents($filePath, $dataToSave, FILE_APPEND | LOCK_EX)) {
        echo "<h2>Form submitted successfully!</h2>";
        echo "<p>Form data saved to: <strong>$randomFileName</strong></p>";
        echo "<p><a href='form.html'>Submit another form</a></p>";
    } else {
        echo "<h2>Error saving form data!</h2>";
        echo "<p>Please try again.</p>";
    }
} else {
    // If not a POST request, display a simple form for testing
    echo '<!DOCTYPE html>
    <html>
    <head>
        <title>Test Form</title>
    </head>
    <body>
        <h2>Test Form</h2>
        <form method="post" action="">
            <p>
                <label for="name">Name:</label><br>
                <input type="text" id="name" name="name" required>
            </p>
            <p>
                <label for="email">Email:</label><br>
                <input type="email" id="email" name="email" required>
            </p>
            <p>
                <label for="message">Message:</label><br>
                <textarea id="message" name="message"></textarea>
            </p>
            <p>
                <input type="submit" value="Submit">
            </p>
        </form>
    </body>
    </html>';
}
?>