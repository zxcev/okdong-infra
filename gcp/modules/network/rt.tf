resource "google_compute_route" "public" {
  project    = var.project_id
  name       = "${var.name_prefix}-public-route"
  network    = google_compute_network.it.self_link
  dest_range = "0.0.0.0/0"
  # Gateway로 egress traffic 외부 통신 가능
  next_hop_gateway = "default-internet-gateway"
}

# resource "google_compute_route" "private" {
#   name       = "${var.name_prefix}-private-route"
#   network    = google_compute_network.it.self_link
#   dest_range = "0.0.0.0/0"
#   # NAT로 egress traffic 외부 통신 가능
#   next_hop_gateway  = google_compute_router_nat.it.name
#   priority         = 1000
# }

# database route는 설정하지 않음. egress 불가하므로.
# route rule 추가하지 않아도 subnet 간 통신 가능

# GCP는 AWS와 달리 route table 생성 필요 없음
# route rule은 network 전체에 적용됨(region 단위)
