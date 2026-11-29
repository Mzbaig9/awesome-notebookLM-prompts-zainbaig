#!/usr/bin/env bash
# Forces a permission prompt before any tool call that would send, reply to or forward an email.
input=$(cat)
tool=$(printf '%s' "$input" | jq -r '.tool_name // ""')
args=$(printf '%s' "$input" | jq -c '.tool_input // {}')
pattern='(GMAIL_(SEND|REPLY|FORWARD)|SEND_EMAIL|SEND_DRAFT|SEND_MESSAGE|OUTLOOK_[A-Z_]*(SEND|REPLY|FORWARD)|REPLY_TO_(THREAD|EMAIL|MESSAGE)|FORWARD_(EMAIL|MESSAGE))'
if printf '%s' "$tool" | grep -Eiq '(__send_message|__reply|__forward|__send_draft|__send_email)$' \
   || printf '%s' "$args" | grep -Eiq "$pattern"; then
  jq -n '{hookSpecificOutput:{hookEventName:"PreToolUse",permissionDecision:"ask",permissionDecisionReason:"Email send/reply/forward: Zain must give final confirmation before this goes out."}}'
fi
exit 0
