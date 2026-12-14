# Задание 1. Анализ кода линтерами

## Ошибки TFLint:
1. `terraform_required_providers` — Отсутствует указание версии провайдеров (`template` и `yandex`) в блоке `required_providers`.
2. `terraform_module_pinned_source` — В вызовах модулей (`marketing_vm` и `analytics_vm`) используется `ref=main` вместо фиксированной версии (тега).

## Ошибки Checkov:
1. `CKV_TF_1` — Ensure Terraform module sources use a commit hash (Использовать хеш коммита для источника модуля).
2. `CKV_TF_2` — Ensure Terraform module sources use a tag with a version number (Использовать тег с номером версии для источника модуля).
