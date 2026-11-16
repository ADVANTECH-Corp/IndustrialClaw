---
schema_version: "1.0"
---

# Qwen3-0.6B NVFP4 Performance Benchmark

## Goal
Receive the explicitly selected Qwen3-0.6B-NVFP4.zip, verify integrity and delivery metadata, and measure official Prefill and Decode performance without reconversion or engine rebuilding.

## General Setting
- cycle: 1
- retry: 0

## Expected Outputs
- `outputs/benchmark-report.md`
- `outputs/benchmark-results.json`
- `outputs/raw-logs.zip`
- `outputs/report-snapshot.json`

## Execution Procedure

## Step 1
- name: Check environment
- prompt: Use benchmark-env to check the benchmark environment.
- execute: `python3 -B skills/benchmark-env/scripts/run.py environment`
- check: `python3 -B skills/benchmark-env/scripts/run.py check`
- on failure: stop

## Step 2
- name: Receive model
- prompt: Use model-input to receive and verify the model ZIP.
- execute: `python3 -B skills/model-input/scripts/run.py prepare --source shared/artifacts/handoff/edgellm-conversion-agent/Qwen3-0.6B-NVFP4.zip`
- check: `python3 -B skills/model-input/scripts/run.py check`
- on failure: stop

## Step 3
- name: Measure performance
- prompt: Use engine-benchmark to measure Prefill and Decode performance.
- execute: `python3 -B skills/engine-benchmark/scripts/run.py measure`
- check: `python3 -B skills/engine-benchmark/scripts/run.py check`
- on failure: stop

## Step 4
- name: Generate report
- prompt: Use benchmark-report to generate the benchmark report and result files.
- execute: `python3 -B skills/benchmark-report/scripts/run.py report`
- check: `python3 -B skills/benchmark-report/scripts/run.py check`
- on failure: stop

## Final Verification
- execute: `python3 -B skills/benchmark-verify/scripts/run.py final`
- success condition: Independently reread the ZIP, source and copy, metadata and hashes, engine, binary/plugin, commands, raw logs, CSV formulas, four outputs and historical snapshots. Success requires command exit 0, platform status done, and Final Verification passed with exit 0.
