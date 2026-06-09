
variable "region" {}

variable "compartment_id" {}
variable "availability_domain" {}

variable "subnet_id" {}

variable "compute_profiles" {}
variable "compute_spec" {
  type = string

  validation {
    condition = contains(
      ["free", "test", "prod"],
      var.compute_spec
    )

    error_message = "compute_spec must be free, test, or prod."
  }
}



## variable "image_ocid" {}

variable "assign_public_ip" {
  type = bool
}

variable "ssh_public_key" {
  sensitive = true
}
