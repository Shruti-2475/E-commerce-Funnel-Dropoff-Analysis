"""Builds funnel.db from raw_events.csv using 01_schema.sql, runs every named query in 02_funnel_queries.sql,
writes results.md. Pure SQL does the analysis; Python only executes the files."""
import re, sqlite3, csv
con = sqlite3.connect("funnel.db")
con.executescript(open("01_schema.sql").read())
rows = list(csv.DictReader(open("raw_events.csv")))
users = {r["user_id"]: (int(r["user_id"]), r["device"], r["channel"], r["category"]) for r in rows}
con.executemany("INSERT INTO users VALUES (?,?,?,?)", users.values())
con.executemany("INSERT INTO events (user_id,event_type,event_time) VALUES (?,?,?)",
                [(int(r["user_id"]), r["event_type"], r["event_time"]) for r in rows])
con.commit()
sql = open("02_funnel_queries.sql").read()
out = ["# Funnel SQL results\n"]
for name, q in re.findall(r"-- name: (\w+)\n(.*?)(?=\n-- =====|\Z)", sql, re.S):
    cur = con.execute(q); cols = [d[0] for d in cur.description]; data = cur.fetchall()
    out.append(f"\n## {name}\n\n| " + " | ".join(cols) + " |\n|" + "---|" * len(cols))
    out += ["| " + " | ".join(str(v) for v in r) + " |" for r in data]
open("results.md", "w").write("\n".join(out) + "\n"); print("\n".join(out))
