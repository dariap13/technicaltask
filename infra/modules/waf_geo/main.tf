locals {
  web_acl_name = substr("${var.name_prefix}-waf", 0, 128)
}

resource "aws_wafv2_web_acl" "this" {
  name  = local.web_acl_name
  scope = "REGIONAL"

  default_action {
    allow {}
  }

  rule {
    name     = "block-non-allowed-countries"
    priority = 1

    action {
      block {}
    }

    statement {
      not_statement {
        statement {
          geo_match_statement {
            country_codes = var.allowed_country_codes
          }
        }
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "GeoCountryBlock"
      sampled_requests_enabled   = true
    }
  }

  rule {
    name     = "aws-managed-common"
    priority = 10

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesCommonRuleSet"
        vendor_name = "AWS"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "ManagedCommonRules"
      sampled_requests_enabled   = true
    }
  }

  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name                = "RegionalWebAcl"
    sampled_requests_enabled   = true
  }

  tags = merge(
    var.tags,
    {
      Name = local.web_acl_name
    },
  )
}

resource "aws_wafv2_web_acl_association" "this" {
  count = length(var.alb_arns)

  resource_arn = var.alb_arns[count.index]
  web_acl_arn  = aws_wafv2_web_acl.this.arn
}
