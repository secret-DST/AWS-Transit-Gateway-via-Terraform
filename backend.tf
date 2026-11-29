terraform {
  backend "s3" {
    bucket       = "terraform-state-storage-vpc-demo" ## S3 bucket cretaed through AWS GUI
    region       = "eu-west-2"
    key          = "dev/transitgateway.tfstate"
    encrypt      = true
    use_lockfile = true
  }
}