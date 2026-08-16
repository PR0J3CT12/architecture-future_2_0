# Файл key.json (авторизованный ключ сервисного аккаунта) не должен
# попадать в публичный репозиторий: он уже добавлен в .gitignore.

cloud_id    = "b1ghmt9jbf5thp4sruvp"
folder_id   = "b1gu1f35oh9c6av1068v"
zone        = "ru-central1-a"
sa_key_file = "key.json"

network_name = "ai-domain-network"
subnet_cidr  = "10.10.0.0/24"

vm_name          = "ai-domain-pilot-vm"
vm_platform      = "standard-v3"
vm_cores         = 2
vm_memory        = 4
vm_core_fraction = 20

boot_disk_type = "network-hdd"
boot_disk_size = 20
image_family   = "ubuntu-2204-lts"

ssh_public_key_path = "C:/Users/Nick/.ssh/id_rsa.pub"
