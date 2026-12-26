WITH stats AS (
  SELECT schema_name, relname,
         round(100.0 * dead_tuples / nullif(live_tuples + dead_tuples, 0), 2) AS bloat_pct
  FROM read_ndjson_auto('bloat.jsonl')
)
SELECT schema_name || chr(9) || count(*) || chr(9) || max(bloat_pct)
FROM stats
GROUP BY schema_name
ORDER BY max(bloat_pct) DESC;