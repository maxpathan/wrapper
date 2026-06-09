terraform {
  required_providers {
    oci = {
      source  = "oracle/oci"
      version = "8.10.0"
    }
  }
}
provider "oci" {
  region = "uk-london-1"
}
