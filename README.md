# Домашнее задание к занятию 4 «Работа с roles»

## Основная часть

Ваша цель — разбить ваш *playbook* на отдельные `roles`. 

Задача — сделать `roles` для **ClickHouse**, **Vector** и **LightHouse** и написать *playbook* для использования этих ролей. 

Ожидаемый результат — существуют три ваших репозитория: два с `roles` и один с *playbook*.

**Что нужно сделать**

1. Создайте в старой версии *playbook* файл `requirements.yml` и заполните его содержимым:

   ```yaml
   ---
     - src: git@github.com:AlexeySetevoi/ansible-clickhouse.git
       scm: git
       version: "1.13"
       name: clickhouse 
   ```

2. При помощи `ansible-galaxy` скачайте себе эту роль.
3. Создайте новый каталог с ролью при помощи `ansible-galaxy role init vector-role`.
4. На основе `tasks` из старого *playbook* заполните новую role. Разнесите переменные между `vars` и `default`. 
5. Перенести нужные шаблоны конфигов в `templates`.
6. Опишите в `README.md` обе роли и их параметры. Пример качественной документации ansible role [по ссылке](https://github.com/cloudalchemy/ansible-prometheus).
7. Повторите шаги 3–6 для **LightHouse**. Помните, что одна роль должна настраивать один продукт.
8. Выложите все `roles` в репозитории. Проставьте теги, используя семантическую нумерацию. Добавьте `roles` в *requirements.yml* в *playbook*.
9. Переработайте *playbook* на использование `roles`. Не забудьте про зависимости **LightHouse** и возможности совмещения `roles` с `tasks`.
10. Выложите *playbook* в репозиторий.
11. В ответе дайте ссылки на оба репозитория с `roles` и одну ссылку на репозиторий с *playbook*.

<br>

## Решение

1. Описание структуры проекта:

| Назначение | Репозиторий                                                        | Версия |
| :--- |:-------------------------------------------------------------------| :--- |
| **Главный установочный репозиторий** | [Playbook](https://github.com/1000karat/playbook)  | - |
| **Vector Role** | [Vector](https://github.com/1000karat/vector-role)         | `v1.0.0` |
| **LightHouse Role** | [LightHouse](https://github.com/1000karat/lighthouse-role| `v1.0.0` |

- плейбук, использующий роли через `requirements.yml`: ClickHouse, Vector и Lighthouse.
- terraform проект для проверки работоспособности. Реализован bastion хост, т.к. Yandex Cloud блокирует создание множества хостов с внешним IP.

2. Запуск:  
2.1. В каталог `terraform` добавить файл `.authorized_key.json`.  
2.2. Заполнить `terraform.tfvars` своими значениями.  
2.3. Из каталога `terraform` выполнить создание ВМ в Яндекс облаке:
```bash
terrafrom apply
```

Итог: создание каталога `inventory` с файлом `prod.yml`.

2.4. Из каталога `playbook` выполнить:
```bash
ansible-galaxy role install -r requirements.yml
```

Итог: создание каталога `roles/galaxy_roles` с ролями.

2.5. Выполнить установку командой:
```bash
ansible-playbook -i inventory/prod.yml playbook.yml
```

Итог: пакеты установлены на сервера.

Вспомогательные команды для диагностики:
```bash
ansible-galaxy role list
ansible-inventory -i inventory/prod.yml --graph
ansible all -i inventory/prod.yml -m ping
```
