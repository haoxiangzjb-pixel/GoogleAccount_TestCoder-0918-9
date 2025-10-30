# Define a variable for the public IP (in real scenarios, this would come from a resource)
variable "public_ip" {
  description = "The public IP address"
  type        = string
  default     = "203.0.113.1"  # Example IP
}

# Define the output for the public IP
output "public_ip_address" {
  value = var.public_ip
  description = "The public IP address"
}

# For demonstration purposes, using a null_resource with local-exec provisioner
# to save the IP to a file with a random name
resource "null_resource" "save_ip_to_file" {
  triggers = {
    always_run = "${timestamp()}"
  }

  provisioner "local-exec" {
    command = <<EOT
      # Generate a random filename
      random_filename="/workspace/public_ip_$(openssl rand -hex 8).txt"
      # Write the public IP to the file
      echo "${var.public_ip}" > "$random_filename"
      echo "Public IP saved to: $random_filename"
    EOT
  }
}