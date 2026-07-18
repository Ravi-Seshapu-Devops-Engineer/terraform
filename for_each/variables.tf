# map                         #commented to check th map datatype
/* variable "instances" {
  type = map
  default = {
    mongodb = "t3.micro"
    sql = "t3.small"
    rabbimq = "t3.micro"
    redis = "t3.micro"
  }
} */

#This should be converted into set
variable "instances" {
  type = list
  default = ["mongodb", "redis"]
}

variable "zone_id" {
  default = "Z09458211UND50NAPU20U"  # from r53 aws
  
}

variable "domain_name" {
  default = "seshapudevops.online"   #your domain name
  
}