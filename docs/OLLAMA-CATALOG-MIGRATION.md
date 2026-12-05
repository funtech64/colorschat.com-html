# ColorsChat model catalog migration — contract and acceptance gates

Status: draft; no authorization to deploy, change DNS, replace the existing homepage, or retire the old website. December 5, 2026.

## Authority and scope

- Canonical public destination proposed: https://colorschat.com/models/
- ColorsChat.ai: one alias/redirect to the same canonical catalog, only after DNS/hosting verification and owner approval. Do not build a second catalog database.
- Source: funtech64/nocloudgpt-html at 09b0b4cf9117ce5d31480637f927eaee4f2dbd0b; models subtree 61c0df583697febe006007c852f384330ca0e92e.
- Source models subtree: 1,438 tracked files, including 589 HTML pages, 513 JSON files and 326 image files. Preserve all paths, editorial content, source exceptions, art provenance and data.
- Source pin: 4a.pin.2026-08-02; manifest records 234 Ollama library families, 228 site families, 235 model records, 233 SEO-eligible records and 2 noindex exceptions. Do not equate those counts with 44,000 deployment sizes or 100+ Meta options until independently substantiated.
- Existing source generation scripts, brand assets, favicon and styles are imported as review material. Do not replace the live marketing homepage, commerce flows, product pricing or mail settings.
- Existing Terminal Glass draft PR #23 (https://github.com/funtech64/terminalglass-html/pull/23) records an earlier successful sampled ColorsChat.com catalog check. Preserve and reconcile that work; do not assume this repository already drives the live site. Existing terminal.glass cloud-specific pages remain separate.

## Implementation sequence

- [ ] Import the exact pinned source via scripts/migration/import-ollama-catalog.sh, verify Git subtree identity for all copied paths. This is an isolated review branch, not production.
- [ ] Identify the real live ColorsChat.com hosting source and reconcile against the imported catalog; avoid replacing any newer deployed files or losing existing marketing pages.
- [ ] Make a separate reviewed transformation commit: update canonical and OG URLs, shared chrome and footers to ColorsChat AI, Inc.; fix generator constants and templates so rebuilds retain the new domain. Preserve model details and attribution. Verify storefront links against the current live store; do not copy obsolete price claims into production.
- [ ] Preserve path parity for model family, model detail, cloud, comparison and deployment pages. Regenerate the new sitemap, retain intentional noindex exceptions, and check each local link, asset, search index, and JSON record. Resolve root navigation dependencies against the live site.
- [ ] Test representative Llama, Gemma, Qwen, Mistral, DeepSeek, embeddings, and cloud-model pages and browser filters on mobile and desktop. Run source catalog tests, adapt only brand-dependent expectations, and verify reproducible generation.
- [ ] Confirm publication rights for inherited third-party images and preserve artwork source records.
- [ ] Preview the complete site, verify hosting/DNS ownership and exact source deployment, then obtain owner cutover approval. Verify all production paths before redirecting legacy NoCloudGPT model URLs path-for-path. Verify .ai alias separately; do not alter Workspace mail records.
- [ ] Coordinate Terminal Glass PR #23 and route-by-route redirect updates only after destination verification. Keep NoCloudGPT origin and rollback snapshot until confirmed.

## Acceptance

Exact source snapshot retained; complete catalog rendered under one domain, links and artwork load, old paths redirect without data loss, current store remains available, no unrelated changes, source/target commit and test evidence recorded. Draft cannot be merged solely because the initial import succeeded.
