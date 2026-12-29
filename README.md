# Trust Check — проверка перед отправкой

Сверяет цены, площади, даты, телефоны и ссылки в готовом тексте с исходными
источниками, помечает расхождения и проверяет объявление по чек-листу готовности
к отправке. Работает офлайн, без сети и внешних API.

## Установка

```bash
npx -y skills add Stason1985/trust-check
```

или вручную: скопируй папку `skills/trust-check` в `~/.claude/skills/trust-check/` и выполни
`python3 skills/trust-check/scripts/trust_check.py --demo`.

## Использование

Скилл — это инструкция для агента плюс готовый скрипт. Агент читает `SKILL.md`
и вызывает скрипт, когда задача совпадает с описанием.

- CLI: `python3 skills/trust-check/scripts/trust_check.py --help`
- Оффлайн-демо: `python3 skills/trust-check/scripts/trust_check.py --demo`
- MCP: `https://spru-skills-mcp.spru.run/mcp/trust-check/mcp`
- npm: `npx -y @szhmi/trust-check-spru`

## Что делает

```bash
python3 skills/trust-check/scripts/trust_check.py --text draft.md --sources src/ --out report/
```

Находит в тексте все проверяемые утверждения и сверяет их с источниками:
совпало / расхождение / нет в источнике. Отдельно проверяет телефон, ссылки
и даты. Дополнительно даёт чек-лист готовности объявления: число фото, отсутствие
телефона, ссылок и ников в описании, наличие призыва к действию.

Код выхода `2`, если найдено расхождение — текст нельзя отправлять как есть.

## MCP-сервер

- Endpoint: `POST https://spru-skills-mcp.spru.run/mcp/trust-check/mcp` (Streamable HTTP)
- Авторизация: ключ не требуется; лимит 60 запросов в минуту на IP
- Инструменты: `trust_check_run, trust_check_demo, trust_check_health`

## Требования

Python 3.12, стандартная библиотека. Сеть не нужна.

## Лицензия

MIT © Stas Shakun / S.T.
