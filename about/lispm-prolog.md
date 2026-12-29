Adds bounded ISO Prolog queries over your Org workspace (`tasks.org`, `memory.org`,
`blackboard.org`, and partitioned `inbox`) to LispM Agent, backed by the embedded SBCL Prolog
engine in `lispm-kernel`.

## What it does

- Projects Org headings, hierarchy, tags, properties, links, timestamps, and optional Merkle
  changed files into Prolog facts (`heading/5`, `parent/2`, `tag/2`, `prop/3`, `link/3`,
  `timestamp/3`, `file_changed/1`).
- Registers two deferred, read-only agent tools, `prolog_query` and `prolog_explain`, for
  transitive task dependencies, cycle detection, stale notes after file edits, approval waits,
  and multi-agent workspace conflicts.
- Provides `M-x lispm-prolog-query-interactive` to run preset or custom Prolog queries over
  your LispM Org files directly in Emacs.
- Exposes extension hooks (`lispm-prolog-extra-files-functions`,
  `lispm-prolog-extra-rules-functions`) so other plugins can contribute extra Org files and
  domain rules.

## Using it

After installing from the App Store, enable **Embedded Prolog queries** in Control Panel (or
set `lispm-prolog-enabled` to `t`).  While disabled, agents incur zero prompt or runtime
overhead.

Removing the extension in the App Store unloads it cleanly without touching your Org files.

## Where it comes from

Developed by LispMachineLab at
[github.com/LispMachineLab/lispm-prolog](https://github.com/LispMachineLab/lispm-prolog),
running against the embedded Prolog engine in
[lispm-kernel](https://github.com/LispMachineLab/lispm-kernel).
