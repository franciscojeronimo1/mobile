"""
Traduz nome e instruções do exercise_catalog.json para português (PT-BR).
Mantém primaryMuscles / secondaryMuscles em inglês.

Dois pedidos por exercício (nome + bloco de instruções), delimitador ¶¶ entre passos.

Uso:
  python tool/translate_catalog_to_pt.py
  python tool/translate_catalog_to_pt.py --limit 20
"""
from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CATALOG = ROOT / "assets/data/exercise_catalog.json"
INST_GAP = "\n¶¶\n"

try:
    from deep_translator import GoogleTranslator
except ImportError:
    print("Instale: pip install deep-translator", file=sys.stderr)
    sys.exit(1)


def translate_exercise(translator: GoogleTranslator, ex: dict, pause: float) -> bool:
    eid = ex.get("id", "?")
    instr = list(ex.get("instructions") or [])
    orig_name = ex["name"]

    for attempt in range(5):
        try:
            name_pt = translator.translate(orig_name)
            time.sleep(pause)
            if not instr:
                ex["name"] = name_pt
                return True
            block = INST_GAP.join(instr)
            block_pt = translator.translate(block)
            parts = [p.strip() for p in block_pt.split(INST_GAP)]
            time.sleep(pause)
            if len(parts) != len(instr):
                print(
                    f"AVISO {eid}: {len(instr)} passos viraram {len(parts)} — segunda tentativa linha-a-linha",
                    flush=True,
                )
                parts = []
                for line in instr:
                    parts.append(translator.translate(line).strip())
                    time.sleep(pause)
            ex["name"] = name_pt.strip()
            ex["instructions"] = parts
            return True
        except Exception as exc:
            print(f"{eid}: {exc}, repetição {(attempt + 1)}/5…", flush=True)
            time.sleep((attempt + 1) * 12)
    return False


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--limit", type=int, default=None)
    parser.add_argument("--pause", type=float, default=0.25)
    args = parser.parse_args()

    data = json.loads(CATALOG.read_text(encoding="utf-8"))
    translator = GoogleTranslator(source="en", target="pt")
    n = len(data) if args.limit is None else min(args.limit, len(data))

    for i in range(n):
        if not translate_exercise(translator, data[i], args.pause):
            print(f"FALHA sem tradução: {data[i].get('id')}", flush=True)

        if (i + 1) % 30 == 0:
            CATALOG.write_text(json.dumps(data, ensure_ascii=False, indent=1), encoding="utf-8")
            print(f"checkpoint {i + 1}/{n}", flush=True)

    CATALOG.write_text(json.dumps(data, ensure_ascii=False, indent=1), encoding="utf-8")

    print(f"Concluído: {n}/{len(data)} exercícios processados. Ficheiro: {CATALOG}")


if __name__ == "__main__":
    main()
