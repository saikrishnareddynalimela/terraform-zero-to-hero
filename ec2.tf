resource "aws_instance" "test-server" {
  ami           = "ami-0fe18bc3cfa53a248"
  instance_type = "t2.medium"
  subnet_id     = aws_subnet.public-subs["sub-1"].id
  key_name      = "bunny-key"
  # security_groups = [aws_security_group.sg-1.id]
  vpc_security_group_ids = [aws_security_group.sg-1.id]
  tags = {
    Name = "Terraform-server"
  }

      user_data = <<-EOF
      #!/bin/bash
      sudo apt update
      sudo apt install nginx -y
      
  EOF





  provisioner "remote-exec" {
    inline = [
      "sudo apt update",
      "sudo apt install nginx -y"
    ]
    connection {
      type        = "ssh"
      user        = "ubuntu"
      private_key = file("~/Downloads/bunny-key.pem")
      host        = self.public_ip
    }
  }
}

