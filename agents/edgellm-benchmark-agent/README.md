# edgellm-benchmark-agent

## Description

Measures the Prefill and Decode performance of a TensorRT engine on NVIDIA Thor.

> [!IMPORTANT]
> Verified only on **NVIDIA Thor**. The Docker image is built for Thor, and the engine must be converted on the same device. It is not expected to work on other NVIDIA GPUs or Jetson devices.

## Agent Resume

| Item | Content |
|---|---|
| Object | Measure the Prefill and Decode performance of a model ZIP produced by `edgellm-conversion-agent`, and generate a report. |
| Skills | `benchmark-env`: checks the runtime environment.<br>`model-input`: receives the model ZIP and verifies its integrity.<br>`engine-benchmark`: measures Prefill and Decode performance.<br>`benchmark-report`: generates the report and result files.<br>`benchmark-verify`: verifies all results during Final Verification. |
| Task | Qwen3-0.6B NVFP4 Performance Benchmark (`qwen3-0.6b-nvfp4-benchmark.md`) |
| Prerequisite | NVIDIA Thor. Run the [`edgellm-conversion-agent`](../edgellm-conversion-agent/) Task first. |
| Input | Edit Step 2 of the Task:<br>`--source <model ZIP from edgellm-conversion-agent>`|
| Output | `outputs/benchmark-report.md`<br>`outputs/benchmark-results.json`<br>`outputs/raw-logs.zip`<br>`outputs/report-snapshot.json` |
| Step | 4 Steps, 1 cycle: check environment → receive model → measure performance → generate report. |
| Error Handling | No retry configured; stops if any Step fails. |
| Verify | All Steps pass and Final Verification confirms the results and all four output files. |

## Supported Models

Only the LLMs listed for **Jetson AGX Thor** on NVIDIA's [TensorRT Edge-LLM Performance Benchmarks](https://nvidia.github.io/TensorRT-Edge-LLM/latest/user_guide/performance/performance-benchmarks.html) page are in scope, converted by [`edgellm-conversion-agent`](../edgellm-conversion-agent/). Models and precisions not listed there have not been verified and are not supported. VLMs are not supported.

## Contents

| File | Description |
|---|---|
| [`edgellm-benchmark-agent.zip`](edgellm-benchmark-agent.zip?raw=true) | Agent |
| [`qwen3-0.6b-nvfp4-benchmark.md`](qwen3-0.6b-nvfp4-benchmark.md?raw=true) | Task |

## Verified Models

- `openai/gpt-6.1-sol`
