## variable "tenancy_ocid" {}
## variable "user_ocid" {}
## variable "fingerprint" {}
## variable "private_key_path" {}
variable "region" {}

variable "compartment_id" {}
variable "availability_domain" {}

variable "subnet_id" {}

variable "instance_name" {}
variable "instance_shape" {}
## variable "ocpus" {}
## variable "memory_in_gbs" {}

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
