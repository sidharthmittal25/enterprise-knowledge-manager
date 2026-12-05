# enterprise-knowledge

Content repository for the enterprise knowledge layer, managed by **KLM** (Knowledge Layer Manager).

| Folder | Contents |
|---|---|
| `ontology/` | OWL ontology modules (`core/`, `domains/`), pinned external `imports/` |
| `shapes/` | SHACL shapes (`*.shapes.ttl`) |
| `mappings/` | OWL → LPG mapping annotations |
| `tests/` | competency questions, hygiene queries, SHACL shape fixtures (`valid/`, `invalid/`) |
| `data/` | small reference data + `datasets.yaml` pointers to large datasets |
| `queries/` | shared Cypher queries and post-publish smoke queries |
| `klm.yaml` | modules, validation policy and promotion gates |

## Rules

- Design ontologies and shapes in any tool, then upload through KLM or open a PR.
- `main` is protected: changes arrive through pull requests and must pass the `klm/validation` check.
- Files are stored as canonical Turtle (KLM rewrites them), so diffs show only real changes.
- IRIs are never reused. Retire terms with `owl:deprecated true` and `dcterms:isReplacedBy`.
