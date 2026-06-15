# gd-llm

**GeniusDost Base Language Model — Multilingual (Urdu + English)**

| Tag | Parameters | Size | Best For |
|-----|-----------|------|----------|
| `7b` | 7B | 4.1 GB | Fast, everyday tasks |
| `13b` | 13B | 7.9 GB | Better reasoning, code |
| `70b` | 70B | 39 GB | Best quality, complex tasks |

## Pull

```bash
geniusdost pull gd-llm:7b
```

## Modelfile Example

```dockerfile
FROM gd-llm:7b
SYSTEM "Tum ek helpful AI assistant ho jo Urdu aur English mein baat kar sakta hai."
PARAMETER temperature 0.7
PARAMETER num_ctx 4096
```

## License

MIT
