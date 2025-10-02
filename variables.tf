variable "enablepublicaccessforsql" {
  description = "Use true or false to disabled public access to SQl Server "
  validation {
    condition     = contains(["true", "false"], var.enablepublicaccessforsql)
    error_message = "only true or false"
  }
}

variable "is_elastic_pool_required" {
  description = "yes or no -- Do you want ELastic Pool for your SQL DBs"
  validation {
    condition     = contains(["yes", "no"], var.is_elastic_pool_required)
    error_message = "only yes or no"
  }
}

variable "ep_name" {
  type        = string
  description = "Whats the name of ElasticPool name"
}


variable "sql_db_name" {
  type = string
}