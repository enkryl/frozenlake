#!/usr/bin/env bash
set -euo pipefail

# Wrapper для официального VAGEN FrozenLake GRPO. Это reference distributed GRPO pipeline.
# Предполагается, что VAGEN уже склонирован и установлен.

cd "/home/jovyan/ekrylova/omut_hw_vlm_agent/external/VAGEN"

bash examples/frozenlake/train_grpo_qwen25vl3b_filtertopp_vision.sh
