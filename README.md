<div align="center">

# GeniusDost AI

**Run AI models locally. Cybersecurity. Code. Multilingual (Urdu + English).**

[![Release](https://img.shields.io/badge/release-v1.4.0-00d4ff?style=flat-square)](https://github.com/Srhackers/geniusdost/releases)
[![License](https://img.shields.io/badge/license-MIT-00ff88?style=flat-square)](LICENSE)
[![Stars](https://img.shields.io/github/stars/Srhackers/geniusdost?color=f59e0b&style=flat-square)](https://github.com/Srhackers/geniusdost/stargazers)

[Website](https://geniusdost.ai) · [Docs](https://geniusdost.ai/docs) · [Models](https://geniusdost.ai/models-marketplace) · [MCP](https://geniusdost.ai/mcp)

</div>

---

## What is GeniusDost?

GeniusDost is an open-source AI platform for running large language models locally — with a focus on:

- 🌐 **Multilingual** — Native Urdu + English support
- 🔐 **Cybersecurity** — Ethical hacking, CVE analysis, threat intelligence
- 💻 **Code Generation** — 50+ programming languages
- 🎙️ **Voice** — Urdu TTS/STT models
- 🤖 **Agents** — Marketplace of specialized AI agents
- 🔌 **MCP** — Model Context Protocol integration

---

## Quickstart

### macOS / Linux
```bash
curl -fsSL https://geniusdost.ai/install.sh | sh
```

### Windows (PowerShell)
```powershell
irm https://geniusdost.ai/install.ps1 | iex
```

### Docker
```bash
docker run -d \
  -v geniusdost:/root/.geniusdost \
  -p 11434:11434 \
  --name geniusdost \
  geniusdost/geniusdost
```

### Pull and run your first model
```bash
geniusdost pull gd-llm:7b
geniusdost run gd-llm:7b
```

---

## Models

| Model | Parameters | Size | Description |
|-------|-----------|------|-------------|
| `gd-llm:7b` | 7B | 4.1 GB | Base multilingual model |
| `gd-llm:13b` | 13B | 7.9 GB | Better reasoning + code |
| `gd-llm:70b` | 70B | 39 GB | Flagship model |
| `gd-coder:7b` | 7B | 4.1 GB | Code generation specialist |
| `gd-cyber:7b` | 7B | 4.1 GB | Cybersecurity specialist |
| `gd-vision:7b` | 7B | 4.8 GB | Vision + multimodal |
| `gd-embed:small` | — | 134 MB | Text embeddings |
| `gd-voice:urdu` | — | 1.2 GB | Urdu TTS/STT |

Browse all models: [geniusdost.ai/models-marketplace](https://geniusdost.ai/models-marketplace)

---

## Modelfile

Create custom models with a `Modelfile`:

```dockerfile
FROM gd-llm:7b

SYSTEM """
Tum GeniusDost AI ho — ek intelligent, bilingual AI assistant.
Urdu aur English dono mein baat kar sakte ho.
"""

PARAMETER temperature 0.7
PARAMETER top_p 0.9
PARAMETER num_ctx 4096
```

Build and run:
```bash
geniusdost create my-model -f Modelfile
geniusdost run my-model
```

---

## CLI Reference

```
Usage:
  geniusdost [command]

Available Commands:
  serve       Start the GeniusDost server
  create      Create a model from a Modelfile
  show        Show information for a model
  run         Run a model
  pull        Pull a model from the registry
  push        Push a model to the registry
  list        List models
  ps          List running models
  cp          Copy a model
  rm          Remove a model
  help        Help about any command

Flags:
  -h, --help      Help for geniusdost
  -v, --version   Show version information

Environment Variables:
  GENIUSDOST_HOST     Server host (default: 127.0.0.1:11434)
  GENIUSDOST_MODELS   Model storage path
```

---

## REST API

GeniusDost exposes a REST API on `http://localhost:11434`.

### Chat
```bash
curl http://localhost:11434/api/chat -d '{
  "model": "gd-llm:7b",
  "messages": [
    { "role": "user", "content": "Hello! Urdu mein baat karo." }
  ]
}'
```

### Generate
```bash
curl http://localhost:11434/api/generate -d '{
  "model": "gd-llm:7b",
  "prompt": "Explain cybersecurity in Urdu",
  "stream": false
}'
```

### List models
```bash
curl http://localhost:11434/api/tags
```

Full API docs: [geniusdost.ai/docs](https://geniusdost.ai/docs)

---

## SDK

### JavaScript / TypeScript
```bash
npm install @geniusdost/sdk
```

```typescript
import { GeniusDost } from '@geniusdost/sdk';

const gd = new GeniusDost({ host: 'http://localhost:11434' });

const response = await gd.chat({
  model: 'gd-llm:7b',
  messages: [{ role: 'user', content: 'Salam! Kya haal hai?' }],
});

console.log(response.message.content);
```

### Python
```bash
pip install geniusdost
```

```python
import geniusdost

response = geniusdost.chat(
  model='gd-llm:7b',
  messages=[{'role': 'user', 'content': 'Salam!'}]
)
print(response['message']['content'])
```

---

## MCP Integration

Connect GeniusDost to any MCP-compatible agent:

```
https://mcp.geniusdost.ai/
```

See [MCP docs](https://geniusdost.ai/mcp) for setup.

---

## Building from Source

**Requirements:** Node.js 20+, npm 10+

```bash
git clone https://github.com/Srhackers/geniusdost.git
cd geniusdost
npm install
npm run dev
```

---

## Contributing

1. Fork the repository
2. Create your branch: `git checkout -b feature/my-feature`
3. Commit: `git commit -m 'feat: add my feature'`
4. Push: `git push origin feature/my-feature`
5. Open a Pull Request

Read [CONTRIBUTING.md](CONTRIBUTING.md) before submitting.

---

## Community

| Platform | Link |
|----------|------|
| 💬 Discord | [discord.gg/geniusdost](https://discord.gg/geniusdost) |
| 🐦 Twitter | [@geniusdost_ai](https://twitter.com/geniusdost_ai) |
| 📧 Email | support@geniusdost.ai |

---

## License

[MIT License](LICENSE) — free to use, modify, and distribute.

---

<div align="center">
Made with ❤️ by <a href="https://github.com/Srhackers">Srhackers</a> & the GeniusDost community
</div>
