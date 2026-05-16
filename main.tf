resource "aws_vpc" "super-server" {   

  cidr_block = "192.168.0.0/16"
  tags = {
    Name = "super-server"
  }
  
}
 
 resource "aws_subnet" "super-public-subnet" {
vpc_id = aws_vpc.super-server.id
    cidr_block = "192.168.0.0/24"
   tags = {
     Name = "super-public-subnet"
   }
 }