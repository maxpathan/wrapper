variable "compartment_id" {}
variable "availability_domain" {}

variable "subnet_id" {}

variable "compute_spec" {}
variable "compute_profiles" {}
variable "image_ocid" {}

variable "assign_public_ip" {
  type = bool
}

variable "ssh_public_key" {
  sensitive = true
}
