variable "key_name" {
  description = "The SSH key name to use for the instance"
  type        = string
  default     = "twotire"
}

variable "my_ip" {
  description = "The IP address to allow SSH access from my IP"
  type        = string
  default     = "0.0.0.0/0"
}

variable "ssh_public_key" {
  description = "The SSH public key for ec2"
  type        = string
}