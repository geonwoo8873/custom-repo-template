#!/usr/bin/env bash

set -euo pipefail

#### 파이프라인 실행 중 발생하는 문구 (에러, 경고, 정보, 성공 메시지)
fail() {
  echo "::error::$1"
  exit 1
}

warn() {
  echo "::warning::$1"
}

info() {
  echo "::notice::$1"
}

success() {
  echo "::success::$1"
}

#### 필수 명령어 확인
require_command() {
  local command_name="$1"
  if ! command -v "$command_name" >/dev/null 2>&1; then
    fail "Required command not found: $command_name"
  fi
}

#### JSON 처리 및 HTTP 요청에 필요한 명령어 확인
require_command jq
require_command curl