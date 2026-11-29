#!/usr/bin/env python3
"""Valida a estrutura dos arquivos narrativos de Element 79."""

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
STORY_FILE = ROOT / "data" / "ato1.json"
ENDINGS_FILE = ROOT / "data" / "endings.json"

ALLOWED_EFFECTS = {
    "lealdade",
    "calor",
    "violencia",
    "saque",
    "confianca_brandt",
    "controle_cesio",
}


def load_json(path: Path) -> dict:
    with path.open("r", encoding="utf-8") as stream:
        value = json.load(stream)
    if not isinstance(value, dict):
        raise ValueError(f"{path.name}: a raiz precisa ser um objeto JSON")
    return value


def validate_story() -> None:
    story = load_json(STORY_FILE)
    scenes = story.get("scenes")
    start = story.get("start")

    if not isinstance(scenes, dict) or not scenes:
        raise ValueError("ato1.json: nenhuma cena foi definida")
    if start not in scenes:
        raise ValueError(f"cena inicial inexistente: {start}")

    for scene_id, scene in scenes.items():
        if not isinstance(scene, dict):
            raise ValueError(f"{scene_id}: a cena precisa ser um objeto")

        if scene.get("is_ending"):
            continue

        choices = scene.get("choices")
        if not isinstance(choices, list) or not choices:
            raise ValueError(f"{scene_id}: cena sem escolhas")

        for index, choice in enumerate(choices):
            label = choice.get("label")
            target = choice.get("next")
            if not label:
                raise ValueError(f"{scene_id}, escolha {index}: texto ausente")
            if target not in scenes:
                raise ValueError(f"{scene_id}, escolha {index}: destino {target} inexistente")

            effects = choice.get("effects", {})
            if not isinstance(effects, dict):
                raise ValueError(f"{scene_id}, escolha {index}: effects precisa ser objeto")
            for key, amount in effects.items():
                if key not in ALLOWED_EFFECTS:
                    raise ValueError(f"{scene_id}: variável desconhecida: {key}")
                if isinstance(amount, bool) or not isinstance(amount, (int, float)):
                    raise ValueError(f"{scene_id}: efeito inválido para {key}")

    reachable = set()
    pending = [start]
    while pending:
        scene_id = pending.pop()
        if scene_id in reachable:
            continue
        reachable.add(scene_id)
        for choice in scenes[scene_id].get("choices", []):
            pending.append(choice["next"])

    unreachable = set(scenes) - reachable
    if unreachable:
        raise ValueError(f"cenas inalcançáveis: {', '.join(sorted(unreachable))}")


def validate_endings() -> None:
    endings = load_json(ENDINGS_FILE).get("endings", [])
    ids = [ending.get("id") for ending in endings]
    if len(ids) != 7 or len(set(ids)) != 7:
        raise ValueError("endings.json precisa conter exatamente sete finais únicos")


if __name__ == "__main__":
    validate_story()
    validate_endings()
    print("Element 79: dados narrativos válidos (cenas, caminhos e sete finais).")
