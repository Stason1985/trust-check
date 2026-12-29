# Установка trust-check

## Вариант 1. skills-инсталлер

```bash
npx -y skills add Stason1985/trust-check
```

## Вариант 2. Вручную

```bash
git clone https://github.com/Stason1985/trust-check.git
cd trust-check
python3 skills/trust-check/scripts/trust_check.py --demo
```

## Вариант 3. MCP

```json
{
  "mcpServers": {
    "trust-check": {"url": "https://spru-skills-mcp.spru.run/mcp/trust-check/mcp"}
  }
}
```

## Проверка

```bash
python3 skills/trust-check/scripts/trust_check.py --help
python3 skills/trust-check/scripts/trust_check.py --demo
```

Если демо отработало — установка прошла.
