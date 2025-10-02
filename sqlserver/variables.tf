variable "sqlname" {
  type        = string
  description = "Atleast 3 characters and globally unique one"
  default = "sww123"

}
variable "ispublicenabled" {
  description = "Use True/False to disabled access from All networks "
  validation {
    condition     = contains(["true", "false"], var.ispublicenabled)
    error_message = "only true or false"
  }
}

variable "administrator_login" {
  sensitive   = true
  description = "admin username for sql server"

}
variable "administrator_login_password" {
  sensitive   = true
  description = "admin password for sql server"

}
/*variable "is_elastic_pool_required" {
  description = "Choose yes or no if Elastic pool is required for DB"
  validation {
    condition     = contains(["yes", "no"], var.is_elastic_pool_required)
    error_message = "Only yes or no"
  }
} */

variable "rgname" {
  type = string
}
variable "rglocation" {
  type = string
}


