```text
terraform-project/
├── environments/              # Окремі папки для кожного середовища (ізольовані state-файли)
│   ├── dev/
│   │   ├── main.tf            # Виклик модулів (звідси посилаємось на ../../modules/datastream)
│   │   ├── variables.tf       # Оголошення змінних для dev
│   │   ├── outputs.tf         # Вихідні дані для dev
│   │   ├── terraform.tfvars   # Значення змінних конкретно для dev (наприклад, 2 тестові стріми)
│   │   └── backend.tf         # Налаштування збереження state-файлу (наприклад, у GCS бакеті)
│   ├── stage/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   ├── terraform.tfvars
│   │   └── backend.tf
│   └── prod/
│       ├── main.tf
│       ├── variables.tf
│       ├── outputs.tf
│       ├── terraform.tfvars
│       └── backend.tf
└── modules/                   # Спільні шаблони для всіх середовищ
    └── datastream/            # Один універсальний модуль
        ├── main.tf            # Опис ресурсів google_datastream_stream тощо
        ├── variables.tf       # Вхідні змінні модуля
        └── outputs.tf         # Вихідні дані модуля (ID стріму, статус)
```
