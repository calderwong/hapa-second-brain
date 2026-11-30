# Scoped native node registration

`node_registration.py` registers an exact native application manifest and its
Wiki owner page in an existing local Second Brain database. Both documents
remain under their original owners. Registration creates a bounded searchable
projection. Later source revisions append history without replacing the first
native projection.

The database must already have a filesystem source with ID `hapa_wiki`. Its
configured root supplies the Wiki page, which must be under `Nodes/Existing`.
Use a regular local `hapa-node.json` with the same stable ID and title as the
Wiki frontmatter. The request includes SHA-256 hashes of both files, an
operation ID, actor attribution, and the expected revision and digest.
Actor labels record provenance. OS permissions govern access to the database.

```sh
python3 -B node_registration.py register --request request.json --db "$SECOND_BRAIN_DB"
python3 -B node_registration.py register --request request.json --db "$SECOND_BRAIN_DB" --apply
python3 -B node_registration.py check --request node.json --db "$SECOND_BRAIN_DB"
```

Review the first command’s proposed writes before applying them. The check
request contains `{"nodeId":"your-project-id"}`. Exact repeated operations
return the prior receipt. Unmanaged collisions, source hash drift and mismatched
expected revisions require owner review. This command launches no service,
imports no corpus and publishes no data.

Run `python3 -B -m unittest -v test_node_registration` for isolated SQLite
fixtures. Keep owner databases and request receipts under local storage rules.
