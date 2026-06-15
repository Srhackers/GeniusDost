# API Reference

GeniusDost exposes a REST API on `http://localhost:11434` when running locally.

## Base URL

```
http://localhost:11434        # Local
https://api.geniusdost.ai    # Hosted (requires API key)
```

## Authentication (Hosted API)

```bash
curl https://api.geniusdost.ai/api/chat \
  -H "Authorization: Bearer YOUR_API_KEY" \
  -d '{"model": "gd-llm:7b", "messages": [...]}'
```

Get your API key: [geniusdost.ai/console](https://geniusdost.ai/console)

---

## Endpoints

### POST /api/chat
```json
{
  "model": "gd-llm:7b",
  "messages": [
    { "role": "user", "content": "Salam! Kya haal hai?" }
  ],
  "stream": false
}
```

### POST /api/generate
```json
{
  "model": "gd-llm:7b",
  "prompt": "Explain SQL injection",
  "stream": false
}
```

### GET /api/tags
List all downloaded models.

### POST /api/pull
```json
{ "name": "gd-llm:7b" }
```

### POST /api/embeddings
```json
{
  "model": "gd-embed:small",
  "prompt": "GeniusDost AI"
}
```

---

## Streaming

Set `"stream": true` to receive Server-Sent Events line by line.

---

## Error Codes

| Code | Description |
|------|-------------|
| 200 | Success |
| 400 | Bad request |
| 404 | Model not found |
| 500 | Server error |
