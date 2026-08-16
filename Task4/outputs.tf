output "network_id" {
  description = "Идентификатор созданной VPC-сети"
  value       = yandex_vpc_network.ai_domain_network.id
}

output "subnet_id" {
  description = "Идентификатор созданной подсети"
  value       = yandex_vpc_subnet.ai_domain_subnet.id
}

output "vm_internal_ip" {
  description = "Внутренний IP-адрес виртуальной машины"
  value       = yandex_compute_instance.ai_domain_vm.network_interface.0.ip_address
}

output "vm_external_ip" {
  description = "Внешний IP-адрес виртуальной машины (NAT)"
  value       = yandex_compute_instance.ai_domain_vm.network_interface.0.nat_ip_address
}
