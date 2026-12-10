output "cloudtrail_log_group_name" {
  description = "Log group that the detection lab reads from."
  value       = aws_cloudwatch_log_group.cloudtrail.name
}

output "log_archive_bucket" {
  description = "Bucket that Athena queries."
  value       = aws_s3_bucket.logs.id
}

output "trail_arn" {
  value = aws_cloudtrail.main.arn
}
