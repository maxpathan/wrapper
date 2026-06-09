
locals {
  compute_profiles = {
    free = {
      cpu    = 1
      memory = 1
    }
    test = {
      cpu    = 2
      memory = 2
    }
    prod = {
      cpu    = 4
      memory = 16
    }
  }

  selected_profile = local.compute_profiles[var.compute_spec]
}



resource "oci_core_instance" "this" {
  compartment_id      = var.compartment_id
  availability_domain = var.availability_domain

  display_name = var.instance_name
  shape = var.instance_shape

  shape_config {
    ocpus         = local.selected_profile.cpu
    memory_in_gbs = local.selected_profile.memory
  }

  create_vnic_details {
    subnet_id        = var.subnet_id
    assign_public_ip = var.assign_public_ip
  }

  source_details {
    source_type = "image"
    source_id   = var.image_ocid
  }

  metadata = {
    ssh_authorized_keys = var.ssh_public_key
  }
}
