provider "aws" {
  region = "us-east-1"
}

variable "ami"{
    description = "ami_id"
}

variable "instance_type"{
    description = "ubuntu instance"
    type = map(string)

    default = {
        "dev" : "t3.micro"
        "stage" : "t2.micro"
        "prod" : "t2.micro"
    }
}

module "ec2"{
    source = "./modules/ec2_instance"
    ami = var.ami
    instance_type = lookup(instance_type,terraform.workspace,t3.micro)
}