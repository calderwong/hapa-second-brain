# Scoped protocol catalog

The owner-side `protocol_catalog.py` indexes an explicit set of Markdown documents into an existing local Second Brain database. It updates the managed article and search projection in one transaction and retains document revisions. Usage requires OS access to the database. A manifest owner label records provenance.

Provide a manifest with contract `hapa.protocol-index/v1`, an `owner`, and a `documents` array containing unique `slug`, `title`, and relative Markdown `path` entries. Begin with a dry run, verify the selected files and digests, then use the same inputs for the approved apply and readback.

```sh
python3 -B protocol_catalog.py --db "$SECOND_BRAIN_DB" --source-root ./protocols --manifest ./protocols/index.json
python3 -B protocol_catalog.py --db "$SECOND_BRAIN_DB" --source-root ./protocols --manifest ./protocols/index.json --apply
python3 -B protocol_catalog.py --db "$SECOND_BRAIN_DB" --source-root ./protocols --manifest ./protocols/index.json --check
```

Dry run and check are query-only. A stale or missing projection causes check to return exit code 2. The utility requires the existing `wiki_articles` and `article_fts` schemas. It refuses unowned slugs, unsafe source paths, and conflicting article edits. It starts no server and performs no full corpus import.

Run the synthetic SQLite tests with `python3 -B -m unittest -v test_protocol_catalog`. Keep the live database and any private selected documents under their owning local storage policies.
