#!/usr/bin/env bash
set -uo pipefail

# ── SynaLog Full Test Suite ──────────────────────────────
#
# Usage (run from anywhere — the script cd's to the repo root):
#   shell/test.sh              Run all tests
#   shell/test.sh unit         Unit tests only (fast)
#   shell/test.sh golden       Golden reference tests only (parser + compiler)
#   shell/test.sh cli          CLI tests
#   shell/test.sh e2e          End-to-end tests against live SQL engines
#   shell/test.sh quick        Unit + parser golden (no SQL compilation)
#
# Python steps run through `uv run`, so the project virtualenv (.venv) provides
# every dev dependency — pytest, logica's sqlite UDFs, and the remote-engine
# drivers (psycopg/trino/presto/pyhive/clickhouse-connect/pymysql/google-cloud-bigquery) the e2e suite needs. The e2e step builds
# the extension into the venv and starts the engine containers via docker
# compose (PostgreSQL, Trino, Presto, a Spark Thrift Server standing in for
# Databricks, ClickHouse, MySQL and an emulator of BigQuery); see tests/e2e/conftest.py.

cd "$(dirname "$0")/.."

BOLD='\033[1m'
GREEN='\033[0;32m'
RED='\033[0;31m'
RESET='\033[0m'

pass() { echo -e "${GREEN}✓${RESET} $1"; }
fail() { echo -e "${RED}✗${RESET} $1"; }
header() { echo -e "\n${BOLD}═══ $1 ═══${RESET}\n"; }

MODE="${1:-all}"
EXIT_CODE=0

run_step() {
    local label="$1"
    shift
    if "$@" 2>&1; then
        pass "$label"
    else
        fail "$label"
        EXIT_CODE=1
    fi
}

# Build the synalog extension into the project venv (needed by the CLI and e2e
# suites, which import the compiled module). Idempotent.
build_into_venv() {
    [ -d .venv ] || uv venv
    uv run --with maturin maturin develop
}

# ── Unit tests ───────────────────────────────────────────
if [[ "$MODE" == "all" || "$MODE" == "unit" || "$MODE" == "quick" ]]; then
    header "Unit Tests"
    run_step "cargo test --lib" cargo test --lib
fi

# ── Parser golden tests ─────────────────────────────────
if [[ "$MODE" == "all" || "$MODE" == "golden" || "$MODE" == "quick" ]]; then
    header "Parser Golden Tests"
    run_step "parser_tests" cargo test --test parser_tests
fi

# ── Compiler golden tests + other integration suites ─────
if [[ "$MODE" == "all" || "$MODE" == "golden" ]]; then
    header "Compiler Golden Tests"
    run_step "compiler_tests" cargo test --test compiler_tests
    run_step "search_tests" cargo test --test search_tests
    run_step "verifier_tests" cargo test --test verifier_tests
    run_step "verus_proofs" cargo test --test verus_proofs
fi

# ── CLI tests ────────────────────────────────────────────
if [[ "$MODE" == "all" || "$MODE" == "cli" ]]; then
    header "CLI Tests"
    run_step "build synalog" build_into_venv
    run_step "pytest tests/cli" uv run pytest tests/cli -q
fi

# ── End-to-end tests against live engines ────────────────
if [[ "$MODE" == "all" || "$MODE" == "e2e" ]]; then
    header "End-to-End Tests (sqlite, duckdb, psql, trino, presto, spark, clickhouse, mysql, bigquery)"
    run_step "build synalog" build_into_venv
    run_step "engines up" docker compose -f tests/e2e/docker-compose.yml up -d --wait
    SYNALOG_E2E_REQUIRE="psql,trino,presto,databricks,clickhouse,mysql,bigquery" \
        run_step "pytest tests/e2e" uv run pytest tests/e2e -q
fi

# ── Summary ──────────────────────────────────────────────
echo ""
if [[ $EXIT_CODE -eq 0 ]]; then
    echo -e "${GREEN}${BOLD}All tests passed.${RESET}"
else
    echo -e "${RED}${BOLD}Some tests failed.${RESET}"
fi

exit $EXIT_CODE
