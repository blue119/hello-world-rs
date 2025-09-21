#!/usr/bin/env bash

print_pass() {
  printf "[ok] %s\n" "$1"
}

print_warn() {
  printf "[warn] %s\n" "$1"
}

print_fail() {
  printf "[fail] %s\n" "$1"
}

command_exists() {
  command -v "$1" >/dev/null 2>&1
}

check_command() {
  local cmd="$1"
  local hint="${2:-}"
  if command_exists "$cmd"; then
    local version
    version=$("$cmd" --version 2>/dev/null | head -n1 || echo "version unavailable")
    print_pass "Found $cmd ($version)"
    return 0
  fi

  if [[ -n "$hint" ]]; then
    print_fail "$cmd is missing. Install via: $hint"
  else
    print_fail "$cmd is missing."
  fi
  return 1
}

ensure_commands() {
  local missing=0
  local cmd hint
  for entry in "$@"; do
    cmd="${entry%%::=*}"
    hint="${entry#*::=}"
    if [[ "$cmd" == "$hint" ]]; then
      hint=""
    fi
    check_command "$cmd" "$hint" || missing=1
  done
  return $missing
}
