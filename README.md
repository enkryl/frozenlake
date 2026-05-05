# NanoVLM FrozenLake Agent

Короткий экспериментальный проект по дообучению VLM-агента для multi-turn среды FrozenLake.

## Что сделано

- Собраны экспертные траектории FrozenLake через BFS/planner.
- Подготовлен датасет `image/state + prompt -> action`.
- Обучен SFT baseline для NanoVLM через PEFT LoRA.
- Запущены два GRPO-варианта:
  - action-only;
  - reasoning + action.
- Проведена evaluation на test split и сохранены метрики, графики и rollout-логи.

## Основные результаты

| Method | Mode | Success rate | Avg return | Avg steps |
|---|---|---:|---:|---:|
| SFT | action-only | 61.7% | 0.198 | 4.5 |
| GRPO v1 | action-only | 0.0% | -0.613 | 26.7 |
| GRPO v1 | reasoning | 0.0% | -0.694 | 21.5 |
| GRPO v2 | action-only | 46.7% | -0.099 | 4.3 |
| GRPO v2 | reasoning | 33.3% | -0.247 | 10.5 |

Главный вывод: SFT на planner trajectories оказался самым стабильным. GRPO v2 улучшил результаты относительно GRPO v1, но всё ещё уступает SFT. Reasoning-режим требует отдельного reasoning-SFT или более сильного format reward.

## Структура

```text
.
├── report.ipynb                                      # подробный notebook-отчёт
├── multi_turn_vlm_nanovlm_frozenlake_*.ipynb         # основной эксперимент
├── grpo_v2.ipynb                                     # повторный GRPO с group_size=8
├── data_frozenlake_vlm/datasets/                     # train/val/test JSONL и CSV
└── outputs_frozenlake_vlm/
    ├── metrics/                                      # метрики обучения и evaluation
    ├── figures/                                      # графики
    ├── rollouts/                                     # rollout-логи
    ├── configs/                                      # конфиг эксперимента
    └── scripts/                                      # wrapper для VAGEN
```

## Замечания

- Checkpoint-ы модели не включены в архив, чтобы не раздувать размер.
- Изображения состояний также не включены; они могут быть сгенерированы повторно из `grid` и `agent_pos` в JSONL.
- В JSONL сейчас сохранены абсолютные `image_path` из исходной рабочей директории. Для публичного репозитория лучше заменить их на относительные пути или регенерировать картинки при запуске notebook.
- Для reasoning-GRPO желательно сначала обучить reasoning-SFT, иначе модель не соблюдает формат `<think>...</think><answer>...</answer>`.
