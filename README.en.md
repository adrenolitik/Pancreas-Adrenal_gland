<h1 align="center">Disease Foundation</h1>

> This is the original English README of the upstream repository. The Russian translation and the two-organ fork
> (pancreas + adrenal glands) changes are described in [README.md](README.md).

<h3 align="center">A Foundation Medical VLM by Learning Disease Detection and Segmentation from Radiology Reports</h3>

<div align="center">

<a href="https://twitter.com/bodymaps317">
    <img src="https://img.shields.io/twitter/follow/BodyMaps?style=social" alt="Follow on Twitter" />
</a><br/>


[![Models](https://img.shields.io/badge/🤗_Models-Hugging_Face-yellow)](https://huggingface.co/AbdomenAtlas/DiseaseFoundation)

[![CI](https://github.com/adrenolitik/Pancreas-Adrenal_gland/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/adrenolitik/Pancreas-Adrenal_gland/actions/workflows/ci.yml)

**Subscribe us: https://groups.google.com/u/2/g/bodymaps**

</div>

<p align="center">
  <img src="documents/merlin_auc_113.png" width="100%" alt="Mean AUC for detecting 113 diseases on the Merlin test set"/>
</p>

<p align="center">
  <img src="documents/teaser.png" width="100%" alt="Disease Foundation overview"/>
</p>

## Disease Foundation

We introduce **Disease Foundation**, a medical vision-language model. Instead of CLIP-style pre-training, Disease Foundation is directly trained to detect and segment diseases. Since segmentation masks are scarce, we use radiology reports to train at scale: new loss functions teach Disease Foundation to segment diseases that match each report's description of disease presence, location, extent, and attributes. Disease Foundation performs zero-shot text-prompted disease detection and segmentation, and learns high-resolution 3D features aligned with language.

By directly training to detect and localize diseases, key medical tasks, Disease Foundation achieves better data and compute efficiency. Trained on **186K CT scans and radiology reports (1,800,000 diseases and abnormalities)**, Disease Foundation surpassed medical foundation VLMs trained on about 8 to 12 times more data. Externally evaluated on 113 diseases, Disease Foundation establishes a new public state-of-the-art in open-vocabulary disease detection for abdominal CT, surpassing 7 foundation VLMs from leading companies and universities.

> Download the model: [![Models](https://img.shields.io/badge/🤗_Models-Hugging_Face-yellow)](https://huggingface.co/AbdomenAtlas/DiseaseFoundation)

**Model page on Hugging Face:** [https://huggingface.co/AbdomenAtlas/DiseaseFoundation](https://huggingface.co/AbdomenAtlas/DiseaseFoundation)


## Highlights

-  Open vocabulary, zero-shot disease **detection and segmentation**, with over 13,000 distinct diseases and abnormalities in the training set.
-  State-of-the-art transfer learning to **detection, segmentation, and report generation**.
- **186K CT scans and radiology reports** used for pre-training.
- Surpasses VLMs trained on **8 to 11 times more data** in disease detection.
- **No disease segmentation masks required for pretraining.**
- **High-resolution, 3D features with language-aligment to diseases and their attributes.**

## State-of-the-art disease detection across 113 diseases




<p align="center">
  <img src="documents/merlin_radar_113.png" width="800" alt="Disease detection AUC across 113 diseases on the Merlin official test"/>
</p>


**External Test on the Merlin Official Test Set.** Disease Foundation 
surpasses leading medical foundation VLMs in the detection of 113 diseases and abnormalities across 10 organs. Disease Foundation achieves superior average disease detection AUC despite RADAR being trained on 8
times more data. *No CT scan from Merlin (train or test) was used to train Disease Foundation.* Other models in the table may have seen Merlin data in training.

| Rank | Model | Institution | Mean AUC (%) | Links |
|:---:|:---|:---|:---:|:---|
| 1 | **Disease Foundation** | Johns Hopkins University | **89.9** | [![GitHub](https://img.shields.io/badge/GitHub-code-181717?logo=github)](https://github.com/MrGiovanni/DiseaseFoundation) [![Hugging Face](https://img.shields.io/badge/🤗-Hugging_Face-yellow)](https://huggingface.co/AbdomenAtlas/DiseaseFoundation) [![Reproduce](https://img.shields.io/badge/reproduce-results-blue)](#reproduce-the-merlin-official-test-result) |
| 2 | RADAR | Alibaba DAMO Academy | 83.8\* | [![GitHub](https://img.shields.io/badge/GitHub-code-181717?logo=github)](https://github.com/alibaba-damo-academy/damo-radar) [![Hugging Face](https://img.shields.io/badge/🤗-Hugging_Face-yellow)](https://huggingface.co/radar-generalist/RADAR) [![Reproduce](https://img.shields.io/badge/reproduce-results-blue)](baselines/README.md#radar) |
| 3 | RadFinder | University of Freiburg | 73.7 | [![GitHub](https://img.shields.io/badge/GitHub-code-181717?logo=github)](https://github.com/lmb-freiburg/radfinder) [![Hugging Face](https://img.shields.io/badge/🤗-Hugging_Face-yellow)](https://huggingface.co/lmb-freiburg/radfinder-2610-full) [![Reproduce](https://img.shields.io/badge/reproduce-results-blue)](baselines/README.md#radfinder) |
| 4 | NV-Reason-CT | NVIDIA | 72.5 | [![GitHub](https://img.shields.io/badge/GitHub-code-181717?logo=github)](https://github.com/NVIDIA-Medtech/NV-Reason-CT) [![Hugging Face](https://img.shields.io/badge/🤗-Hugging_Face-yellow)](https://huggingface.co/nvidia/NV-Reason-CT) [![Reproduce](https://img.shields.io/badge/reproduce-results-blue)](baselines/README.md#nv-reason-ct) |
| 4 | FlexiCT | Georgia Institute of Technology | 72.5 | [![GitHub](https://img.shields.io/badge/GitHub-code-181717?logo=github)](https://github.com/ricklisz/FlexiCT) [![Hugging Face](https://img.shields.io/badge/🤗-Hugging_Face-yellow)](https://huggingface.co/ricklisz123/FlexiCT-3D-VLM) [![Reproduce](https://img.shields.io/badge/reproduce-results-blue)](baselines/README.md#flexict) |
| 6 | Merlin | Stanford University | 67.5 | [![GitHub](https://img.shields.io/badge/GitHub-code-181717?logo=github)](https://github.com/StanfordMIMI/Merlin) [![Hugging Face](https://img.shields.io/badge/🤗-Hugging_Face-yellow)](https://huggingface.co/stanfordmimi/Merlin) [![Reproduce](https://img.shields.io/badge/reproduce-results-blue)](baselines/README.md#merlin) |
| 7 | Jolia | Raidium | 66.9 | [![Hugging Face](https://img.shields.io/badge/🤗-Hugging_Face-yellow)](https://huggingface.co/raidium/Jolia) [![Reproduce](https://img.shields.io/badge/reproduce-results-blue)](baselines/README.md#jolia) |
| 8 | SPECTRE | Eindhoven University of Technology | 61.8 | [![GitHub](https://img.shields.io/badge/GitHub-code-181717?logo=github)](https://github.com/cclaess/SPECTRE) [![Hugging Face](https://img.shields.io/badge/🤗-Hugging_Face-yellow)](https://huggingface.co/cclaess/SPECTRE) [![Reproduce](https://img.shields.io/badge/reproduce-results-blue)](baselines/README.md#spectre) |

\* RADAR does not cover prostate diseases: its mean is over the other 9 organs (110 diseases). Over these same 110 diseases, Disease Foundation reaches 90.1.


## Paper

<b>Disease Foundation</b> <br/>

[Pedro R. A. S. Bassi](https://scholar.google.com/citations?user=NftgL6gAAAAJ&hl=en), Szymon Płotka, [Wenxuan Li](https://scholar.google.com/citations?hl=en&user=tpNZM2YAAAAJ), Fabian Ozga, Ignacy Kolton, Timing Yang, Feng Wang, Arkadiusz Sitek, Ulas Bagci, Jiancheng Yang, [Kang Wang](https://radiology.ucsf.edu/people/kang-wang), [Yang Yang](https://scholar.google.com/citations?hl=en&user=6XsJUBIAAAAJ), [Alan L. Yuille](https://www.cs.jhu.edu/~ayuille/), [Zongwei Zhou](https://www.zongweiz.com/)* <br/>

*Johns Hopkins University, Harvard Medical School, Massachusetts General Hospital, Jagiellonian University, Northwestern University, ELLIS Institute Finland, University of California, San Francisco, Johns Hopkins Medicine* <br/>

[![Paper](https://img.shields.io/badge/Paper-arXiv-purple)](https://arxiv.org/pdf/2612.41372)
[![Models](https://img.shields.io/badge/🤗_Models-Hugging_Face-yellow)](https://huggingface.co/AbdomenAtlas/DiseaseFoundation)


## Installation

You need Linux, an NVIDIA GPU and Python 3.10.

```bash
git clone https://github.com/MrGiovanni/DiseaseFoundation && cd DiseaseFoundation
pip install torch==2.1.0 --index-url https://download.pytorch.org/whl/cu121
pip install -r requirements.txt
```

Download the model weights (`disease_foundation.pt`) and the prompt vectors (`prompt_bank.npz`) from
[Hugging Face](https://huggingface.co/AbdomenAtlas/DiseaseFoundation):

```bash
pip install -U huggingface_hub   # provides the hf command
hf download AbdomenAtlas/DiseaseFoundation --local-dir weights
```

## Quick start: your own CT

```bash
python infer.py --ckpt weights/disease_foundation.pt --bank weights/prompt_bank.npz --ct my_ct.nii.gz --out results/ \
  --ensemble --fits fits/disease_foundation_ensemble.json
```

The scores are in `results/my_ct/diseases.csv`, one row per organ region and disease. The `score` column is the
Disease Foundation score, as a logit.

- **Organ masks:** Disease Foundation first segments organs, then segments and detects the diseases they contain. If organ masks are already available, inference time is much faster. To use your own masks, add
  `--masks my_masks/`: a folder with one binary NIfTI per organ (for example `liver.nii.gz`, `kidney_left.nii.gz`).
- **Diseases scored:** the default disease list is `prompts/merlin_test.yaml`.

## Reproduce the Merlin official-test result

On the Merlin official test (4,990 CTs, 113 diseases, 10 organs), Disease Foundation reaches a mean AUROC of
**90**. One command reproduces it:

```bash
./reproduce.sh --weights weights/disease_foundation.pt --bank weights/prompt_bank.npz            # full official test
./reproduce.sh --weights weights/disease_foundation.pt --bank weights/prompt_bank.npz --subset   # quick check: 300 CTs
```

The script runs everything:
1. creates the Python environment;
2. downloads the Merlin test CTs and their organ masks;
3. runs Disease Foundation on every idle GPU;
4. prints the result.

| | Time | Disk | Expected |
|---|---|---|---|
| `--subset` (300 CTs) | about 1 h on 2 GPUs | about 40 GB | Disease Foundation: 91 ± 1 |
| Full official test (4,990 CTs) | about 5 h on 10 GPUs | about 0.6 TB | Disease Foundation: 90 ± 0.3 |

**Before you start:**
- Request access to the Merlin CTs on the
  [Stanford AIMI page](https://stanfordaimi.azurewebsites.net/datasets/60b9c7ff-877b-48ce-96c3-0194c8205c40).
- The script asks for your download URL once. Your typing is hidden, and the URL is never stored.

The organ masks come from [AbdomenAtlas/MerlinPlus](https://huggingface.co/datasets/AbdomenAtlas/MerlinPlus) and
need no login.

<details>
<summary><b>Script options, several GPUs or nodes, resuming</b></summary>

- `--work DIR`: where the environment, data, outputs and logs go (default `./work`).
- Without `--weights` and `--bank`, the script downloads both from Hugging Face into `--work`.
- `--gpus 0,1`: use these GPUs instead of every idle one. The number of CPU workers per GPU is chosen from the free RAM
  (about 20 GB + 7 GB per worker).
- **Resuming:** rerun the same command. Finished CTs are skipped.
- **Several nodes:** run the same command on each node, with `--shared DIR` on storage that every node can read and
  write. The first node downloads the data while the others wait; then all nodes share the CTs through `DIR`. The node
  that finishes last prints the result.

</details>

<details>
<summary><b>Running inference yourself: many CTs, options</b></summary>

```bash
# many CTs: a tab-separated list of  case_id  CT path  [mask folder]
python infer.py --ckpt weights/disease_foundation.pt --bank weights/prompt_bank.npz --list cases.tsv --out results/ \
  --ensemble --fits fits/disease_foundation_ensemble.json --workers 4

# AUROC against a label file (see "Scoring")
python score.py --pred results/ --labels labels.csv.gz --prompts prompts/merlin_test.yaml --variants score
```

- `--workers N`: CPU processes that load and crop the next CTs while the GPU works.
- `--claims FOLDER`: several processes or nodes share one case list; each CT runs once, and a rerun resumes.
- `--save_masks`, `--save_features`: also save per-prompt masks or the organ feature maps.
- `--prompts FILE`: your own disease list (see "Prompt file format"). New diseases are scored with their name prompt.
- `--embed_model PATH`: a local Qwen3-Embedding-8B, used to encode new prompts that are missing from `prompt_bank.npz`.
- **Case ids:** use stable case ids, because the crop placement is seeded by them.

</details>

<details>
<summary><b>How it works</b></summary>

1. The CT is resampled to 1 mm and cropped around each organ (128³ voxels). Large organs are shown at a coarser
   spacing.
2. The backbone runs once per organ crop.
3. Every prompt of that organ then gets a voxel-level mask inside the organ region. A learned pooling layer turns the
   mask into one presence score per prompt.
4. A disease's final score combines its name, synonyms and related SNOMED / RadLex prompts with a small logistic
   regression: the prompt ensemble in `fits/disease_foundation_ensemble.json`. The ensemble was fitted on 6,474 CTs
   outside the Merlin test set. It applies to the released diseases (`prompts/merlin_test.yaml`); a new disease from
   your own prompt file is scored with its name prompt alone.

</details>

<details>
<summary><b>Output files</b></summary>

`results/<case>/` holds:

| File | Content |
|---|---|
| `diseases.csv` | one row per region and disease; `score` is the Disease Foundation score (logit); the other columns are intermediate scores |
| `prompt_scores.csv` | the score of every prompt, per region |
| `crops.json` | the organ crops used, organ volumes and timings |
| `crop_logits.npz` | per-crop prompt scores |
| `masks/`, `features/` | only with `--save_masks` / `--save_features` |

</details>

<details>
<summary><b>Prompt file format</b></summary>

```yaml
liver:                                   # organ
  - code: SCTID:300331000                # disease id (merged diseases join codes with '+')
    name: liver lesion                   # the main prompt; required
    synonyms: [hepatic lesion, ...]      # optional
    snomed: ["300331000"]                # optional SNOMED CT concepts
    radlex: ["38782"]                    # optional RadLex concepts
    descendants:                         # optional: narrower SNOMED concepts and their prompts
      SCTID:93870000: ["name:hepatocellular carcinoma"]
```

Prompts are encoded with Qwen3-Embedding-8B. `prompt_bank.npz` holds the vectors of every prompt shipped here.

</details>

<details>
<summary><b>Evaluation labels: how they were built</b></summary>

`data/merlin_official_test_labels_prop.csv.gz` has one row per CT, organ region and disease code, with columns `case`
(the Merlin scan id), `organ`, `code` and `label` (1 or 0; absent means unknown). The labels come from the radiology
report of each test CT:

- **Past findings:** a finding described as past does not make a CT positive.
- **Parent diseases:** a finding also counts for its broader SNOMED parent diseases in the same organ, on the same side.
- **Negatives:** a CT is not a negative of a disease if it has a finding of the same kind, such as the same lesion
  type.
- **Diseases kept:** those with at least 20 positive CTs per side, with these exceptions.
  - Overly general diseases that only collect findings of other diseases are left out.
  - Near-duplicate diseases with the same positive CTs are reduced to one.
  - A finding coded in two ways for one organ forms one disease.
- **Prostate:** only male CTs count.

`data/official_test_cases.txt` lists the 4,990 test CTs, and `data/subset300.txt` the 300-CT quick-check subset.

**Data terms:** the labels derive from Merlin radiology reports. The Merlin data-use agreement and the MerlinPlus
licence apply (non-commercial research use).

</details>

<details>
<summary><b>Scoring protocol</b></summary>

`score.py` computes, for each organ region and disease, the AUROC over CTs with a known label. It then applies these
rules:
- an organ volume of at least 1 cm³;
- at least 20 positives;
- diseases with the same name merged;
- the left and right sides averaged.

The result averages diseases within each organ, then organs. It prints fractions, so 0.899 means 89.9.

</details>

## Reproduce the baselines

The code to reproduce the 7 baselines in the Merlin test set (SPECTRE, Jolia, Merlin, NV-Reason-CT,
FlexiCT, RadFinder and RADAR) are in [baselines/README.md](baselines/README.md).

## Citation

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

## License

© The Johns Hopkins University. This work is licensed under
[CC BY-NC-ND 4.0](https://creativecommons.org/licenses/by-nc-nd/4.0/); see [LICENSE.txt](LICENSE.txt). The Merlin CTs and the MerlinPlus masks are under their own terms; see "Data terms" above. Paper content is covered by patents pending.
