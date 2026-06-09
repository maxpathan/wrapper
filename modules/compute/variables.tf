variable "compartment_id" {}
variable "availability_domain" {}

variable "subnet_id" {}

 variable "instance_name" {}
 variable "instance_shape" {}
## variable "ocpus" {}
## variable "memory_in_gbs" {}
variable "compute_spec" {}
variable "image_ocid" {}

variable "assign_public_ip" {
  type = bool
}

variable "ssh_public_key" {
  sensitive = true
}
