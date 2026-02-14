variable "aws_region" {
  default = "us-west-2"
}

variable "project_name" {
  default = "ecs-app"
}


variable "environment" {
  default = "dev"
}

//VPC

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "List of availability zones"
  type        = list(string)
  default     = ["us-west-2a", "us-west-2b"]
}

//ECS

variable "container_port" {
  description = "Port exposed by the container"
  type        = number
  default     = 8000
}


variable "ecs_task_cpu" {
  description = "Fargate task CPU units"
  type        = string
  default     = "256"
}

variable "ecs_task_memory" {
  description = "Fargate task memory in MB"
  type        = string
  default     = "512"
}

variable "desired_count" {
  description = "Number of ECS tasks to run"
  type        = number
  default     = 2
}


//DB

variable "db_name" {
  description = "Database name"
  type        = string
  default     = "attendancedb"
}

variable "db_username" {
  description = "Database master username"
  type        = string
  sensitive   = true
}

variable "db_password" {
  description = "Database master password"
  type        = string
  sensitive   = true
}

//R53

variable "health_check_path" {
  description = "Health check endpoint"
  type        = string
  default     = "/login"
}

variable "domain_name" {
  description = "Domain name for the application (tech-with-tobi.com)"
  type        = string
  default     = "tech-with-tobi.com"
}

variable "route53_zone_name" {
  description = "Route 53 hosted zone name (tech-with-tobi.com)"
  type        = string
  default     = "tech-with-tobi.com"
}

variable "create_route53_record" {
  description = "Whether to create Route 53 DNS record"
  type        = bool
  default     = false
}