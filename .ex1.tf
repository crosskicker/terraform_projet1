provider "aws" {
region = "eu-west-3"
}

variable "server_port" {
    description = "The port the server will use for HTTP requests"
    type = number
    default = 8080
}

resource "aws_instance" "test1" {
    ami = "ami-00bdc52b2f31415d0"
    instance_type = "t2.micro"
    tags = {
        Name = "test1"
    }
    vpc_security_group_ids = [aws_security_group.instance.id] # id of the security group (link to another ressource = dependance)
    user_data = <<-EOF
                #!/bin/bash
                echo "Hello, World" > index.html
                nohup busybox httpd -f -p ${var.server_port} &
                EOF 
    user_data_replace_on_change = true
}

# To allow web traffic
resource "aws_security_group" "instance" {
    name="example_tf_instance"
    ingress {
        from_port=var.server_port
        to_port=var.server_port
        protocol="tcp"
        cidr_blocks=["0.0.0.0/0"]
    }
    }


# Output the public IP of the instance
output "public_ip" {
    value = aws_instance.example.public_ip
    description = "The public IP address of the web server"
}
