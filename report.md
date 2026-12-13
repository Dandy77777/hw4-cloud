# ДЗ-4: облака

**ФИО:** Белоусов Даниил Георгиевич 2614
**Облако:** Yandex Cloud
**Ожидаемая оценка:** 6
**Ожидаемые Terraform-бонусы:** уровень 6 (+1)

Зарегистрирован аккаунт Yandex Cloud

![Консоль Yandex Cloud](screenshots/l4-console.png)

---

## сеть, подсеть, ВМ (Terraform)

Вся инфраструктура уровня описана в `level6/` (команды — в `level6/README.md`).

| Ресурс              | Значение                         |
| ------------------- | -------------------------------- |
| Сеть                | `hw4-net`                        |
| Подсеть             | `hw4-subnet-a`, **10.10.1.0/24** |
| ВМ                  | `hw4-vm-1`                       |
| Внутренний IP ВМ    | **10.10.1.31**                   |
| Внешний IP ВМ       | **89.169.158.49**                |
| Группа безопасности | группа сети по умолчанию         |
Свою группу безопасности создать не удалось: облако запрещает добавлять входящие правила (ошибка `PermissionDenied: Permission denied to add ingress rule to security group`, воспроизводится и под владельцем облака). Поэтому ВМ подключена к группе безопасности сети по умолчанию.
Вход на ВМ — только по SSH-ключу.

### Скриншоты

![Сеть hw4-net и её подсеть hw4-subnet-a (10.10.1.0/24)](screenshots/l6-network.png)
![Подсеть hw4-subnet-a](screenshots/l6-subnet.png)
![ВМ hw4-vm-1 (Running)](screenshots/l6-vm-overview.png)
![ВМ: сетевой интерфейс в подсети hw4-subnet-a](screenshots/l6-vm.png)

### Подключение по SSH и команды

![SSH](screenshots/l6-ssh.png)

```
$ ssh -i ~/.ssh/hw4 ubuntu@89.169.158.49
...
ubuntu@hw4-vm-1:~$ hostname
hw4-vm-1
ubuntu@hw4-vm-1:~$ ip -brief address
lo               UNKNOWN        127.0.0.1/8 ::1/128
eth0             UP             10.10.1.31/24 metric 100 fe80::d20d:1cff:fe51:90aa/64
```
