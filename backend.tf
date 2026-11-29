terraform {
  backend "s3" {
    bucket       = "BUCKETNAME" ## S3 bucket cretaed through AWS GUI
    region       = "eu-west-2"
    key          = "PATH/TO/BUCKET"
    encrypt      = true
    use_lockfile = true
  }
}
