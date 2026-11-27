variable "prefix" {
  type = string
}

variable "location" {
  type = string
}

variable "target_management_group_id" {
  type        = string
  description = "Management group ID where MCSB/CIS policy initiatives are enforced."
}

variable "log_retention_days" {
  type    = number
  default = 90
}

variable "daily_log_quota_gb" {
  type    = number
  default = 50
}

variable "tags" {
  type    = map(string)
  default = {}
}
