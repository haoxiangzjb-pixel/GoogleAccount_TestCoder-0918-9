<?php
// PHP Form Processing Script

// Set content type
header('Content-Type: text/html; charset=utf-8');

// Define allowed form fields
$allowed_fields = ['name', 'email', 'message', 'subject'];

// Initialize response variables
$errors = [];
$success = false;
$form_data = [];

// Process form submission
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Validate and sanitize input data
    foreach ($allowed_fields as $field) {
        if (isset($_POST[$field])) {
            $value = trim($_POST[$field]);
            
            // Basic validation
            switch ($field) {
                case 'name':
                    if (empty($value)) {
                        $errors[] = 'Name is required';
                    } elseif (strlen($value) < 2) {
                        $errors[] = 'Name must be at least 2 characters';
                    }
                    break;
                    
                case 'email':
                    if (empty($value)) {
                        $errors[] = 'Email is required';
                    } elseif (!filter_var($value, FILTER_VALIDATE_EMAIL)) {
                        $errors[] = 'Invalid email format';
                    }
                    break;
                    
                case 'message':
                    if (empty($value)) {
                        $errors[] = 'Message is required';
                    } elseif (strlen($value) < 10) {
                        $errors[] = 'Message must be at least 10 characters';
                    }
                    break;
            }
            
            $form_data[$field] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
        }
    }
    
    // If no errors, process the form
    if (empty($errors)) {
        // Save form data to a file (in a real application, you might save to a database)
        $log_entry = date('Y-m-d H:i:s') . " - " . 
                    "Name: " . $form_data['name'] . ", " .
                    "Email: " . $form_data['email'] . ", " .
                    "Subject: " . $form_data['subject'] . ", " .
                    "Message: " . $form_data['message'] . "\n";
        
        file_put_contents('form_submissions.log', $log_entry, FILE_APPEND | LOCK_EX);
        
        $success = true;
    }
}

// Generate HTML response
echo "<!DOCTYPE html>";
echo "<html>";
echo "<head><title>Form Processing Result</title></head>";
echo "<body>";
echo "<h2>Form Processing Result</h2>";

if ($success) {
    echo "<p style='color: green;'>Form submitted successfully!</p>";
    echo "<h3>Submitted Data:</h3>";
    echo "<ul>";
    foreach ($form_data as $key => $value) {
        echo "<li><strong>" . ucfirst($key) . ":</strong> " . $value . "</li>";
    }
    echo "</ul>";
} else {
    if (!empty($errors)) {
        echo "<p style='color: red;'>Please fix the following errors:</p>";
        echo "<ul>";
        foreach ($errors as $error) {
            echo "<li style='color: red;'>" . $error . "</li>";
        }
        echo "</ul>";
    }
    
    // Show form if there were errors or if it's the first visit
    echo "<h3>Sample Form:</h3>";
    echo "<form method='post' action=''>";
    echo "<p><label>Name: <input type='text' name='name' value='" . (isset($form_data['name']) ? $form_data['name'] : '') . "'></label></p>";
    echo "<p><label>Email: <input type='email' name='email' value='" . (isset($form_data['email']) ? $form_data['email'] : '') . "'></label></p>";
    echo "<p><label>Subject: <input type='text' name='subject' value='" . (isset($form_data['subject']) ? $form_data['subject'] : '') . "'></label></p>";
    echo "<p><label>Message: <textarea name='message'>" . (isset($form_data['message']) ? $form_data['message'] : '') . "</textarea></label></p>";
    echo "<p><input type='submit' value='Submit'></p>";
    echo "</form>";
}

echo "</body>";
echo "</html>";
?>