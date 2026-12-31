"""Smoke tests for the two-organ fork (pancreas + adrenal glands).

Run from the repository root:  python tests/smoke_test.py
Needs: numpy, scipy, PyYAML, torch (CPU is enough).
"""
import importlib.util
import io
import os
import subprocess
import sys
import tarfile
import tempfile

import numpy as np

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, ROOT)

import torch  # noqa: E402

from disease_foundation.model import ORGAN_CHANNELS, TARGET_CHANNELS, TARGET_ORGANS  # noqa: E402
from disease_foundation.crops import leaves  # noqa: E402
from disease_foundation.prompts import load_diseases  # noqa: E402


def test_prompt_yaml():
    full = load_diseases(os.path.join(ROOT, "prompts", "merlin_test.yaml"))
    subset = load_diseases(os.path.join(ROOT, "prompts", "pancreas_adrenal.yaml"))
    assert list(subset) == ["adrenal_gland", "pancreas"], list(subset)
    assert len(subset["adrenal_gland"]) == 9, len(subset["adrenal_gland"])
    assert len(subset["pancreas"]) == 27, len(subset["pancreas"])
    for organ in TARGET_ORGANS:
        assert subset[organ] == full[organ], f"{organ} differs from prompts/merlin_test.yaml"


def test_target_channels():
    assert TARGET_ORGANS == ["adrenal_gland", "pancreas"]
    assert TARGET_CHANNELS == ["adrenal_gland_left", "adrenal_gland_right", "pancreas"]
    for organ in TARGET_ORGANS:
        for channel in leaves(organ):
            assert channel in TARGET_CHANNELS, channel
            assert channel in ORGAN_CHANNELS, channel


def test_segment_channel_subset():
    import disease_foundation.segment as segment

    original_window = segment.WINDOW
    segment.WINDOW = 16                       # tiny window and image to keep the test fast
    try:
        class Net:
            def __call__(self, x):
                seg = torch.zeros(1, len(ORGAN_CHANNELS), 16, 16, 16)
                seg[0, ORGAN_CHANNELS.index("pancreas")] = 5.0
                seg[0, ORGAN_CHANNELS.index("adrenal_gland_right")] = 5.0
                seg[0, ORGAN_CHANNELS.index("adrenal_gland_left")] = -5.0
                seg[0, ORGAN_CHANNELS.index("aorta")] = 5.0
                return {"segmentation": seg}

        class Model:
            net = Net()

        image = np.zeros((16, 16, 16), dtype=np.float32)
        out = segment.segment(Model(), TARGET_CHANNELS, image, torch.device("cpu"), all_organs=ORGAN_CHANNELS)
        assert list(out) == TARGET_CHANNELS, list(out)
        assert out["pancreas"].any()
        assert out["adrenal_gland_right"].any()
        assert not out["adrenal_gland_left"].any()
        assert out["pancreas"].shape == image.shape

        try:
            segment.segment(Model(), ["brain"], image, torch.device("cpu"), all_organs=ORGAN_CHANNELS)
        except ValueError:
            pass
        else:
            raise AssertionError("unknown channel must raise ValueError")
    finally:
        segment.WINDOW = original_window


def test_mask_extractor():
    spec = importlib.util.spec_from_file_location("make_inputs", os.path.join(ROOT, "tools", "make_inputs.py"))
    make_inputs = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(make_inputs)

    with tempfile.TemporaryDirectory() as tmp:
        archive = os.path.join(tmp, "masks.tar.gz")
        with tarfile.open(archive, "w:gz") as tar:
            for name in ["pancreas", "adrenal_gland_left", "adrenal_gland_right", "liver", "kidney_left"]:
                data = b"dummy"
                info = tarfile.TarInfo(f"case1/segmentations/{name}.nii.gz")
                info.size = len(data)
                tar.addfile(info, io.BytesIO(data))
        out_dir = os.path.join(tmp, "out")
        make_inputs.extract(archive, {"case1"}, out_dir)
        written = sorted(os.listdir(os.path.join(out_dir, "case1", "segmentations")))
        assert written == sorted(n + ".nii.gz" for n in TARGET_CHANNELS), written


def test_shell_syntax():
    for script in ("example_run.sh", "reproduce.sh"):
        subprocess.run(["bash", "-n", script], check=True, cwd=ROOT)


if __name__ == "__main__":
    tests = [v for k, v in sorted(globals().items()) if k.startswith("test_") and callable(v)]
    for test in tests:
        test()
        print(f"OK  {test.__name__}")
    print(f"All {len(tests)} smoke tests passed.")
