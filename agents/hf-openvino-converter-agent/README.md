# hf-openvino-converter-agent

## Description

Exports a public Hugging Face model to OpenVINO IR in Docker on a remote computer over SSH, and returns a verified model ZIP.

> [!IMPORTANT]
> Use this agent only on a trusted network. It does not check the SSH host's fingerprint. See [Note](#note).

## Agent Resume

| Item | Content |
|---|---|
| Object | Convert a Hugging Face model to OpenVINO IR on a remote Docker host, verify it, and deliver it as a ZIP. |
| Skills | `hf-openvino-ssh`: exports the model in Docker on the SSH host and verifies the returned ZIP. The Task uses this Skill.<br>`hf-openvino`: provides the shared converter, and can also look up, check and convert models locally with an OpenVINO device compile check. |
| Task | ssh-hf-to-openvino-ir (`ssh-hf-to-openvino-ir.md`) |
| Prerequisite | A remote Linux host with an ED25519 SSH host key, and a non-root account that can use the local Docker daemon. The host needs internet access and free disk space of at least three times the size of the model weights. The Skill runtime must be able to reach the host over the network. |
| Input | Materials:<br>`config.json`: `ssh.host`, `ssh.user`, `ssh.port`, `model`, and optionally `revision` and `weight_format` (`fp32`, `fp16`, `int8` or `int4`; default `fp16`). Edit the template in `materials.zip`.<br>`hf_openvino_ssh`: your SSH private key, without a passphrase. Not included. |
| Output | `outputs/ssh-openvino-<TASK_ID>.zip`: OpenVINO XML/BIN files, the exported configuration and tokenizer files, and the `conversion.json` manifest. |
| Step | 1 Step, 1 cycle: export the IR in remote Docker and return the ZIP. |
| Error Handling | No retry configured; stops if the Step fails. |
| Verify | The ZIP passes its CRC check, every XML has a nonempty BIN, and the manifest matches the requested model, revision and weight format. INT4 output must contain `i4` or `u4` weights. |

## Supported Models

Public, non-gated models with Safetensors weights whose architecture is on the [OpenVINO supported models list](https://huggingface.co/docs/optimum-intel/openvino/models). The export stops if the architecture is not listed.

## Contents

| File | Description |
|---|---|
| [`hf-openvino-converter-agent.zip`](hf-openvino-converter-agent.zip?raw=true) | Agent |
| [`ssh-hf-to-openvino-ir.md`](ssh-hf-to-openvino-ir.md?raw=true) | Task |
| [`materials.zip`](materials.zip?raw=true) | Materials (`config.json` template) |

## Verified Models

- `Qwen/Qwen4-35B-A3B`

## Note

The Task only exports IR. It does not compile the model for a device, run inference, or test accuracy.

> [!WARNING]
> The agent accepts whatever ED25519 host key the host presents on each run. It cannot detect another computer impersonating the host.
>
> An account that can use Docker usually has root-level control of its host. Use a dedicated key and a trusted host, and never commit the private key or a filled-in `config.json`.
