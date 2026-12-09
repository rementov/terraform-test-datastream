```text
terraform-project/
├── main.tf              # Тут ви викликаєте модуль двічі
├── variables.tf         # Змінні для основного проекту
├── outputs.tf           # Вихідні дані
├── terraform.tfvars     # Конкретні значення (імена, паролі, регіони)
└── modules/
    └── datastream/      # Один спільний модуль для всіх Datastream
        ├── main.tf      # Опис ресурсів google_datastream_stream, connection_profile тощо
        ├── variables.tf # Вхідні змінні (ім'я стріму, джерело, призначення)
        └── outputs.tf   # Вихідні дані (наприклад, ID створеного стріму)
```
