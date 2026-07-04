resource "aws_vpc" "this" {
  cidr_block           = var.cidr_block
  enable_dns_hostnames = true
 
  tags = {
    Name = "${var.name}-vpc"
  }
}
resource "aws_subnet" "public" {
  count = length(var.public_subnets)
 
  vpc_id            = aws_vpc.this.id
  cidr_block        = var.public_subnets[count.index]
  availability_zone = var.azs[count.index]
 
  tags = {
    Name = "${var.name}-public-${count.index + 1}"
  }
} 
