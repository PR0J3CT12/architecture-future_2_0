variable "sa_key_file" {
  description = "Путь к JSON-файлу авторизованного ключа сервисного аккаунта Yandex Cloud"
  type        = string
  default     = "key.json"
}

variable "cloud_id" {
  description = "Идентификатор облака в Yandex Cloud"
  type        = string
}

variable "folder_id" {
  description = "Идентификатор каталога (folder) в Yandex Cloud"
  type        = string
}

variable "zone" {
  description = "Зона доступности для размещения ресурсов"
  type        = string
  default     = "ru-central1-a"
}

variable "network_name" {
  description = "Имя VPC-сети для тестового окружения домена ИИ-сервисов"
  type        = string
  default     = "ai-domain-network"
}

variable "subnet_cidr" {
  description = "CIDR подсети внутри созданной VPC-сети"
  type        = string
  default     = "10.10.0.0/24"
}

variable "vm_name" {
  description = "Имя виртуальной машины"
  type        = string
  default     = "ai-domain-pilot-vm"
}

variable "vm_platform" {
  description = "Платформа виртуальной машины Yandex Cloud"
  type        = string
  default     = "standard-v3"
}

variable "vm_cores" {
  description = "Количество vCPU виртуальной машины"
  type        = number
  default     = 2
}

variable "vm_memory" {
  description = "Объем оперативной памяти виртуальной машины, ГБ"
  type        = number
  default     = 4
}

variable "vm_core_fraction" {
  description = "Гарантированная доля vCPU, процент"
  type        = number
  default     = 20
}

variable "boot_disk_type" {
  description = "Тип загрузочного диска"
  type        = string
  default     = "network-hdd"
}

variable "boot_disk_size" {
  description = "Размер загрузочного диска, ГБ"
  type        = number
  default     = 20
}

variable "image_family" {
  description = "Семейство публичного образа ОС в каталоге standard-images Yandex Cloud"
  type        = string
  default     = "ubuntu-2204-lts"
}

variable "ssh_public_key_path" {
  description = "Путь к публичному SSH-ключу для доступа к виртуальной машине"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}
