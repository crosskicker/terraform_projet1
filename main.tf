provider "aws" {
region = "eu-west-3"
}

resource "aws_instance" "test1" {
    ami = "ami-00bdc52b2f31415d0"
    instance_type = "t2.micro"
    tags = {
        Name = "test1"
    }
}