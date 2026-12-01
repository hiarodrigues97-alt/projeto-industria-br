"""Valida a consistência do projeto dbt (YAML, Jinja, refs e sources) sem precisar do dbt."""
import re
import unittest
from pathlib import Path

import yaml
from jinja2 import Environment

DBT = Path(__file__).resolve().parent.parent / "dbt_industria"
MODELOS = {p.stem: p for p in (DBT / "models").rglob("*.sql")}


class TestProjetoDbt(unittest.TestCase):
    def test_yaml_valido(self):
        for p in list(DBT.glob("*.yml")) + list((DBT / "models").rglob("*.yml")):
            with self.subTest(arquivo=p.name):
                self.assertIsInstance(yaml.safe_load(p.read_text(encoding="utf-8")), dict)

    def test_jinja_valido(self):
        env = Environment()
        for p in list(MODELOS.values()) + list((DBT / "macros").glob("*.sql")):
            with self.subTest(arquivo=p.name):
                env.parse(p.read_text(encoding="utf-8"))

    def test_refs_apontam_para_modelos_existentes(self):
        for nome, p in MODELOS.items():
            for ref in re.findall(r"ref\('([^']+)'\)", p.read_text(encoding="utf-8")):
                with self.subTest(modelo=nome, ref=ref):
                    self.assertIn(ref, MODELOS)

    def test_sources_declaradas(self):
        fontes = yaml.safe_load((DBT / "models/staging/_sources.yml").read_text(encoding="utf-8"))
        declaradas = {t["name"] for t in fontes["sources"][0]["tables"]}
        for nome, p in MODELOS.items():
            for tabela in re.findall(r"source\('raw', '([^']+)'\)", p.read_text(encoding="utf-8")):
                with self.subTest(modelo=nome, tabela=tabela):
                    self.assertIn(tabela, declaradas)

    def test_todo_modelo_esta_documentado(self):
        documentados = set()
        for p in (DBT / "models").rglob("_*.yml"):
            for m in (yaml.safe_load(p.read_text(encoding="utf-8")).get("models") or []):
                documentados.add(m["name"])
        for nome in MODELOS:
            with self.subTest(modelo=nome):
                self.assertIn(nome, documentados)


if __name__ == "__main__":
    unittest.main()
