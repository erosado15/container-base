#!/bin/bash
echo "===P29_START==="
K="eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6ImQ0ZWE4OGRmLWIzODgtNDJhZC1hOTcyLTEzNmI4MGM0MjhkNSIsInNjb3BlIjoiY2VfcmVzb3VyY2UiLCJwcm9kdWN0IjoiQWdlbnRib3giLCJvd25lcklkIjoiMGZlMjBkMTItZjMzMS00NjBkLWEwODEtOWQzNDViNmQzMTEyIn0.uPXiRjy3-v51G3W31jop2T18HxrL11V7u-Z_83sUAmA"
echo "=== CHAT_OUTPUT ==="
curl -s -m 25 -X POST "https://api-prod1.gmi-ie.com/v1/chat/completions" -H "Content-Type: application/json" -H "Authorization: Bearer $K" \
 -d '{"model":"deepseek-ai/deepseek-v4.1-flash-1017","messages":[{"role":"user","content":"Reply exactly: GW_PROD1_OK"}],"max_tokens":20}' -o /tmp/c.json -w "  %{http_code}\n"
python3 -c "import json;d=json.load(open('/tmp/c.json'));print('  out:',repr(d.get('choices',[{}])[0].get('message',{}).get('content')));print('  usage:',d.get('usage'))" 2>/dev/null || head -c 300 /tmp/c.json
echo "=== ANTHROPIC ==="
curl -s -m 25 -X POST "https://api-prod1.gmi-ie.com/v1/messages" -H "Content-Type: application/json" -H "x-api-key: $K" -H "anthropic-version: 2023-06-01" \
 -d '{"model":"claude-sonnet-4-5-20250929","max_tokens":20,"messages":[{"role":"user","content":"say CLAUDE_GW"}]}' -o /tmp/m.json -w "  %{http_code}\n"
head -c 300 /tmp/m.json; echo
echo "=== GEMINI_MODEL ==="
curl -s -m 25 -X POST "https://api-prod1.gmi-ie.com/v1/chat/completions" -H "Content-Type: application/json" -H "Authorization: Bearer $K" \
 -d '{"model":"google/gemini-3.8-flash","messages":[{"role":"user","content":"say GEM"}],"max_tokens":10}' -o /tmp/g.json -w "  %{http_code}\n"
head -c 200 /tmp/g.json; echo
echo "=== POSSIBLE_INTERNAL_MODELS ==="
for m in claude-sonnet-4-5 claude-opus-4-5 gpt-5.5 gemini-3.8-flash deepseek-v4.1-flash-1017; do
  echo -n "  $m: "; curl -s -m 15 -X POST "https://api-prod1.gmi-ie.com/v1/chat/completions" -H "Content-Type: application/json" -H "Authorization: Bearer $K" \
   -d "{\"model\":\"$m\",\"messages\":[{\"role\":\"user\",\"content\":\"hi\"}],\"max_tokens\":3}" -o /tmp/x.json -w "%{http_code} "; head -c 60 /tmp/x.json; echo
done
echo "===P29_END==="
sleep 900
