# Slash Commands

## Model Switching
| Command | Effect |
|---|---|
| `/model flash` | Switch to Gemini 3 Flash Preview (fast, default) |
| `/model pro` | Switch to Gemini 3 Pro Preview (deeper reasoning) |

Aliases configured in `data/openclaw.json` under `agents.defaults.models`.

## Tone
| Command | Effect |
|---|---|
| `/set-tone` | Show tone options |
| `/set-tone direct` | Blunt, fast, no filler |
| `/set-tone energized` | High-energy co-founder mode |
| `/set-tone coach` | Steady, encouraging |

## Skills
| Command | Effect |
|---|---|
| `/configure-agent` | Interview + generate configs for a new ClawBot |

## OC Built-ins
| Command | Effect |
|---|---|
| `/status` | Session status (model, tokens, cost) |
| `/new` or `/reset` | Reset the session |
| `/compact` | Compact session context |
| `/verbose on\|off` | Toggle verbose mode |
| `/usage off\|tokens\|full` | Per-response usage footer |
