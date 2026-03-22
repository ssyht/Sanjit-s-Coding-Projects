terraform {
  required_providers {
    null = {
      source  = "hashicorp/null"
      version = "~> 3.2"
    }
  }
}

variable "public_ip" {
  type = string
}

resource "null_resource" "arculus_provision" {

  connection {
    type        = "ssh"
    user        = "ubuntu"
    host        = var.public_ip
    private_key = file("../infrastructure/arculus-key.pem")
    timeout     = "5m"
  }

  provisioner "remote-exec" {
    inline = [

      "echo '============================='",
      "echo 'Starting Arculus Provisioning'",
      "echo '============================='",

      # 1. Update OS packages
      "sudo apt-get update -y",

      # 2. Clone arculus-sw repo
      "cd /home/ubuntu",
      "sudo rm -rf arculus-sw",
      "git clone https://github.com/arculus-zt/arculus-sw.git",

      "cd /home/ubuntu/arculus-sw",
      "chmod +x setup_controller.sh arculus-setup.sh",

      # 3. Run controller setup
      "./setup_controller.sh",


      # ------------------------------------------------------
      # 5. Run arculus-setup.sh (DB password only)
      #    ENCRYPTION KEY WILL BE SKIPPED (file already exists)
      # ------------------------------------------------------
      "cd /home/ubuntu/arculus-sw",
      "printf \"vimanceri\n\" | ./arculus-setup.sh",

      # ------------------------------------------------------
      # 4. Generate Encryption Key and WRITE IT TO THE PATH
      # ------------------------------------------------------
      "echo ''",
      "echo '[5/8] Generating 256-bit encryption key...'",

      # Generate key
      "ENC_KEY=$(openssl rand -hex 32)",

    
      # WRITE the key directly to ENCRYPTION_SECRET.txt
      "echo \"$ENC_KEY\" | sudo tee /home/ubuntu/arculus-sw/arculus-gcs-node/configs/ENCRYPTION_SECRET.txt > /dev/null",

      "echo ''",
      "echo '=========================================================='",
      "echo '  Encryption key generated & stored automatically at:'",
      "echo '  arculus-gcs-node/configs/ENCRYPTION_SECRET.txt'",
      "echo ''",
      "echo '  Key used:'",
      "echo \"     $ENC_KEY\"",
      "echo '=========================================================='",
      "echo ''",

      # ------------------------------------------------------
      # 6. Proceed with UI build and PM2 start
      # ------------------------------------------------------
      "echo '[6/8] Waiting for MySQL and backend...'",
      "sleep 20",

      "echo '[7/8] Building UI...'",
      "cd /home/ubuntu/arculus-sw/arculus-gcs-ui",
      "npm install",
      "npm run build",

      "echo '[8/8] Starting UI server with PM2...'",
      "sudo npm install -g pm2",
      "pm2 start server.js",

      "echo '=================================='",
      "echo ' Arculus Provision Completed'",
      "echo '=================================='"
    ]
  }
}

output "ui_url" {
  value = "http://${var.public_ip}:3000"
}
