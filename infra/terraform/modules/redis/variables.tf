variable "project_name" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "public_subnet_ids" {
  type        = list(string)
  description = "IDs of the subnets to deploy Redis into"
}

variable "ecs_sg_id" {
  type = string
}
