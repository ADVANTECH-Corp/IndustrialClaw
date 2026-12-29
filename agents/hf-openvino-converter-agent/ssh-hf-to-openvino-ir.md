---
schema_version: "1.2"
---

# ssh-hf-to-openvino-ir

## Goal
Export the requested public Hugging Face model to OpenVINO IR in Docker on the SSH host set in config.json. Read model, optional revision and optional weight format from Materials config.json; default to FP16. Do not use a host venv, mount accelerator devices, compile for a target, run inference or install host packages. Return this run's verified IR ZIP.

## General Setting
- cycle: 1
- retry: 0
- timeout: 10900

## Execution Procedure

## Step 1
- name: Export IR in remote Docker
- prompt: Run the exact declared command using the SSH Skill; do not override config.json or reveal credentials.
- execute: `python3 skills/hf-openvino-ssh/docker_conversion.py run`
- timeout: 10600
- on failure: stop

## Final Verification
- execute: `python3 skills/hf-openvino-ssh/docker_conversion.py verify`
- success condition: This run's ZIP passes CRC, has paired nonempty XML/BIN, and its IR-only manifest matches the model, resolved revision and requested weight format. INT4 contains nonempty i4 or u4 constants.
