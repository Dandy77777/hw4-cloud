# Уровень 6 — сеть, подсеть, ВМ (Terraform)

Создаёт: VPC `hw4-net`, подсеть `hw4-subnet-a` (10.10.1.0/24, ru-central1-a),
группу безопасности `hw4-sg-vm` (SSH только с моего IP), прерываемую ВМ `hw4-vm-1`
(Ubuntu 22.04, 2 vCPU 20%, 1 ГБ) с публичным IP.

## Подготовка
```
cp terraform.tfvars.example terraform.tfvars
# вписать sa_key_file, cloud_id, folder_id, my_ip_cidr
```

## Запуск
```
terraform init
terraform plan
terraform apply
```

## Проверка
```
ssh -i ~/.ssh/hw4 ubuntu@$(terraform output -raw vm_external_ip)
hostname
ip -brief address
```

## Удаление
```
terraform destroy
```

## Замечание про группы безопасности
В облаке действует ограничение: создание ingress-правил в группах безопасности
запрещено (`PermissionDenied: Permission denied to add ingress rule to security group`)