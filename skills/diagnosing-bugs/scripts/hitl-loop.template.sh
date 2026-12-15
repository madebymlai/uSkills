#!/usr/bin/env bash
# Human-in-the-loop reproduction script template.
#
# For the agent:
#   1. Copy this file to a temp path (e.g. /tmp/repro-check.sh).
#   2. Set TITLE and WATCH_FOR, then edit the steps between the markers.
#   3. Ask the user to run `bash /tmp/repro-check.sh` in their terminal.
#   4. Read RESULT_FILE (default: /tmp/hitl-result.txt) once they finish.
#
# Helpers:
#   do_step    "<action>"              Prompt user to perform an action (never captured; use for logins)
#   ask_yn     VAR "<question>"        Ask a yes/no question (records "yes" or "no")
#   ask_choice VAR "<question>" A B…   Ask user to pick a numbered option (records chosen label)
#   ask_text   VAR "<question>"        Ask for a single-line observation (Enter to skip)
#   ask_paste  VAR "<question>"        Ask for multi-line text/errors (empty line to finish)
#
# Regular bash commands (resetting state, capturing local logs before/after a
# `do_step`, checking DB/files) can be interleaved directly between steps.

set -euo pipefail

RESULT_FILE="${RESULT_FILE:-/tmp/hitl-result.txt}"
STEP=0
CAPTURED_KEYS=()

if [[ ! -t 0 ]]; then
  printf 'Error: this script requires an interactive terminal.\n' >&2
  printf 'Ask the user to run: bash %s\n' "$0" >&2
  exit 1
fi

if [[ -t 1 && -z "${NO_COLOR:-}" ]]; then
  C_BOLD=$'\033[1m' C_DIM=$'\033[2m' C_CYAN=$'\033[36m' C_GREEN=$'\033[32m' C_YELLOW=$'\033[33m' C_RESET=$'\033[0m'
else
  C_BOLD='' C_DIM='' C_CYAN='' C_GREEN='' C_YELLOW='' C_RESET=''
fi

trap 'printf "\n%sCancelled.%s\n" "$C_YELLOW" "$C_RESET"; exit 130' INT

header() {
  local title="$1" watch_for="$2"
  printf '\n%s============================================================%s\n' "$C_CYAN" "$C_RESET"
  printf '  %sREPRO CHECK:%s %s\n' "$C_BOLD" "$C_RESET" "$title"
  printf '  %sWATCH FOR:  %s %s\n' "$C_BOLD" "$C_RESET" "$watch_for"
  printf '%s============================================================%s\n' "$C_CYAN" "$C_RESET"
  printf '  %sPress Enter to advance steps, or Ctrl-C anytime to cancel.%s\n' "$C_DIM" "$C_RESET"
}

do_step() {
  STEP=$((STEP + 1))
  printf '\n%s[%d] DO:%s %s\n' "$C_BOLD" "$STEP" "$C_RESET" "$1"
  printf '    %sPress Enter when done...%s ' "$C_DIM" "$C_RESET"
  read -r _
}

ask_yn() {
  local var="$1" question="$2" raw="" lower=""
  STEP=$((STEP + 1))
  printf '\n%s[%d] CHECK:%s %s\n' "$C_BOLD" "$STEP" "$C_RESET" "$question"
  while true; do
    printf '    [y/n]: '
    read -r raw
    lower=$(printf '%s' "$raw" | tr '[:upper:]' '[:lower:]')
    case "$lower" in
      y|yes) printf -v "$var" 'yes'; break ;;
      n|no)  printf -v "$var" 'no';  break ;;
      *)     printf '    %sPlease type y or n.%s\n' "$C_YELLOW" "$C_RESET" ;;
    esac
  done
  CAPTURED_KEYS+=("$var")
}

ask_choice() {
  local var="$1" question="$2"
  shift 2
  local options=("$@") i=0 pick=""
  STEP=$((STEP + 1))
  printf '\n%s[%d] CHOOSE:%s %s\n' "$C_BOLD" "$STEP" "$C_RESET" "$question"
  for i in "${!options[@]}"; do
    printf '    %s%d)%s %s\n' "$C_CYAN" "$((i + 1))" "$C_RESET" "${options[$i]}"
  done
  while true; do
    printf '    [1-%d]: ' "${#options[@]}"
    read -r pick
    if [[ "$pick" =~ ^[0-9]+$ ]] && (( pick >= 1 && pick <= ${#options[@]} )); then
      printf -v "$var" '%s' "${options[$((pick - 1))]}"
      break
    fi
    printf '    %sPlease enter a number from 1 to %d.%s\n' "$C_YELLOW" "${#options[@]}" "$C_RESET"
  done
  CAPTURED_KEYS+=("$var")
}

ask_text() {
  local var="$1" question="$2" answer=""
  STEP=$((STEP + 1))
  printf '\n%s[%d] NOTE:%s %s %s(Enter to skip)%s\n' "$C_BOLD" "$STEP" "$C_RESET" "$question" "$C_DIM" "$C_RESET"
  printf '    > '
  read -r answer
  printf -v "$var" '%s' "${answer:-none}"
  CAPTURED_KEYS+=("$var")
}

ask_paste() {
  local var="$1" question="$2" line="" buf=""
  STEP=$((STEP + 1))
  printf '\n%s[%d] PASTE:%s %s\n' "$C_BOLD" "$STEP" "$C_RESET" "$question"
  printf '    %s(Paste one or more lines; press Enter on an empty line when done, or immediately to skip)%s\n' "$C_DIM" "$C_RESET"
  while printf '    > ' && IFS= read -r line; do
    [[ -z "$line" ]] && break
    if [[ -z "$buf" ]]; then
      buf="$line"
    else
      buf="${buf}"$'\n'"${line}"
    fi
  done
  printf -v "$var" '%s' "${buf:-none}"
  CAPTURED_KEYS+=("$var")
}

write_results() {
  local out="" key="" val=""
  out+="TITLE=${TITLE}"$'\n'
  out+="WATCH_FOR=${WATCH_FOR}"$'\n'
  for key in "${CAPTURED_KEYS[@]}"; do
    val="${!key}"
    if [[ "$val" == *$'\n'* ]]; then
      out+="${key}<<EOF"$'\n'"${val}"$'\n'"EOF"$'\n'
    else
      out+="${key}=${val}"$'\n'
    fi
  done
  printf '%s' "$out" > "$RESULT_FILE"
  printf '\n%s============================================================%s\n' "$C_GREEN" "$C_RESET"
  printf '  %sDONE.%s Saved to %s\n' "$C_BOLD" "$C_RESET" "$RESULT_FILE"
  printf '  %sReply "done" to the agent (or paste the block below):%s\n' "$C_DIM" "$C_RESET"
  printf '%s============================================================%s\n' "$C_GREEN" "$C_RESET"
  printf '%s' "$out"
}

# --- edit below ---------------------------------------------------------

TITLE="Describe the bug check in one line"
WATCH_FOR="Describe the exact error or wrong behavior to look for"

header "$TITLE" "$WATCH_FOR"

do_step "Open the app at http://localhost:3000 and sign in."
ask_yn REPRODUCED "Click 'Export'. Did the bug happen?"
ask_choice OUTCOME "What happened after clicking 'Export'?" \
  "Nothing happened" \
  "Spinner hung forever" \
  "Error banner appeared" \
  "Downloaded wrong or empty file"
ask_paste ERROR_MSG "Paste any error message or console output, if shown."

# --- edit above ---------------------------------------------------------

write_results
