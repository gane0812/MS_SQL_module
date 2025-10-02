variable "db1_name" {
  type = string
  default = "sqldb1"
}
variable "server_id" {
}
# Added all variables of EP 
variable "ep_name" {
  type        = string
  default     = "elasticpool"
  description = "give name for elastic pool"

}
variable "rgname" {
  type = string
}
variable "rglocation" {
  type = string
}

variable "sql_server_name" {
  type = string
  
}