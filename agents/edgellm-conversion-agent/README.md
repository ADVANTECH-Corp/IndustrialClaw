# edgellm-conversion-agent

## Description

Converts a supported Hugging Face model into a verified TensorRT engine on NVIDIA Thor.

> [!IMPORTANT]
> Verified only on **NVIDIA Thor**. The Docker image and the TensorRT engine are built for Thor and are not expected to work on other NVIDIA GPUs or Jetson devices.

## Agent Resume

| Item | Content |
|---|---|
| Object | Convert a Hugging Face model to a TensorRT engine, verify it with inference, and deliver it as a model ZIP. |
| Skills | `conversion-env`: prepares and checks the runtime environment.<br>`model-download`: downloads the model from Hugging Face.<br>`calibration-data`: prepares the calibration data.<br>`model-quantization`: quantizes the model.<br>`onnx-export`: exports the quantized model to ONNX.<br>`engine-build`: builds the TensorRT engine.<br>`engine-inference`: runs five fixed inference questions.<br>`answer-evaluation`: reviews the five answers; at least 3/5 must be correct.<br>`model-package`: packages the model ZIP and hands it off to `edgellm-benchmark-agent`. |
| Task | Qwen3-0.6B NVFP4 Model Conversion and Verification (`qwen3-0.6b-nvfp4-convert.md`) |
| Prerequisite | NVIDIA Thor. Internet access to Hugging Face. |
| Input | Edit the Task:<br>Step 2: `--model-url <Hugging Face model URL>`<br>Step 4: `--quantization <precision>`<br>Step 9 and Final Verification: `--archive-name <model name>-<PRECISION>.zip`<br>Expected Outputs: use the same `<model name>-<PRECISION>.zip` name |
| Output | `outputs/model-conversion/Qwen3-0.6B-NVFP4.zip`<br>`outputs/model-conversion/Qwen3-0.6B-NVFP4.zip.sha256`<br>`outputs/model-conversion/conversion-final.json` |
| Step | 9 Steps, 1 cycle: check environment → download model → prepare calibration data → quantize → export ONNX → build engine → run inference → evaluate answers → package model. |
| Error Handling | No retry configured; stops if any Step fails. |
| Verify | All Steps pass, and Final Verification confirms the model ZIP and its checksum. |

## Supported Models

Only the LLMs listed for **Jetson AGX Thor** on NVIDIA's [TensorRT Edge-LLM Performance Benchmarks](https://nvidia.github.io/TensorRT-Edge-LLM/latest/user_guide/performance/performance-benchmarks.html) page are in scope. Models and precisions not listed there have not been verified and are not supported. VLMs are not supported.

## Contents

| File | Description |
|---|---|
| [`edgellm-conversion-agent.zip`](edgellm-conversion-agent.zip?raw=true) | Agent |
| [`qwen3-0.6b-nvfp4-convert.md`](qwen3-0.6b-nvfp4-convert.md?raw=true) | Task |

## Verified Models

- `openai/gpt-6.1-sol`
