#!/usr/bin/env bash
# Пример запуска Disease Foundation только для двух органов: поджелудочная железа и надпочечники.
#
# Использование:
#   ./example_run.sh /path/to/ct.nii.gz [каталог_масок] [каталог_результатов]
#
#   /path/to/ct.nii.gz   КТ в формате NIfTI (.nii или .nii.gz), обязательно.
#   каталог_масок        необязательно: бинарные маски pancreas.nii.gz, adrenal_gland_left.nii.gz,
#                        adrenal_gland_right.nii.gz. Если не указан, органы сегментируются самой моделью.
#   каталог_результатов  необязательно, по умолчанию results/example.
#
# Переменные окружения:
#   WEIGHTS_DIR  каталог с disease_foundation.pt и prompt_bank.npz (по умолчанию ./weights);
#                если файлов нет, скрипт скачает их с Hugging Face (AbdomenAtlas/DiseaseFoundation).
#   DEVICE       устройство для инференса (по умолчанию auto: cuda:0 при наличии GPU, иначе cpu).
#
# Примеры:
#   ./example_run.sh ./my_ct.nii.gz
#   ./example_run.sh ./my_ct.nii.gz ./my_masks ./results/my_ct
set -euo pipefail

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)

usage() {
  awk 'NR > 1 && /^#/ { sub(/^# ?/, ""); print; next } NR > 1 { exit }' "${BASH_SOURCE[0]}"
}

if [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ]; then usage; exit 0; fi

CT=${1:-}
if [ -z "$CT" ]; then
  echo "Ошибка: не указан путь к КТ (NIfTI)." >&2
  echo >&2
  usage >&2
  exit 2
fi
if [ ! -f "$CT" ]; then
  echo "Ошибка: файл КТ не найден: $CT" >&2
  exit 2
fi

MASKS=${2:-}
if [ -n "$MASKS" ] && [ ! -d "$MASKS" ]; then
  echo "Ошибка: каталог масок не найден: $MASKS" >&2
  exit 2
fi

OUT=${3:-"$REPO/results/example"}
WEIGHTS_DIR=${WEIGHTS_DIR:-"$REPO/weights"}
CKPT="$WEIGHTS_DIR/disease_foundation.pt"
BANK="$WEIGHTS_DIR/prompt_bank.npz"

PYTHON=${PYTHON:-python}

# 1. Веса модели и банк векторов промптов (скачиваются один раз).
if [ ! -s "$CKPT" ] || [ ! -s "$BANK" ]; then
  echo "[example] Скачиваю веса и банк промптов в $WEIGHTS_DIR ..."
  "$PYTHON" -m pip install -q -U huggingface_hub
  if command -v hf >/dev/null 2>&1; then
    hf download AbdomenAtlas/DiseaseFoundation --local-dir "$WEIGHTS_DIR"
  else
    "$PYTHON" -c 'import sys; from huggingface_hub import snapshot_download; snapshot_download("AbdomenAtlas/DiseaseFoundation", local_dir=sys.argv[1])' "$WEIGHTS_DIR"
  fi
fi
[ -s "$CKPT" ] || { echo "Ошибка: не найден $CKPT" >&2; exit 1; }
[ -s "$BANK" ] || { echo "Ошибка: не найден $BANK" >&2; exit 1; }

# 2. Устройство: GPU, если доступна, иначе CPU.
if [ -z "${DEVICE:-}" ]; then
  if "$PYTHON" -c "import torch, sys; sys.exit(0 if torch.cuda.is_available() else 1)" 2>/dev/null; then
    DEVICE=cuda:0
  else
    DEVICE=cpu
  fi
fi

# 3. Инференс только по двум органам. По умолчанию infer.py сам берёт
#    prompts/pancreas_adrenal.yaml и --organs adrenal_gland pancreas.
ARGS=(
  "$REPO/infer.py"
  --ckpt "$CKPT"
  --bank "$BANK"
  --prompts "$REPO/prompts/pancreas_adrenal.yaml"
  --organs adrenal_gland pancreas
  --ct "$CT"
  --out "$OUT"
  --device "$DEVICE"
  --ensemble
  --fits "$REPO/fits/disease_foundation_ensemble.json"
)
if [ -n "$MASKS" ]; then
  ARGS+=(--masks "$MASKS")
fi

echo "[example] Запуск: ${PYTHON} ${ARGS[*]}"
"$PYTHON" "${ARGS[@]}"

# 4. Показываем результат.
CASE=$(basename "$CT")
CASE=${CASE%.nii.gz}
CASE=${CASE%.nii}
RESULT_DIR="$OUT/$CASE"
if [ ! -f "$RESULT_DIR/diseases.csv" ]; then
  # каталог результата определяется по --case_id: если файл лежит в <case>/ct.nii.gz, имя берётся из каталога
  CASE=$(basename "$(dirname "$CT")")
  RESULT_DIR="$OUT/$CASE"
fi

echo
echo "[example] Готово. Результаты: $RESULT_DIR"
if [ -f "$RESULT_DIR/diseases.csv" ]; then
  echo "[example] Файл $RESULT_DIR/diseases.csv (первые 15 строк):"
  head -n 15 "$RESULT_DIR/diseases.csv"
  echo "[example] Полная таблица: $RESULT_DIR/diseases.csv (столбец score — логит Disease Foundation)."
else
  echo "[example] Каталоги в $OUT:"
  ls -1 "$OUT"
fi
