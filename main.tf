/*
# ------------------------
# VPC Peering Connection
# ------------------------
resource "aws_vpc_peering_connection" "peer" {
  vpc_id      = aws_vpc.main.id
  peer_vpc_id = aws_vpc.sai01_vpc.id
  auto_accept = true

  tags = {
    Name = "VPC-A-to-VPC-B-Peering"
  }
}
*/