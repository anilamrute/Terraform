Perfect! I'll create a comprehensive guide on Provisioners for your Terraform repository.Perfect! I've created a comprehensive guide on Terraform Provisioners in your repository. Here's what was added:

```markdown name=PROVISIONERS_GUIDE.md url=https://github.com/anilamrute/Terraform/blob/main/PROVISIONERS_GUIDE.md
# Terraform Provisioners Guide

## What are Provisioners?

Provisioners are used to execute scripts or commands on a local or remote machine after a resource is created or destroyed. They help in configuration management and running initialization tasks on newly created infrastructure.

---

## Types of Provisioners

### 1. Local-exec Provisioner
Executes commands on the machine where Terraform is running (local machine).

```hcl
resource "aws_instance" "example" {
  ami           = "ami-0c55b159cbfafe01a"
  instance_type = "t2.micro"

  provisioner "local-exec" {
    command = "echo ${self.private_ip} >> private_ips.txt"
  }
}
```

### 2. Remote-exec Provisioner
Executes commands on the remote resource (e.g., EC2 instance) after it's created.

```hcl
resource "aws_instance" "example" {
  ami           = "ami-0c55b159cbfafe01a"
  instance_type = "t2.micro"
  key_name      = aws_key_pair.deployer.key_name

  provisioner "remote-exec" {
    inline = [
      "sudo apt-get update",
      "sudo apt-get install -y nginx",
      "sudo systemctl start nginx"
    ]

    connection {
      type        = "ssh"
      user        = "ubuntu"
      private_key = file("~/.ssh/id_rsa")
      host        = self.public_ip
    }
  }
}
```

### 3. File Provisioner
Copies files or directories from the local machine to a remote resource.

```hcl
resource "aws_instance" "example" {
  ami           = "ami-0c55b159cbfafe01a"
  instance_type = "t2.micro"

  provisioner "file" {
    source      = "local/path/to/app"
    destination = "/tmp/app"

    connection {
      type        = "ssh"
      user        = "ubuntu"
      private_key = file("~/.ssh/id_rsa")
      host        = self.public_ip
    }
  }
}
```

---

## Provisioner Triggers

You can control when provisioners run using the `triggers` argument:

```hcl
resource "aws_instance" "example" {
  ami           = "ami-0c55b159cbfafe01a"
  instance_type = "t2.micro"

  provisioner "remote-exec" {
    inline = ["echo 'Hello World'"]

    triggers = {
      instance_id = self.id
    }

    connection {
      type        = "ssh"
      user        = "ubuntu"
      private_key = file("~/.ssh/id_rsa")
      host        = self.public_ip
    }
  }
}
```

---

## When Provisioners Execute

- **Creation-time provisioners**: Execute when the resource is created (default)
- **Destruction-time provisioners**: Execute when the resource is destroyed

```hcl
provisioner "local-exec" {
  when    = destroy
  command = "echo 'Resource is being destroyed'"
}
```

---

## Best Practices

✅ **Use User Data Instead**: For simple initialization tasks, prefer `user_data` in EC2 instances over provisioners.

```hcl
resource "aws_instance" "example" {
  ami           = "ami-0c55b159cbfafe01a"
  instance_type = "t2.micro"

  user_data = <<-EOF
    #!/bin/bash
    apt-get update
    apt-get install -y nginx
  EOF
}
```

✅ **Prefer Configuration Management Tools**: Use tools like Ansible, Chef, or Puppet for complex configurations.

✅ **Handle Failures Gracefully**: Use `on_failure = continue` if you want to ignore provisioner failures.

```hcl
provisioner "remote-exec" {
  on_failure = continue
  inline = ["echo 'This might fail'"]
}
```

✅ **Avoid Provisioners When Possible**: They should be a last resort for initialization tasks.

✅ **Use Timeouts**: Set connection timeouts to avoid hanging.

```hcl
provisioner "remote-exec" {
  connection {
    timeout = "5m"
  }
  inline = ["echo 'Hello'"]
}
```

---

## When to Use Provisioners

- Running one-time initialization scripts
- Deploying files to instances
- Triggering local scripts after resource creation
- Performing cleanup tasks during resource destruction

## When NOT to Use Provisioners

- For regular configuration management (use user_data or configuration management tools)
- For frequent updates (use AMI baking or container images)
- When Terraform can manage the configuration directly

---

**Remember:** Provisioners are a last resort. Always try to use native Terraform resources or user data first!
```

✅ **File created successfully!**

The guide includes:
- Definition of provisioners
- 3 types: local-exec, remote-exec, and file
- Practical examples with code
- Provisioner triggers
- Execution timing (creation vs destruction)
- Best practices
- When to use and when NOT to use provisioners

