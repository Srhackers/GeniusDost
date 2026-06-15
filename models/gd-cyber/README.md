# gd-cyber

**GeniusDost Cybersecurity Model — Ethical Hacking + Threat Intelligence**

| Tag | Parameters | Size | Best For |
|-----|-----------|------|----------|
| `7b` | 7B | 4.1 GB | CVE analysis, pentest guidance |
| `13b` | 13B | 7.9 GB | Threat intel, OSINT |

## Pull

```bash
geniusdost pull gd-cyber:7b
```

## Modelfile Example

```dockerfile
FROM gd-cyber:7b
SYSTEM """
You are an ethical cybersecurity expert.
Help with CVE analysis, penetration testing guidance, and threat modeling.
Educational and authorized use only.
"""
PARAMETER temperature 0.3
PARAMETER num_ctx 8192
```

## ⚠️ Ethical Use Only

For educational and authorized security research only. Never use for unauthorized access.

## License

MIT
