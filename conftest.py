"""Pytest configuration: make the repository root importable.

Allows ``golden_model`` and ``reference.golden_model_original`` to be imported
regardless of the directory pytest is invoked from.
"""

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
if str(ROOT) not in sys.path:
    sys.path.insert(0, str(ROOT))
