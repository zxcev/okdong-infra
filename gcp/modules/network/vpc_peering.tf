# GCP Managed SQL은 기본적으로 특정 subnet에 연결되지 않음
# GCP Managed Network에 존재하며 public ip address를 통해 접근 가능
# public networking을 막고, vpc peering을 통해 내부 통신만 가능케 하여 AWS와 유사하게 동작 가능
#
# NAT 등은 사용할 수 없고 그저 내부 vpc 대역으로만 통신 가능
# VPC Peering 설정 시, 자동으로 Routing table이 생성 되어 vpc와 통신이 가능한 것
# 수동 Routing Table 설정은 필요 없음
#
# Project에서 Service neworking 활성화 필요
resource "google_compute_global_address" "private_ip_range" {
  provider = google-beta
  project  = var.project_id

  name          = "${var.name_prefix}-private-ip-range"
  purpose       = "VPC_PEERING"
  address_type  = "INTERNAL"
  prefix_length = var.network_bits
  network       = google_compute_network.it.id
}

# 1 Network에 1개만 생성 가능
resource "google_service_networking_connection" "private_vpc_connection" {
  provider = google-beta

  network = google_compute_network.it.id
  # 모든 managed network 상의 service가 vpc peering 가능하도록 설정
  service = "servicenetworking.googleapis.com"
  reserved_peering_ranges = [
    google_compute_global_address.private_ip_range.name
  ]
}
