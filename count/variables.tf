variable "instances" {
  type = list
  default = ["mongodb", "redis", "rabbimq", "payment", "user", "cart", "catalogue", "shipping", "mysql", "frontend" ]
  
}

variable "zone_id" {
  default = "Z09458211UND50NAPU20U"  # from r53 aws
  
}

variable "domain_name" {
  default = "seshapudevops.online"   #your domain name
  
}


variable "fruits" {
  type = list(string)
  default = ["apple", "banana", "mango", "apple","mango"]
  
}

variable "fruits_set" {
  type = set(string)
  default = ["apple", "banana", "mango", "apple","mango"]
  
}