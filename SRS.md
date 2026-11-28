# Наборы правил sing-box (.srs)

Этот форк [kirilllavrov/geosite-builder](https://github.com/kirilllavrov/geosite-builder) дополнительно
собирает наборы правил sing-box: по одному файлу на каждую категорию из `geosite.db` исходного
репозитория. Файлы лежат в ветке [`rule-set`](../../tree/rule-set), их перечень — в
[`list.txt`](../../blob/rule-set/list.txt).

Ссылка на набор:

```
https://raw.githubusercontent.com/LaKardo/geosite-builder/rule-set/geosite-<категория>.srs
```

| Категория | Ссылка |
|-----------|--------|
| `category-ru` — российские домены | `https://raw.githubusercontent.com/LaKardo/geosite-builder/rule-set/geosite-category-ru.srs` |
| `category-whitelist` — белый список | `https://raw.githubusercontent.com/LaKardo/geosite-builder/rule-set/geosite-category-whitelist.srs` |
| `category-ads` — реклама | `https://raw.githubusercontent.com/LaKardo/geosite-builder/rule-set/geosite-category-ads.srs` |
| `private` — локальные имена | `https://raw.githubusercontent.com/LaKardo/geosite-builder/rule-set/geosite-private.srs` |

Зеркало через jsDelivr: `https://cdn.jsdelivr.net/gh/LaKardo/geosite-builder@rule-set/geosite-category-ru.srs`
(обновляется с задержкой до 12 часов).

## Использование

В AWG Manager ссылка вставляется как удалённый набор правил sing-box. В конфиге sing-box:

```json
{
  "route": {
    "rule_set": [
      {
        "tag": "geosite-category-ru",
        "type": "remote",
        "format": "binary",
        "url": "https://raw.githubusercontent.com/LaKardo/geosite-builder/rule-set/geosite-category-ru.srs"
      }
    ],
    "rules": [
      { "rule_set": "geosite-category-ru", "outbound": "direct" }
    ]
  }
}
```

## Сборка

Workflow [Build SRS](.github/workflows/build-srs.yml) запускается ежедневно в 03:30 UTC (после
исходной сборки в 02:00 UTC) и вручную. Он скачивает `geosite.db` из ветки `release` исходного
репозитория, собирает наборы скриптом `scripts/build-srs.sh` и публикует их в ветку `rule-set`,
если они изменились. Формат наборов — версия 2 (sing-box 1.10 и новее).

Остальные workflow исходного репозитория в форке отключены: им нужны его секреты.
