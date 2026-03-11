data "aws_availability_zones" "available" {
  state = "available"
}

data "aws_iam_policy_document" "backend_task_s3_access" {
  statement {
    sid    = "AllowBucketListing"
    effect = "Allow"
    actions = [
      "s3:GetBucketLocation",
      "s3:ListBucket",
    ]
    resources = [module.private_data_bucket.bucket_arn]
  }

  statement {
    sid    = "AllowObjectCrud"
    effect = "Allow"
    actions = [
      "s3:GetObject",
      "s3:PutObject",
      "s3:DeleteObject",
    ]
    resources = ["${module.private_data_bucket.bucket_arn}/*"]
  }
}
