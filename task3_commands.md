# 1. Вывод списка ресурсов
terraform state list

# 2. Удаление модулей из стейта
terraform state rm module.vpc_dev
terraform state rm module.marketing_vm
terraform state rm module.analytics_vm

# 3. Импорт ресурсов обратно (с правильными ID)
terraform import module.vpc_dev.yandex_vpc_network.this enp8pjt4vb8ttgps38f3
terraform import module.vpc_dev.yandex_vpc_subnet.this e9bin0p9n4mdj34crqam
terraform import 'module.marketing_vm.yandex_compute_instance.vm[0]' fhmkq9c8vo3qdq4dmkmg
terraform import 'module.analytics_vm.yandex_compute_instance.vm[0]' fhmdhngp3ne5mghkrb26

# 4. Проверка плана (после обновления флага)
terraform plan
