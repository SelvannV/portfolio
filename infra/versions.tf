terraform {
  required_version = ">= 1.11"

  required_providers {
    scaleway = {
      source  = "scaleway/scaleway"
      version = "~> 2.0"
    }
  }

  # Remote state stored in Scaleway Object Storage (pass -backend-config="bucket=<name>" at init)
  backend "s3" {
    key                         = "portfolio/terraform.tfstate"
    region                      = "fr-par"
    use_path_style              = true
    skip_credentials_validation = true
    skip_metadata_api_check     = true
    skip_region_validation      = true
    skip_requesting_account_id  = true
    skip_s3_checksum            = true
    use_lockfile                = true

    endpoints = {
      s3 = "https://slvnn.s3.fr-par.scw.cloud"
    }
  }
}

provider "scaleway" {
  region     = var.region
  zone       = var.zone
  project_id = var.scaleway_project_id
}
