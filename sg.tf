# expense-dev-mysql
resource "aws_security_group" "main" {
  name        = local.sg_final_name
  description = var.sg_description
  vpc_id      = var.vpc_id

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  tags = merge(
    var.common_tags,
    var.sg_tags,
    {
        Name = local.sg_final_name
    }
  )

}









# resource "aws_security_group" "security_group" {
#   name = "${var.project_name}-${var.environment}-${var.sg_name}"
#   description = "Security group for ${var.project_name} in ${var.environment} environment"
#   vpc_id = var.vpc_id


#   dynamic "ingress" {
#     for_each = var.ingress
#     content {
#       from_port   = ingress.value.from_port
#       to_port     = ingress.value.to_port
#       protocol    = ingress.value.protocol
#       cidr_blocks = ingress.value.cidr_blocks
#     }
#   }

#   egress {
#     from_port   = 0
#     to_port     = 0
#     protocol    = "-1"
#     cidr_blocks = ["0.0.0.0/0"]
#   }

#     tags = {
#         Name        = "${var.project_name}-${var.environment}-sg"
#         Environment = var.environment
#     }
# }