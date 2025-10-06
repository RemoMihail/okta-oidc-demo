terraform {
  backend "remote" {
    organization = "OrgMock"

    workspaces {
      name = "okta-apps-mock_app"
    }
  }
  required_providers {
    okta = {
      source  = "okta/okta"
      version = "~> 4.0"
    }
  }
}

provider "okta" {}

