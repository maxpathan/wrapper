data "oci_core_images" "oracle_linux" {
  compartment_id = var.compartment_id

  operating_system         = "Oracle Linux"
  operating_system_version = "9"

  shape = var.instance_shape

  sort_by    = "TIMECREATED"
  sort_order = "DESC"
}

module "compute" {
  source = "./modules/compute"

  compartment_id      = var.compartment_id
  availability_domain = var.availability_domain
  subnet_id           = var.subnet_id
  compute_spec        = var.compute_spec
  instance_name       = var.instance_name
  instance_shape      = var.instance_shape
  image_ocid          = data.oci_core_images.oracle_linux.images[0].id
  assign_public_ip    = var.assign_public_ip
  ssh_public_key      = file(var.ssh_public_key)
}
