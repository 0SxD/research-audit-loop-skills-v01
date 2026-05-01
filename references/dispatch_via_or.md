# dispatch_via_or.md

Reference description of the shell-out dispatch pattern that both
skills in this bundle assume. The pattern is host-agnostic: any
environment with a shell, an HTTP client, and an OpenRouter API key
can implement it.

## The pattern

```
1. Set the OpenRouter API key as an environment variable.
2. Build a JSON request body with model, max_tokens, and messages.
3. POST to https://openrouter.ai/api/v1/chat/completions with the
   Authorization header set to "Bearer <key>".
4. Parse the response: choices[0].message.content is the clean text.
5. Optionally capture usage metadata (cost, provider, finish_reason)
   from the same response.
```

This is the OpenAI-compatible skin of OpenRouter. It works uniformly
across all OpenRouter models, including reasoning models that put
their answer in thinking blocks under the alternative Anthropic skin.

## Why this skin and not the Anthropic skin

OpenRouter exposes two API protocols:

- The OpenAI skin at `/api/v1/chat/completions` returns the
  assistant response in `choices[0].message.content` as plain text.
- The Anthropic skin at `/api/v1/messages` returns the response in
  Anthropic Messages format with content blocks.

Reasoning models (kimi-k2-thinking, deepseek-r1 family, others)
return their answer inside `thinking` blocks under the Anthropic
skin. CLI tools that expect a `text` block filter the response to
empty. The OpenAI skin returns flat text and is unaffected.

For non-thinking models (Anthropic mirrors, deepseek-v4-pro,
minimax-m2.7, kimi-k2.6), both skins work. For thinking models, only
the OpenAI skin works reliably for shell-out capture.

## Reference shell wrapper

A bash equivalent of the pattern, for portability:

```
#!/usr/bin/env bash
set -euo pipefail

MODEL="${1:?model slug required}"
PROMPT_FILE="${2:?prompt file required}"
OUT_FILE="${3:?output file required}"
MAX_TOKENS="${MAX_TOKENS:-8000}"

if [ -z "${OPENROUTER_API_KEY:-}" ]; then
  echo "OPENROUTER_API_KEY must be set" >&2
  exit 2
fi

PROMPT="$(cat "$PROMPT_FILE")"
BODY="$(jq -n \
  --arg model "$MODEL" \
  --argjson max_tokens "$MAX_TOKENS" \
  --arg prompt "$PROMPT" \
  '{model: $model, max_tokens: $max_tokens, messages: [{role: "user", content: $prompt}]}')"

curl -s "https://openrouter.ai/api/v1/chat/completions" \
  -H "Authorization: Bearer $OPENROUTER_API_KEY" \
  -H "Content-Type: application/json" \
  -d "$BODY" \
  | jq -r '.choices[0].message.content' \
  > "$OUT_FILE"
```

Usage:

```
export OPENROUTER_API_KEY="<your-openrouter-key>"
bash dispatch.sh \
  moonshotai/kimi-k2-thinking \
  prompt.md \
  response.md
```

A more featureful PowerShell version (with metadata capture) is
described in the architect's session notes. Both implementations
follow the same protocol.

## Slug verification before billing

Before dispatching to any non-Anthropic OR slug, verify the slug
exists by querying the live model list:

```
curl -s "https://openrouter.ai/api/v1/models" \
  -H "Authorization: Bearer $OPENROUTER_API_KEY" \
  | jq -r '.data[].id' \
  | grep -F "<your-slug>"
```

A non-empty result confirms the slug is current. Drift between
documentation and the live model list does happen.

## Cost capture

The same response that returns `choices[0].message.content` also
returns `usage` with token counts and `usage.cost` with a USD value.
Capture this for every dispatch to enforce the cost ceiling in the
research_loop skill.

## Failure handling

- HTTP 401: API key invalid or expired.
- HTTP 402: insufficient credits on the OpenRouter account.
- HTTP 429: rate limited; retry with exponential backoff.
- HTTP 500 / 502: provider-side error; retry once, then surface.
- Empty `choices[0].message.content`: rare, treat as transient
  failure; retry once.

End dispatch_via_or.
