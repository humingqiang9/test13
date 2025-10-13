# Terraform configuration for a virtual machine

terraform {
  required_providers {
    # This is an example, adjust based on your cloud provider
    # For example, for AWS:
    # aws = {
    #   source  = "hashicorp/aws"
    #   version = "~> 5.0"
    # }
  }
}

# Define a virtual machine resource
# This is a generic example, specifics depend on the provider
resource "null_resource" "example_vm" {
  # Provider-specific configuration goes here
  # For example, for AWS EC2:
  # resource "aws_instance" "example_vm" {
  #   ami           = "ami-0c55b159cbfafe1d0" # Example AMI ID for Amazon Linux 2
  #   instance_type = "t2.micro"
  # }
  triggers = {
    # This ensures the resource is recreated if this file changes
    configuration_sha1 = "${filesha1(path.module)}"
  }
}

output "vm_id" {
  description = "The ID of the virtual machine"
  value       = "${null_resource.example_vm.id}"
}