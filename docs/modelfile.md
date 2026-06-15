# Modelfile Reference

A `Modelfile` defines how to create a GeniusDost model — similar to a Dockerfile.

## Instructions

### FROM (required)
```dockerfile
FROM gd-llm:7b
```

Available base models: `gd-llm:7b/13b/70b`, `gd-coder:7b/34b`, `gd-cyber:7b/13b`, `gd-vision:7b`, `gd-embed:small/large`, `gd-voice:urdu`

### SYSTEM
```dockerfile
SYSTEM """
You are a helpful assistant.
"""
```

### PARAMETER

| Parameter | Description | Default |
|-----------|-------------|---------|
| `temperature` | Creativity (0.0–1.0) | `0.7` |
| `top_p` | Nucleus sampling | `0.9` |
| `top_k` | Top-k sampling | `40` |
| `num_ctx` | Context window | `4096` |
| `num_predict` | Max output tokens | `2048` |
| `repeat_penalty` | Penalize repetition | `1.1` |
| `stop` | Stop sequences | — |

### LABEL
```dockerfile
LABEL author="your-name"
LABEL version="1.0.0"
```

## Examples

### Urdu Assistant
```dockerfile
FROM gd-llm:7b
SYSTEM "Tum ek helpful Urdu AI assistant ho."
PARAMETER temperature 0.7
PARAMETER num_ctx 4096
```

### Code Assistant
```dockerfile
FROM gd-coder:7b
SYSTEM "You are an expert programmer. Help with code generation and debugging."
PARAMETER temperature 0.2
PARAMETER num_ctx 8192
```

### Cybersecurity Expert
```dockerfile
FROM gd-cyber:13b
SYSTEM """
You are an ethical cybersecurity expert.
Help with CVE analysis, penetration testing guidance, and threat modeling.
Educational use only.
"""
PARAMETER temperature 0.3
PARAMETER num_ctx 8192
```

## Build & Run
```bash
geniusdost create my-model -f Modelfile
geniusdost run my-model
geniusdost list
geniusdost rm my-model
```
