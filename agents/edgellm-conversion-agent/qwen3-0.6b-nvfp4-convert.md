---
schema_version: "1.0"
---

# Qwen3-0.6B NVFP4 Model Conversion and Verification

## Goal
Convert Qwen3-0.6B into an NVFP4 TensorRT engine, run five inference questions and semantic verification, package the model ZIP and publish the handoff; provide a diagnostic summary on failure.

## General Setting
- cycle: 1
- retry: 0

## Expected Outputs
- outputs/model-conversion/Qwen3-0.6B-NVFP4.zip
- outputs/model-conversion/Qwen3-0.6B-NVFP4.zip.sha256
- outputs/model-conversion/conversion-final.json

## Execution Procedure

## Step 1
- name: Check environment
- prompt: Use conversion-env to check the environment.
- execute: python3 -B skills/conversion-env/scripts/run.py
- on_failure: stop

## Step 2
- name: Download model
- prompt: Use model-download to download the model from the source URL, verify integrity and save the results.
- execute: python3 -B skills/model-download/scripts/run.py --model-url https://huggingface.co/Qwen/Qwen3-0.6B/tree/main
- on_failure: stop

## Step 3
- name: Prepare calibration data
- prompt: Use calibration-data to obtain calibration data, independently reverify 512 samples offline and save the results.
- execute: python3 -B skills/calibration-data/scripts/run.py
- on_failure: stop

## Step 4
- name: Quantize model
- prompt: Use model-quantization to process the model in the specified quantization mode, check artifacts and save the results.
- execute: python3 -B skills/model-quantization/scripts/quantization.py quantize --quantization nvfp4
- on_failure: stop

## Step 5
- name: Export ONNX
- prompt: Use onnx-export to export the quantized model to ONNX and save the results.
- execute: python3 -B skills/onnx-export/scripts/export.py export
- on_failure: stop

## Step 6
- name: Build TensorRT engine
- prompt: Use engine-build to build the TensorRT engine with the specified capacities and save the results.
- execute: python3 -B skills/engine-build/scripts/build.py build --max-batch-size 1 --max-input-len 8192 --max-kv-cache-capacity 10240
- on_failure: stop

## Step 7
- name: Run inference
- prompt: Use engine-inference to load this Task's engine and run the five fixed inference questions.
- execute: python3 -B skills/engine-inference/scripts/inference.py
- on_failure: stop

## Step 8
- name: Evaluate answers
- prompt: Use answer-evaluation to read this Task's complete five-question evidence, perform native AI semantic evaluation, and submit and verify the results.
- on_failure: stop

## Step 9
- name: Package model
- prompt: Use model-package to package this Task's model as a single-layer ZIP and verify its contents and checksum file.
- execute: python3 -B skills/model-package/scripts/package.py package --archive-name Qwen3-0.6B-NVFP4.zip
- on_failure: stop

## Final Verification
- execute: python3 -B skills/model-package/scripts/package.py final --archive-name Qwen3-0.6B-NVFP4.zip
- success_condition: The final command exits 0, all nine steps and independent checks pass, all five inference questions execute successfully and at least 3/5 are semantically correct, the model ZIP/checksum/handoff match this Task's originals, all three Expected Outputs are complete, and the platform status is done. Follow model-package for complete verification; final execution_timeout must be at least 36000 seconds. A failure summary does not mean the Task passed. Do not claim comprehensive quality verification or maximum-capacity testing.
