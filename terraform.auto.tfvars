region              = "uk-london-1"
compartment_id      = "ocid1.compartment.oc1..aaaaaaaaa2hpfxhnf5jgrsqbixe5l4hpywfwnaa6xq6rkv2cgb7cjqti2t2a"
availability_domain = "bdXA:UK-LONDON-1-AD-1"

subnet_id = "ocid1.subnet.oc1.uk-london-1.aaaaaaaamce4oopt33vha4q5lqfpg3p6zfgpkjm7w2gplysalgrocdpk4d3a"

# Always Free compatible
instance_name  = "free-vm"
instance_shape = "VM.Standard.A1.Flex"
# ocpus         = 1
# memory_in_gbs = 6
compute_spec = "free"

# Replace with valid OCI image OCID for your region
## image_ocid = "ocid1.image.oc1.uk-london-1.xxxxx"

assign_public_ip = false
ssh_public_key   = "/home/maxpathan6/.ssh/id_rsa.pub"
