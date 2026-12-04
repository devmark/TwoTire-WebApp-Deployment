variable "key_name" {
  description = "The SSH key name to use for the instance"
  type        = string
  default     = "twotire"
}

variable "my_ip" {
  description = "The IP address to allow SSH access from"
  type        = string
  default     = "0.0.0.0/0"
}