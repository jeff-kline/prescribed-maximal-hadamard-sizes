# History review: squash and force-push of the private repository

Reviewer: a fresh, process-separated Claude agent (Opus 5.5), 15 December 2026. It made read-only checks of the local repository and read-only `gh api` reads of jeff-kline/prescribed-maximal-hadamard-sizes. Clean extractions and scratch scripts were kept outside the repository. This file is the only file written in the repository.

## Overall verdict

**NOT READY TO MAKE PUBLIC: one blocking issue.** The current tree (982302b) is in good shape. It holds no extracted third-party paper texts, no email addresses, no absolute local paths, no session identifiers and no credentials. Nothing needed for the release was lost, and the manifests verify. However, **GitHub still serves the old commits.** The ledger says the author approved "delete and recreate the private repository", but the repository was force-pushed in place instead. Commits 6d4226e, f75db98, 9b1323c, 91120b4 and 3638ab3 are still returned by the GitHub API as of this review. The first two contain the 16 third-party texts (with other people's email addresses) and the unredacted reports. If the repository were made public now, anyone with one of those SHAs could fetch them. The SHAs appear in the public ledger, in `audit/reproduction.md` and in the repository's activity feed.

| Q | Topic | Verdict | Severity |
|---|---|---|---|
| 1 | Remote state | **ISSUE** | **blocking before public** |
| 2 | Current tree content | ISSUE (minor) | non-blocking (author decision on D2, D3) |
| 3 | Completeness and manifests | OK | none |
| 4 | Ignore coverage of untracked third-party files | OK, with a fragile rule | non-blocking |
| 5 | Residual exposure | **ISSUE** | blocking (GitHub); non-blocking (local, external clone) |
| 6 | Root cause and safeguards | n/a (analysis) | none |

## Q1. Remote state: ISSUE (blocking before public)

Verified:

- `git ls-remote origin`: `HEAD` and `refs/heads/main` both point to 982302bc… and there are no other refs. `gh api …/git/matching-refs/` gives one ref, `refs/heads/main`.
- Branches: 1 (`main`). Tags: 0. Releases: 0. Pull requests (all states): 0. Forks: 0 (`forks_count` 0, `network_count` 0). Actions runs: 0. Deployments: 0. Pages: none. Webhooks: 0. Deploy keys: 0. The only collaborator is the owner, and there are no pending invitations. The repository is `private: true`, `visibility: private`, `allow_forking: true`.
- `GET /commits` on main gives 1 commit (982302b). Its author and committer use the GitHub noreply address, and it has no parent.
- **No ref points at old history, but the old objects are still served.** `gh api repos/…/commits/<sha>` returns the full commit for 6d4226e (204 files), f75db98, 9b1323c, 91120b4 and 3638ab3. It returns 422 "No commit found" for 2e582d0, which was never pushed. `compare/982302b...3638ab3` answers "No common ancestor", so 3638ab3 is resolvable but unreachable from main.
- **The repository was not deleted and recreated.** `created_at` is 2026-12-15T15:33:06Z, the time of the first push. `/activity` lists `branch_creation` (→f75db98, 15:33), `push` (f75db98→91120b4), `push` (91120b4→3638ab3) and **`force_push` (3638ab3→982302b, 16:54:29Z)**. Ledger line 242 records approval to "delete and recreate the private repository", and its next sentence says "This removes from GitHub the 16 third-party texts and the unredacted reports". As things stand, that sentence is not true.
- `pre-squash-backup` has no upstream (`git rev-parse pre-squash-backup@{upstream}` fails). No global or local `push.default`, `remote.origin.push` or mirror settings are set, and there is no pre-push hook. A plain `git push` from that branch would therefore fail. But `git push --all`, `git push --mirror` or `git push origin pre-squash-backup` would upload the whole old history, and nothing guards against that.

Fix: delete the GitHub repository, recreate it empty and private, and push only `main` (982302b). This is cheap, since the repository has no forks, PRs, releases, issues of record or Actions history. Afterwards, check that `gh api repos/…/commits/6d4226e53f1775bdf73af333b18b51cb251dd430` (and the other four SHAs) return 404/422, and that `/activity` shows only the new push. The alternative is to ask GitHub Support to remove the dangling commits and cached views, then check the same way.

## Q2. Current tree (origin/main = 982302b): ISSUE (minor, non-blocking)

Method: every one of the 221 tracked files was read from git objects (`git cat-file`) and scanned for:

- email addresses;
- `/Users/…`, `/private/tmp|var`, `/tmp/`, `/var/folders`, `~/Documents|.venvs|.claude|.codex|Library`, `/home/…`, the local user name and `hm-ai`;
- session markers (`claude-501`, `scratchpad`, `session id`), agent, tool and message identifiers, and UUIDs;
- token and credential patterns (GitHub PATs, `sk-`, AWS keys, private-key blocks, Bearer, `api_key`, `access_token`).

The PDF was also checked: decompressed streams, `pdfinfo`, PTEX.FileName.

Clean:

- **No email address of any kind** occurs in any tracked file, so there is no owner gmail and no third-party address. Commit identity is noreply.
- **No absolute local paths.** Reports use the placeholders `<scratch>`, `<venv>`, `<repository>`, `<home>` and `<workspace>`. The PDF metadata holds only title, author, `pdfTeX-1.40.22` and the TeX Live banner. It has no PTEX.FileName and no paths.
- **No tokens or credentials.**
- **No extracted paper bodies.** None of the 16 `.txt` extractions, PDFs, HTML pages, `young-v1.tex`, `teobanica_041.tex` or `gh_readme_*.md` files are tracked; `git log --diff-filter=A` shows that none of the ignored PDF, HTML or `.err` files was ever committed. The `.tex` files under `audit/inputs/` are the author's own (two-thirds paper and this paper; `\author{Jeffery Kline}`).
- The UUIDs found are Zenodo, OpenAlex and Hexagon record and file identifiers in public API metadata, not session identifiers. The `scratchpad` hits in `audit/search/rescan-2026-12-15/gh_code_ctrl2.json` (line 1) are path names inside third-party GitHub repositories returned by code search, not local paths.

Findings (all non-blocking; D2 and D3 need an author decision):

- **D1. hex_api.json is a scraped third-party HTML page.** `audit/search/priority/hex_api.json` is a Hexagon "Sign in" page (CSS and markup, about 4 KB) saved under a `.json` name, so it gets past the `audit/search/**/*.html` rule. It contains no paper text, and its `@` characters are CSS `@font-face`. Recommendation: untrack it and add its digest to `audit/THIRD-PARTY-LOCAL.sha256`, or note in `querylog.tsv` that the API returned a login page.
- **D2. aim-026.md has no recorded source.** `audit/search/aim-026.md` (1.7 KB) looks like a page copied from a problem catalogue: "026. Hadamard matrices in every admissible order", with Area, Status, References and Status-review sections, "Checked on 2026-09-08". No query log or report in the tree records where it came from or under what licence; it appears only in the first commit. Recommendation: identify the source. If it is someone else's page, replace it with a citation and URL and keep the copy local. Verdict on this item: UNCERTAIN.
- **D3. Full-text-sized fields in raw API dumps.** Zenodo search dumps carry very long `metadata.description` fields from unrelated third-party records. Eight records exceed 8 KB. The largest are:
  - Zenodo 25243872, 715 KB, in `audit/search/rescan-2026-12-15/zenodo_partial_Hadamard.json`;
  - 21937632, 205 KB, in `audit/search/priority/zen_b1.json` and `zen_b2.json`;
  - 8070011, 68 KB, in `audit/search/priority/zen_beder.json`;
  - 25208179, 53 KB, in `zen_b2.json`.

  These descriptions are essentially full essays. The records are licensed CC-BY-4.0 or Apache-2.0, and as I recall (not checked today) Zenodo releases record metadata under CC0, so redistribution is probably lawful. It still sits awkwardly with the project's stated policy that third-party documents are not redistributed, and it accounts for most of the 2 MB of `audit/search/`. The Hexagon RSS dumps (`audit/search/priority/hex_rss.xml`, `audit/search/rescan-2026-12-15/hexagon_rss.xml`) carry 51 full abstracts each (up to 3.2 KB), and I did not establish their licence. The arXiv API dumps carry abstracts; arXiv metadata is CC0, as I recall. OpenAlex, Crossref and Semantic Scholar dumps are bibliographic. Recommendation: either keep the raw dumps (bibliographic metadata, defensible) and say so in `ADMISSION.md` or `VERIFICATION.md`, or replace each with a trimmed record (id, DOI, title, creators, date, query) and move the raw dumps to the local-with-digest list.
- **D4. Local folder names in relative links.** The frozen inputs `audit/inputs/{barrier,certificates}/redirect.md.txt` (line 3) contain relative links such as `../young-algebra-enlarge-2026-12-09/…` and `../../partial-hadamard-two-thirds_release/…`. These reveal local workspace folder names but no absolute path. `audit/ledger.md` line 31 names `~/.venvs/release-tooling`. Both are cosmetic, and the inputs are frozen by digest, so leaving them is reasonable.

## Q3. Completeness: OK

- `git diff --name-status pre-squash-backup origin/main` shows only `M audit/ledger.md` (+5 lines, the new final section) and `M MANIFEST.sha256` (the ledger digest). Across the whole old history (6d4226e→2e582d0), the only deletions are the 16 intended `.txt` extractions. The 16 inputs renamed to `*.md.txt` were byte-identical renames (R100). The paper, code, checks, Node copies, data, reports, ledger, `ADMISSION.md`, `VERIFICATION.md`, `CITATION.cff`, `CORRECTIONS.md` and `LICENSE` are all present.
- In a clean `git archive origin/main` extraction:
  - `shasum -a 256 -c MANIFEST.sha256`: **220/220 OK**. The manifest covers every tracked file except itself.
  - `audit/reports/SHA256SUMS`: **10/10 OK**.
  - `audit/INPUTS-2026-12-15.sha256`: 27 OK, 5 missing. `audit/inputs/assembled.sha256`: 5 OK, 1 missing. The missing files are exactly the six untracked `young-v1.tex` copies, as documented.
  - `make verify` (venv Python): **"Verification transcript MATCH"**.
  - `make paper`: the rebuilt `main.pdf` is **byte-identical** to the tracked PDF and to the SHA-256 in `VERIFICATION.md` (abbf90dc…).
- Non-blocking documentation issue: `audit/reproduction.md` refers to commits that are no longer in the published history: line 3 (`6d4226e`, "full hash in git"), line 15 (4a51e7d) and line 26. So does `audit/ledger.md`: line 214 ("previous digests are in git history (commit edc46cd)"), line 235 (3638ab3) and line 243. A public reader cannot resolve these, and they point at exactly the SHAs that GitHub still serves (Q1). Recommendation: add a ledger and reproduction note saying the history was squashed into 982302b and that the earlier hashes refer to the author's local archive. Optionally record a clean replay of the final tree; I ran one here (above).

## Q4. Ignore coverage: OK (with a fragile rule)

- `git status --porcelain` is empty, so no file is untracked and unignored.
- `git status --ignored` lists 663 ignored paths: 570 under `.venv/`, 9 under `build/`, and 84 others. Of the 84, 72 are exactly the 72 entries of `audit/THIRD-PARTY-LOCAL.sha256`, and `shasum -a 256 -c` gives **72/72 OK** in the working directory. The other 12 are `.venv` filenames containing spaces and ten empty `audit/search/rescan-2026-12-15/*.err` files, which are the project's own stderr captures.
- The listed and ignored sets match exactly: no listed file is missing, and no ignored third-party file is unlisted.
- Fragility: the rule for extracted texts names each file. `git check-ignore` confirms that a new `audit/search/priority/new.txt` would **not** be ignored, while `new.pdf` would. The failure mode that caused this incident therefore still exists. Recommendation in Q6.

## Q5. Residual exposure: ISSUE

Known (verified here):

1. **GitHub:** five old commits are still fetchable by SHA through the API (Q1). The activity feed records the before-SHA 3638ab3 of the force-push. Through its parents 91120b4 → 4a51e7d → 9b1323c → edc46cd → f75db98 → … → 6d4226e it reaches every pushed old commit. Pushed old commits: 6d4226e, d485ad4, 5ffda25, 00c9a2f, f75db98 (first push); edc46cd, 9b1323c, 4a51e7d, 91120b4; 3638ab3. Commits 6d4226e through edc46cd contain the 16 extracted texts (nine of them hold email-like strings, about 20 in total, some gmail) and the nine reports with `/Users/…`, `/private/tmp/…` and scratch-session paths.
2. **Local:** the branch `pre-squash-backup` (11 commits) and the reflogs (`main@{1..11}`, `origin/main@{1..3}`) reach all old commits. Clean extractions of the old trees sit in the session scratchpad: `clean-6d4226e/` contains the 16 texts, and `clean-4a51e7d/` is also there. All of this is local and has no push path except by an explicit `--all`/`--mirror`/named push.
3. **External reviewer:** the ledger (lines 210 and 235) says an outside reviewer verified the manifest and transcripts on the private repository and "confirmed local and private copies match at 3638ab3". A clone at 3638ab3 contains the full old history. The owner is the only collaborator, so I could not tell how the reviewer got access. If it was through the owner's account or a third-party service's GitHub connector, that service may also hold a copy.

Uncertain:

- Whether and when GitHub garbage-collects dangling commits in this repository. It has not happened in the roughly 2 hours since the force-push. I have no source in hand for a retention period, so I make no claim about one.
- My recollection of GitHub's own guidance ("Removing sensitive data from a repository") is that a force-push does not by itself remove the commits from GitHub, and that one should contact GitHub Support or delete the repository. I did not re-read that page in this review, so treat it as recollection. The behaviour observed above agrees with it.
- Whether GitHub keeps backups or caches after a repository is deleted. That is outside what the API can show.
- Whether the external reviewer, or a service acting for them, still holds a clone.

## Q6. Root cause and recommended safeguards

How it happened (from the git history and the ledger):

1. **The first commit was made with ignore rules by file extension.** At 6d4226e the third-party rules were `audit/search/**/*.pdf`, `audit/search/**/*.html` and `audit/inputs/**/young-v1.tex`. The priority lane ran `pdftotext` and saved its output as `.txt` next to the PDFs. No rule covered `.txt`, so the 16 extractions were committed with the rest of the tree in the initial commit.
2. **The reports were written with real paths.** The examiner subagents recorded their scratch scripts and interpreter by absolute path (`/private/tmp/…`, `/Users/…`, `~/.venvs/…`), and the reports were frozen and hashed as they were.
3. **No content-level privacy check before the first push.** The audit lanes covered mathematics, certificates and priority; there was no hygiene or privacy lane. `release_audit.py` (in `research-release-skills/skills/admit-research-release/scripts/`) checks commit and tagger emails against the noreply pattern, stale "private" wording and links. It does not scan file contents for absolute paths, email addresses or third-party full text. Its `--state candidate` run on this repository failed only on Markdown links (ledger line 193). The first push (branch creation at f75db98, 15:33Z) therefore uploaded the material.
4. **Detected by an outside reviewer, not by the pipeline** (ledger lines 208–215). The fix in 9b1323c untracked the files going forward, but the next push (91120b4) added to history that already contained them.
5. **The remediation was not completed as approved.** The author approved squash plus delete-and-recreate. Only squash plus force-push was done, and the ledger records it as if the removal were complete.

Recommended safeguards:

- **Allow-list, not deny-list, for search material.** Save all downloaded or extracted third-party material under one local directory, such as `audit/search/_local/`, with a single rule `audit/search/_local/`. Alternatively, ignore everything under `audit/search/` with `audit/search/**` and re-include only `*.json`, `*.xml` and `*.tsv` metadata that has been checked to be HTML-free. Never name ignore rules file by file.
- **A pre-commit and pre-push content scan**, added to `release_audit.py` and run in `--state candidate`. It should fail on any tracked file that:
  - matches `/Users/`, `/private/`, `/var/folders/`, `/tmp/`, `~/`, or the local user name;
  - contains an email address other than the noreply identity;
  - matches token patterns;
  - is HTML under a non-HTML extension;
  - is a `.txt` of more than about 20 KB under `audit/search/`;
  - contains a JSON string field of more than about 20 KB.

  Run the same scan over **every commit to be pushed** (`git rev-list origin/main..HEAD`, or all commits on the first push), not only over the tip.
- **A privacy and hygiene lane** in the adversarial audit before the first push of any repository, even a private one.
- **Placeholders at write time.** Examiner briefs should tell agents to write `<scratch>` and `<venv>` in reports, not absolute paths.
- **Verify a history rewrite on the server.** After any rewrite, check that `gh api repos/…/commits/<old-sha>` returns 404/422 for every previously pushed SHA, and that `/activity` and `git ls-remote` show only the new history. Only then record "removed from GitHub" in the ledger.
- **Keep the backup away from the push path.** Move `pre-squash-backup` into a separate local bare repository or bundle (`git bundle create …`) outside the release checkout, or add a `pre-push` hook that rejects any ref other than `main` and any commit not descended from 982302b.
- **Before making the repository public:** delete and recreate the repository, or use GitHub Support. Add the ledger and `reproduction.md` note about the squashed hashes. Decide on D1–D3. Ask the external reviewer to delete any clone made before 982302b.
