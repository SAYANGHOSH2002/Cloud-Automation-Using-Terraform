provider "aws" {
    region = var.provider_region
    shared_credentials_files = var.user_credentials
}