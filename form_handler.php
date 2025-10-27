<?php
// PHP script to handle form processing
// This script processes form data and saves it to a file

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Collect form data
    $name = isset($_POST['name']) ? htmlspecialchars($_POST['name']) : '';
    $email = isset($_POST['email']) ? htmlspecialchars($_POST['email']) : '';
    $message = isset($_POST['message']) ? htmlspecialchars($_POST['message']) : '';
    
    // Validate required fields
    if (empty($name) || empty($email)) {
        http_response_code(400);
        echo "Name and email are required fields.";
        exit;
    }
    
    // Prepare data for saving
    $data = [
        'name' => $name,
        'email' => $email,
        'message' => $message,
        'timestamp' => date('Y-m-d H:i:s')
    ];
    
    // Save to a file (in JSON format for easy reading)
    $filename = 'form_data_' . date('Y-m-d') . '.json';
    $filepath = __DIR__ . '/' . $filename;
    
    // Read existing data if file exists
    $existing_data = [];
    if (file_exists($filepath)) {
        $existing_data = json_decode(file_get_contents($filepath), true) ?: [];
    }
    
    // Add new data
    $existing_data[] = $data;
    
    // Write back to file
    if (file_put_contents($filepath, json_encode($existing_data, JSON_PRETTY_PRINT))) {
        echo "Form data saved successfully!";
    } else {
        http_response_code(500);
        echo "Error saving form data.";
    }
} else {
    // Display a simple form for testing
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Processing Example</title>
    </head>
    <body>
        <h2>Sample Form</h2>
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
    </html>
    <?php
}
?>