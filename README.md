<h1 align="center">Disease Foundation</h1>

<h3 align="center">Медицинская фундаментальная VLM, обученная обнаруживать и сегментировать заболевания по радиологическим заключениям</h3>

<div align="center">

<a href="https://twitter.com/bodymaps317">
    <img src="https://img.shields.io/twitter/follow/BodyMaps?style=social" alt="Follow on Twitter" />
</a><br/>


[![Models](https://img.shields.io/badge/🤗_Models-Hugging_Face-yellow)](https://huggingface.co/AbdomenAtlas/DiseaseFoundation)

[![CI](https://github.com/adrenolitik/Pancreas-Adrenal_gland/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/adrenolitik/Pancreas-Adrenal_gland/actions/workflows/ci.yml)

**Подписка: https://groups.google.com/u/2/g/bodymaps**

</div>

> **Форк для двух органов.** Этот репозиторий — форк [MrGiovanni/DiseaseFoundation](https://github.com/MrGiovanni/DiseaseFoundation),
> в котором по умолчанию обрабатываются и оцениваются только два органа: **поджелудочная железа** (`pancreas`) и
> **надпочечники** (`adrenal_gland`, обе стороны — `adrenal_gland_left` и `adrenal_gland_right`).
> Отличия от оригинала:
> - список заболеваний по умолчанию — `prompts/pancreas_adrenal.yaml` (27 заболеваний поджелудочной железы и
>   9 заболеваний надпочечников, всего 36);
> - из головы сегментации берутся только каналы `pancreas`, `adrenal_gland_left`, `adrenal_gland_right`
>   (веса модели не изменяются, остальные 23 канала просто отбрасываются);
> - из каталога масок читаются только маски этих трёх каналов;
> - `--organs` по умолчанию равен `adrenal_gland pancreas`;
> - `tools/make_inputs.py` извлекает из архивов MerlinPlus только маски этих органов;
> - README переведён на русский язык, оригинал сохранён в [README.en.md](README.en.md);
> - GitHub Actions ([`.github/workflows/ci.yml`](.github/workflows/ci.yml)) запускает smoke-тесты
>   [`tests/smoke_test.py`](tests/smoke_test.py) (YAML промптов, выбор 3 каналов сегментации, извлечение масок, синтаксис скриптов).
>
> Модель, веса и банк промптов используются оригинальные: [huggingface.co/AbdomenAtlas/DiseaseFoundation](https://huggingface.co/AbdomenAtlas/DiseaseFoundation).

<p align="center">
  <img src="documents/merlin_auc_113.png" width="100%" alt="Средний AUC для детекции 113 заболеваний на тестовом наборе Merlin"/>
</p>

<p align="center">
  <img src="documents/teaser.png" width="100%" alt="Обзор Disease Foundation"/>
</p>

## Disease Foundation

Мы представляем **Disease Foundation** — медицинскую мультимодальную модель «зрение–язык». Вместо предобучения в стиле
CLIP модель Disease Foundation напрямую обучается обнаруживать и сегментировать заболевания. Поскольку масок
сегментации заболеваний мало, для обучения на большом объёме используются радиологические заключения: новые функции
потерь учат Disease Foundation сегментировать заболевания в соответствии с описанием в заключении — наличием,
локализацией, протяжённостью и атрибутами. Disease Foundation выполняет детекцию и сегментацию заболеваний
без дообучения (zero-shot) по текстовому промпту и учится высокоразрешающим 3D-признакам, согласованным с языком.

Благодаря прямому обучению детекции и локализации заболеваний модель Disease Foundation достигает более высокой
эффективности по данным и вычислениям. Обученная на **186 тыс. КТ-исследований и радиологических заключений
(1 800 000 заболеваний и аномалий)**, Disease Foundation превзошла медицинские фундаментальные VLM, обученные примерно
на 8–12 раз большем объёме данных. При внешней оценке на 113 заболеваниях Disease Foundation устанавливает новое
публичное состояние искусства в открытом словаре детекции заболеваний на КТ брюшной полости, превосходя 7
фундаментальных VLM ведущих компаний и университетов.

> Скачать модель: [![Models](https://img.shields.io/badge/🤗_Models-Hugging_Face-yellow)](https://huggingface.co/AbdomenAtlas/DiseaseFoundation)

**Страница модели на Hugging Face:** [https://huggingface.co/AbdomenAtlas/DiseaseFoundation](https://huggingface.co/AbdomenAtlas/DiseaseFoundation)


## Ключевые особенности

-  Открытый словарь, zero-shot **детекция и сегментация** заболеваний — более 13 000 различных заболеваний и аномалий
   в обучающем наборе.
-  Перенос обучения на уровне SOTA для **детекции, сегментации и генерации заключений**.
- **186 тыс. КТ-исследований и радиологических заключений** для предобучения.
- Превосходит VLM, обученные на **в 8–11 раз большем объёме данных**, в детекции заболеваний.
- **Для предобучения не требуются маски сегментации заболеваний.**
- **Высокоразрешающие 3D-признаки, согласованные с языком и с заболеваниями и их атрибутами.**

## Детекция заболеваний уровня SOTA на 113 заболеваниях




<p align="center">
  <img src="documents/merlin_radar_113.png" width="800" alt="AUC детекции заболеваний на официальном тесте Merlin"/>
</p>


**Внешний тест на официальном тестовом наборе Merlin.** Disease Foundation превосходит ведущие медицинские
фундаментальные VLM в детекции 113 заболеваний и аномалий по 10 органам. Disease Foundation достигает более высокого
среднего AUC детекции, несмотря на то что RADAR обучен на в 8 раз большем объёме данных. *Ни одно КТ-исследование
из Merlin (ни обучающее, ни тестовое) не использовалось при обучении Disease Foundation.* Другие модели в таблице
могли видеть данные Merlin в обучении.

| Место | Модель | Организация | Средний AUC (%) | Ссылки |
|:---:|:---|:---|:---:|:---|
| 1 | **Disease Foundation** | Johns Hopkins University | **89.9** | [![GitHub](https://img.shields.io/badge/GitHub-code-181717?logo=github)](https://github.com/MrGiovanni/DiseaseFoundation) [![Hugging Face](https://img.shields.io/badge/🤗-Hugging_Face-yellow)](https://huggingface.co/AbdomenAtlas/DiseaseFoundation) [![Reproduce](https://img.shields.io/badge/reproduce-results-blue)](#воспроизведение-результата-на-официальном-тесте-merlin) |
| 2 | RADAR | Alibaba DAMO Academy | 83.8\* | [![GitHub](https://img.shields.io/badge/GitHub-code-181717?logo=github)](https://github.com/alibaba-damo-academy/damo-radar) [![Hugging Face](https://img.shields.io/badge/🤗_Models-Hugging_Face-yellow)](https://huggingface.co/radar-generalist/RADAR) [![Reproduce](https://img.shields.io/badge/reproduce-results-blue)](baselines/README.md#radar) |
| 3 | RadFinder | University of Freiburg | 73.7 | [![GitHub](https://img.shields.io/badge/GitHub-code-181717?logo=github)](https://github.com/lmb-freiburg/radfinder) [![Hugging Face](https://img.shields.io/badge/🤗_Models-Hugging_Face-yellow)](https://huggingface.co/lmb-freiburg/radfinder-2610-full) [![Reproduce](https://img.shields.io/badge/reproduce-results-blue)](baselines/README.md#radfinder) |
| 4 | NV-Reason-CT | NVIDIA | 72.5 | [![GitHub](https://img.shields.io/badge/GitHub-code-181717?logo=github)](https://github.com/NVIDIA-Medtech/NV-Reason-CT) [![Hugging Face](https://img.shields.io/badge/🤗_Models-Hugging_Face-yellow)](https://huggingface.co/nvidia/NV-Reason-CT) [![Reproduce](https://img.shields.io/badge/reproduce-results-blue)](baselines/README.md#nv-reason-ct) |
| 4 | FlexiCT | Georgia Institute of Technology | 72.5 | [![GitHub](https://img.shields.io/badge/GitHub-code-181717?logo=github)](https://github.com/ricklisz/FlexiCT) [![Hugging Face](https://img.shields.io/badge/🤗_Models-Hugging_Face-yellow)](https://huggingface.co/ricklisz123/FlexiCT-3D-VLM) [![Reproduce](https://img.shields.io/badge/reproduce-results-blue)](baselines/README.md#flexict) |
| 6 | Merlin | Stanford University | 67.5 | [![GitHub](https://img.shields.io/badge/GitHub-code-181717?logo=github)](https://github.com/StanfordMIMI/Merlin) [![Hugging Face](https://img.shields.io/badge/🤗_Models-Hugging_Face-yellow)](https://huggingface.co/stanfordmimi/Merlin) [![Reproduce](https://img.shields.io/badge/reproduce-results-blue)](baselines/README.md#merlin) |
| 7 | Jolia | Raidium | 66.9 | [![Hugging Face](https://img.shields.io/badge/🤗_Models-Hugging_Face-yellow)](https://huggingface.co/raidium/Jolia) [![Reproduce](https://img.shields.io/badge/reproduce-results-blue)](baselines/README.md#jolia) |
| 8 | SPECTRE | Eindhoven University of Technology | 61.8 | [![GitHub](https://img.shields.io/badge/GitHub-code-181717?logo=github)](https://github.com/cclaess/SPECTRE) [![Hugging Face](https://img.shields.io/badge/🤗_Models-Hugging_Face-yellow)](https://huggingface.co/cclaess/SPECTRE) [![Reproduce](https://img.shields.io/badge/reproduce-results-blue)](baselines/README.md#spectre) |

\* RADAR не покрывает заболевания предстательной железы: его среднее значение рассчитано по остальным 9 органам
(110 заболеваний). На тех же 110 заболеваниях Disease Foundation достигает 90.1.


## Статья

<b>Disease Foundation</b> <br/>

[Pedro R. A. S. Bassi](https://scholar.google.com/citations?user=NftgL6gAAAAJ&hl=en), Szymon Płotka, [Wenxuan Li](https://scholar.google.com/citations?hl=en&user=tpNZM2YAAAAJ), Fabian Ozga, Ignacy Kolton, Timing Yang, Feng Wang, Arkadiusz Sitek, Ulas Bagci, Jiancheng Yang, [Kang Wang](https://radiology.ucsf.edu/people/kang-wang), [Yang Yang](https://scholar.google.com/citations?hl=en&user=6XsJUBIAAAAJ), [Alan L. Yuille](https://www.cs.jhu.edu/~ayuille/), [Zongwei Zhou](https://www.zongweiz.com/)* <br/>

*Johns Hopkins University, Harvard Medical School, Massachusetts General Hospital, Jagiellonian University, Northwestern University, ELLIS Institute Finland, University of California, San Francisco, Johns Hopkins Medicine* <br/>

[![Paper](https://img.shields.io/badge/Paper-arXiv-purple)](https://arxiv.org/pdf/2612.41372)
[![Models](https://img.shields.io/badge/🤗_Models-Hugging_Face-yellow)](https://huggingface.co/AbdomenAtlas/DiseaseFoundation)


## Установка

Требуются Linux, GPU NVIDIA и Python 3.10.

```bash
git clone https://github.com/adrenolitik/Pancreas-Adrenal_gland && cd Pancreas-Adrenal_gland
pip install torch==2.1.0 --index-url https://download.pytorch.org/whl/cu121
pip install -r requirements.txt
```

Скачайте веса модели (`disease_foundation.pt`) и векторы промптов (`prompt_bank.npz`) с
[Hugging Face](https://huggingface.co/AbdomenAtlas/DiseaseFoundation):

```bash
pip install -U huggingface_hub   # provides the hf command
hf download AbdomenAtlas/DiseaseFoundation --local-dir weights
```

## Быстрый старт: собственное КТ

```bash
python infer.py --ckpt weights/disease_foundation.pt --bank weights/prompt_bank.npz --ct my_ct.nii.gz --out results/ \
  --ensemble --fits fits/disease_foundation_ensemble.json
```

Результаты находятся в `results/my_ct/diseases.csv` — по одной строке на область органа и заболевание. Столбец
`score` — оценка Disease Foundation в виде логита.

В этом форке по умолчанию обрабатываются только поджелудочная железа и надпочечники (левая и правая стороны).

- **Маски органов:** Disease Foundation сначала сегментирует органы, затем сегментирует и обнаруживает содержащиеся
  в них заболевания. Если маски органов уже есть, вывод работает существенно быстрее. Чтобы использовать свои маски,
  добавьте `--masks my_masks/`: это каталог с одним бинарным NIfTI на орган (в этом форке — `pancreas.nii.gz`,
  `adrenal_gland_left.nii.gz`, `adrenal_gland_right.nii.gz`).
- **Оцениваемые заболевания:** список по умолчанию — `prompts/pancreas_adrenal.yaml`
  (27 заболеваний поджелудочной железы и 9 заболеваний надпочечников). Полный список оригинальной модели из 10 органов
  остался в `prompts/merlin_test.yaml`; его можно передать через `--prompts` и `--organs`.

## Пример запуска

В репозитории есть готовый скрипт [`example_run.sh`](example_run.sh): он проверяет входные файлы, при необходимости
скачивает веса и банк промптов с Hugging Face, выбирает GPU (или CPU), запускает `infer.py` только для поджелудочной
железы и надпочечников и показывает первые строки `diseases.csv`.

![Пример работы example_run.sh](documents/example_run.png)

*Демонстрационный прогон на синтетическом КТ-фантоме (128³, 1 мм) с вручную заданными масками органов: команда
запуска, вывод `infer.py` и топ заболеваний из `diseases.csv`. Оценки приведены только для примера формата вывода и
не имеют клинического смысла.*

```bash
chmod +x example_run.sh

# 1) только КТ: органы сегментируются самой моделью
./example_run.sh /path/to/ct.nii.gz

# 2) КТ + свои маски органов + свой каталог результатов
./example_run.sh /path/to/ct.nii.gz /path/to/masks /path/to/results

# 3) явно указать устройство или каталог с весами
DEVICE=cpu WEIGHTS_DIR=/path/to/weights ./example_run.sh /path/to/ct.nii.gz
```

- каталог масок (необязательно) должен содержать `pancreas.nii.gz`, `adrenal_gland_left.nii.gz`,
  `adrenal_gland_right.nii.gz`;
- результаты по умолчанию пишутся в `results/example/<case_id>/`, основной файл — `diseases.csv`;
- переменные окружения: `WEIGHTS_DIR` (по умолчанию `./weights`), `DEVICE` (по умолчанию `cuda:0` при наличии GPU,
  иначе `cpu`), `PYTHON` (по умолчанию `python`);
- скрипт требует Linux/macOS с bash (в Windows используйте WSL или запустите команду из `infer.py` вручную).

## Воспроизведение результата на официальном тесте Merlin

Оригинальная модель на официальном тесте Merlin (4 990 КТ, 113 заболеваний, 10 органов) достигает среднего AUROC
**90**. В этом форке один и тот же скрипт запускает вывод и оценку только для поджелудочной железы и надпочечников
(36 заболеваний) и выводит полученный AUROC:

```bash
./reproduce.sh --weights weights/disease_foundation.pt --bank weights/prompt_bank.npz            # full official test
./reproduce.sh --weights weights/disease_foundation.pt --bank weights/prompt_bank.npz --subset   # quick check: 300 CTs
```

Скрипт выполняет всё автоматически:
1. создаёт окружение Python;
2. скачивает тестовые КТ Merlin и маски органов;
3. запускает Disease Foundation на всех свободных GPU;
4. печатает результат.

| | Время | Диск |
|---|---|---|
| `--subset` (300 КТ) | около 1 ч на 2 GPU | около 40 ГБ |
| Полный официальный тест (4 990 КТ) | около 5 ч на 10 GPU | около 0.6 ТБ |

**Перед началом:**
- Запросите доступ к КТ Merlin на
  [странице Stanford AIMI](https://stanfordaimi.azurewebsites.net/datasets/60b9c7ff-877b-48ce-96c3-0194c8205c40).
- Скрипт один раз запросит URL для скачивания. Ввод скрыт, URL нигде не сохраняется.

Маски органов берутся из [AbdomenAtlas/MerlinPlus](https://huggingface.co/datasets/AbdomenAtlas/MerlinPlus) и не
требуют входа. В этом форке из архивов извлекаются только маски `pancreas`, `adrenal_gland_left`,
`adrenal_gland_right`.

<details>
<summary><b>Параметры скрипта, несколько GPU или узлов, возобновление</b></summary>

- `--work DIR`: куда записывать окружение, данные, результаты и логи (по умолчанию `./work`).
- Без `--weights` и `--bank` скрипт скачивает оба файла с Hugging Face в `--work`.
- `--gpus 0,1`: использовать эти GPU вместо всех свободных. Число CPU-воркеров на GPU выбирается по свободной памяти
  (около 20 ГБ + 7 ГБ на воркер).
- **Возобновление:** запустите ту же команду повторно. Завершённые КТ пропускаются.
- **Несколько узлов:** запустите ту же команду на каждом узле с `--shared DIR` на хранилище, доступном всем узлам для
  чтения и записи. Первый узел скачивает данные, остальные ждут; затем все узлы используют КТ через `DIR`. Узел,
  завершивший работу последним, печатает результат.

</details>

<details>
<summary><b>Самостоятельный запуск вывода: много КТ, параметры</b></summary>

```bash
# many CTs: a tab-separated list of  case_id  CT path  [mask folder]
python infer.py --ckpt weights/disease_foundation.pt --bank weights/prompt_bank.npz --list cases.tsv --out results/ \
  --ensemble --fits fits/disease_foundation_ensemble.json --workers 4

# AUROC against a label file (see "Scoring")
python score.py --pred results/ --labels labels.csv.gz --prompts prompts/pancreas_adrenal.yaml \
  --organs "adrenal gland" pancreas --variants score
```

- `--workers N`: CPU-процессы, которые загружают и обрезают следующие КТ, пока работает GPU.
- `--claims FOLDER`: несколько процессов или узлов делят один список исследований; каждое КТ обрабатывается один раз,
  повторный запуск возобновляет работу.
- `--save_masks`, `--save_features`: дополнительно сохранить маски по каждому промпту или карты признаков органов.
- `--prompts FILE`: свой список заболеваний (см. «Формат файла промптов»). Новые заболевания оцениваются по промпту
  своего названия.
- `--embed_model PATH`: локальная модель Qwen3-Embedding-8B для кодирования новых промптов, которых нет в
  `prompt_bank.npz`.
- **Идентификаторы случаев:** используйте стабильные case id, поскольку размещение кропов зависит от них.

</details>

<details>
<summary><b>Как это работает</b></summary>

1. КТ приводится к разрешению 1 мм и обрезается вокруг каждого органа (128³ вокселей). Крупные органы показываются с
   более грубым шагом.
2. Backbone выполняется один раз на кроп органа.
3. Затем каждый промпт этого органа получает по-воксельную маску внутри области органа. Обучаемый слой пулинга
   превращает маску в одну оценку присутствия для каждого промпта.
4. Итоговая оценка заболевания объединяет его название, синонимы и связанные промпты SNOMED / RadLex с помощью
   небольшой логистической регрессии — ансамбль промптов в `fits/disease_foundation_ensemble.json`. Ансамбль обучен
   на 6 474 КТ вне тестового набора Merlin. Он применяется к опубликованным заболеваниям (`prompts/merlin_test.yaml`,
   а в этом форке — к `prompts/pancreas_adrenal.yaml`); новое заболевание из собственного файла промптов оценивается
   только по промпту названия.

</details>

<details>
<summary><b>Выходные файлы</b></summary>

`results/<case>/` содержит:

| Файл | Содержимое |
|---|---|
| `diseases.csv` | по одной строке на область и заболевание; `score` — оценка Disease Foundation (логит); остальные столбцы — промежуточные оценки |
| `prompt_scores.csv` | оценка каждого промпта по регионам |
| `crops.json` | использованные кропы органов, объёмы органов и время работы |
| `crop_logits.npz` | оценки промптов по каждому кропу |
| `masks/`, `features/` | только при `--save_masks` / `--save_features` |

</details>

<details>
<summary><b>Формат файла промптов</b></summary>

```yaml
pancreas:                                # орган
  - code: SCTID:300331000                # идентификатор заболевания (объединённые заболевания — через '+')
    name: pancreatic lesion              # основной промпт; обязателен
    synonyms: [pancreas lesion, ...]     # необязательно
    snomed: ["300331000"]                # необязательно: концепции SNOMED CT
    radlex: ["38782"]                    # необязательно: концепции RadLex
    descendants:                         # необязательно: более узкие концепции SNOMED и их промпты
      SCTID:93870000: ["name:pancreatic carcinoma"]
```

Промпты кодируются моделью Qwen3-Embedding-8B. `prompt_bank.npz` содержит векторы всех промптов, поставляемых в
репозитории.

</details>

<details>
<summary><b>Метки для оценки: как они построены</b></summary>

`data/merlin_official_test_labels_prop.csv.gz` содержит по одной строке на КТ, область органа и код заболевания со
столбцами `case` (идентификатор исследования Merlin), `organ`, `code` и `label` (1 или 0; отсутствие строки означает
неизвестно). Метки получены из радиологического заключения каждого тестового КТ:

- **Прошлые находки:** находка, описанная как прошлая, не делает КТ положительным.
- **Родительские заболевания:** находка также засчитывается для её более широких родительских заболеваний SNOMED в
  том же органе и на той же стороне.
- **Отрицательные случаи:** КТ не является отрицательным для заболевания, если у него есть находка того же типа,
  например того же вида образования.
- **Сохраняемые заболевания:** те, у которых не менее 20 положительных КТ на сторону, со следующими исключениями.
  - Слишком общие заболевания, которые лишь собирают находки других заболеваний, исключаются.
  - Почти дублирующиеся заболевания с одинаковыми положительными КТ сводятся к одному.
  - Находка, закодированная двумя способами для одного органа, образует одно заболевание.
- **Предстательная железа:** учитываются только мужские КТ.

`data/official_test_cases.txt` перечисляет 4 990 тестовых КТ, а `data/subset300.txt` — быстрый поднабор из 300 КТ.

**Условия данных:** метки происходят из радиологических заключений Merlin. Применяются соглашение об использовании
данных Merlin и лицензия MerlinPlus (некоммерческое исследовательское использование).

</details>

<details>
<summary><b>Протокол оценки</b></summary>

`score.py` вычисляет для каждой области органа и заболевания AUROC по КТ с известной меткой, затем применяет правила:
- объём органа не менее 1 см³;
- не менее 20 положительных случаев;
- заболевания с одинаковым названием объединяются;
- левая и правая стороны усредняются.

Результат усредняет заболевания внутри каждого органа, затем органы. Печатаются доли, поэтому 0.899 означает 89.9.

</details>

## Воспроизведение базовых моделей

Код для воспроизведения 7 базовых моделей на тестовом наборе Merlin (SPECTRE, Jolia, Merlin, NV-Reason-CT, FlexiCT,
RadFinder и RADAR) находится в [baselines/README.md](baselines/README.md).

## Цитирование

```
@misc{bassi2026diseasefoundation,
      title={Disease Foundation}, 
      author={Pedro R. A. S. Bassi and Szymon Płotka and Wenxuan Li and Fabian Ozga and Ignacy Kolton and Timing Yang and Feng Wang and Arkadiusz Sitek and Ulas Bagci and Jiancheng Yang and Kang Wang and Yang Yang and Alan L. Yuille and Zongwei Zhou},
      year={2026},
      eprint={2612.41372},
      archivePrefix={arXiv},
      primaryClass={cs.CV},
      url={https://arxiv.org/abs/2612.41372}, 
}
```

## Лицензия

© The Johns Hopkins University. Работа распространяется под лицензией
[CC BY-NC-ND 4.0](https://creativecommons.org/licenses/by-nc-nd/4.0/); см. [LICENSE.txt](LICENSE.txt). КТ Merlin и
маски MerlinPlus регулируются собственными условиями; см. «Условия данных» выше. Содержимое статьи защищено
патентными заявками.

---

*Данный русский перевод и изменения для двух органов (поджелудочная железа и надпочечники) предназначены только для
некоммерческого исследования. Оригинальный английский текст README: [README.en.md](README.en.md).*
