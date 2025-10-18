resource "aws_security_group" "sg" {
    name = "sg"
    description = "Allow inbound and outbound traffic"

    ingress {
        from_port        = 22
        to_port          = 22
        protocol         = "tcp"
        cidr_blocks      = ["0.0.0.0/0"]
    }
    egress {
        from_port        = 0 # Here 0 to 0 means, it is allow all ports
        to_port          = 0
        protocol         = "-1" # here -1 means allow all protocols
        cidr_blocks      = ["0.0.0.0/0"] # "0.0.0.0/0" means internet
   }

   tags = {
    Name = "terra_sg"
  }
}


resource "aws_instance" "db" {
    ami = "ami-09c813fb71547fc4f"
    vpc_security_group_ids = [aws_security_group.sg.id]
    instance_type = "t3.micro"

    tags = {
        Name = "DB"
        Project = "morrisons"
        Environmet = "dev"
    }
}