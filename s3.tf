resource "random_id" "s3_bucket_suffix" {
  byte_length = 4
}

resource "aws_s3_bucket" "static_website" {
  bucket = "static-website-${random_id.s3_bucket_suffix.hex}"
}

resource "aws_s3_bucket_public_access_block" "static_website" {
  bucket = aws_s3_bucket.static_website.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_policy" "static_website_public_access" {
  bucket = aws_s3_bucket.static_website.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.static_website.arn}/*"
      }
    ]
  })
}

resource "aws_s3_bucket_website_configuration" "static_website" {
  bucket = aws_s3_bucket.static_website.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "error.html"
  }
}

locals {
  website_dir = "${path.module}/docs"
  website_files = fileset(local.website_dir,"**")
}

resource "aws_s3_object" "website_files" {
  bucket = aws_s3_bucket.static_website.id

  for_each = local.website_files

  key = each.value

  source = "${local.website_dir}/${each.value}"

  etag = filemd5("${local.website_dir}/${each.value}")

  content_type = (
    endswith(each.value, ".html") ? "text/html" :
    endswith(each.value, ".css")  ? "text/css" :
    endswith(each.value, ".svg")  ? "image/svg+xml":
    endswith(each.value, ".webp") ? "image/webp" :
    "binary/octet-stream"
  )
}