"""Executa todas as consultas de sql/ e salva os resultados em resultados/ (Markdown).

Uso:  python scripts/rodar_consultas.py
"""
from pathlib import Path

import duckdb

RAIZ = Path(__file__).resolve().parents[1]


def main() -> None:
    con = duckdb.connect()
    con.execute(f"set file_search_path = '{RAIZ}'")
    con.execute((RAIZ / "sql" / "00_setup.sql").read_text())

    for arquivo in sorted((RAIZ / "sql").glob("[0-9][0-9]_*.sql")):
        if arquivo.name.startswith("00_"):
            continue
        sql = arquivo.read_text()
        pergunta = next((l[3:].strip() for l in sql.splitlines() if l.startswith("--")), "")
        df = con.execute(sql).df()
        saida = RAIZ / "resultados" / arquivo.with_suffix(".md").name
        saida.write_text(f"# {arquivo.stem}\n\n**{pergunta}**\n\n{df.to_markdown(index=False, floatfmt=".2f")}\n")
        print(f"✔ {arquivo.name}: {len(df)} linha(s)")


if __name__ == "__main__":
    main()
