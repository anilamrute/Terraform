provider "aws"{
    region = "us-east-1"
} 

module "ec2"{
    source = "./Module/modules/ec2_instance"
    ami_id = "ami-0ec10929233384c7f"
    instance_type = "t3.micro"
}