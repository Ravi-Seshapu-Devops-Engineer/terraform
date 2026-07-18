variable "ingress" {
  default = [
    {
      port = 22
      cidr_blocks = ["0.0.0.0/0"]
      description = "allwing port 22 from internet"
    },
    {
      port = 443
      cidr_blocks = ["0.0.0.0/0"]
      description = "allwing port 443 from internet"
    },
    {
      port = 3306
      cidr_blocks = ["0.0.0.0/0"]
      description = "allwing port 3306 from internet"
    }
  ]
  
}