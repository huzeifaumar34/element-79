#!/usr/bin/env python3
"""Valida a tabela periódica usada na escolha do codinome."""

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
RESERVED = {"Hélio", "Silício", "Ferro", "Césio", "Rádio"}


def main() -> None:
    data = json.loads((ROOT / "data" / "elements.json").read_text(encoding="utf-8"))
    elements = data["elements"]
    if [e["number"] for e in elements] != list(range(1, 119)):
        raise ValueError("elements.json precisa ter os números atômicos 1 a 118 em ordem")
    if len({e["symbol"] for e in elements}) != 118 or len({e["name"] for e in elements}) != 118:
        raise ValueError("símbolos e nomes precisam ser únicos")
    cells = {(e["row"], e["col"]) for e in elements}
    if len(cells) != 118:
        raise ValueError("dois elementos ocupam a mesma célula da grade")
    if any(not 1 <= e["row"] <= 10 or not 1 <= e["col"] <= 18 for e in elements):
        raise ValueError("posição fora da grade 18x10")
    locked = {e["name"] for e in elements if e.get("locked")}
    if locked != RESERVED:
        raise ValueError(f"elementos reservados incorretos: {sorted(locked)}")
    print("Element 79: tabela periódica válida (118 elementos, 5 reservados).")


if __name__ == "__main__":
    main()
