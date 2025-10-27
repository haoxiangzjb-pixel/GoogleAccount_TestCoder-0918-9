<?php
// Form Processing Script
// This script handles form data and saves it to a file

// Set the target file for saving form data
$data_file = 'form_data.txt';

// Check if the form was submitted
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    // Collect form data
    $name = isset($_POST['name']) ? htmlspecialchars($_POST['name']) : '';
    $email = isset($_POST['email']) ? htmlspecialchars($_POST['email']) : '';
    $message = isset($_POST['message']) ? htmlspecialchars($_POST['message']) : '';
    
    // Validate required fields
    $errors = array();
    if (empty($name)) {
        $errors[] = "Name is required";
    }
    if (empty($email)) {
        $errors[] = "Email is required";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format";
    }
    
    // If no errors, save the data
    if (empty($errors)) {
        // Prepare data for saving
        $form_data = array(
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        );
        
        // Convert to JSON string
        $json_data = json_encode($form_data) . "\n";
        
        // Save to file
        if (file_put_contents($data_file, $json_data, FILE_APPEND | LOCK_EX)) {
            $success_message = "Form submitted successfully!";
        } else {
            $errors[] = "Failed to save form data";
        }
    }
}

// Display the form
function displayForm($errors = array(), $success_message = '') {
    global $data_file;
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Handler</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; }
            input, textarea { width: 300px; padding: 8px; }
            .error { color: red; margin-bottom: 10px; }
            .success { color: green; margin-bottom: 10px; }
            .submit-btn { padding: 10px 20px; background: #007cba; color: white; border: none; cursor: pointer; }
        </style>
    </head>
    <body>
        <h1>Contact Form</h1>
        
        <?php if (!empty($errors)): ?>
            <div class="error">
                <ul>
                <?php foreach ($errors as $error): ?>
                    <li><?php echo $error; ?></li>
                <?php endforeach; ?>
                </ul>
            </div>
        <?php endif; ?>
        
        <?php if (isset($success_message) && $success_message): ?>
            <div class="success"><?php echo $success_message; ?></div>
        <?php endif; ?>
        
        <form method="post" action="">
            <div class="form-group">
                <label for="name">Name *</label>
                <input type="text" id="name" name="name" value="<?php echo isset($_POST['name']) ? htmlspecialchars($_POST['name']) : ''; ?>" required>
            </div>
            
            <div class="form-group">
                <label for="email">Email *</label>
                <input type="email" id="email" name="email" value="<?php echo isset($_POST['email']) ? htmlspecialchars($_POST['email']) : ''; ?>" required>
            </div>
            
            <div class="form-group">
                <label for="message">Message</label>
                <textarea id="message" name="message" rows="5"><?php echo isset($_POST['message']) ? htmlspecialchars($_POST['message']) : ''; ?></textarea>
            </div>
            
            <button type="submit" class="submit-btn">Submit</button>
        </form>
        
        <p><small>Form data is saved to: <?php echo $data_file; ?></small></p>
    </body>
    </html>
    <?php
}

// Show the form (with errors/success message if applicable)
displayForm(isset($errors) ? $errors : array(), isset($success_message) ? $success_message : '');
?>