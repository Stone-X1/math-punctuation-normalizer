# Math Punctuation Normalizer

A local Python command-line tool for maintaining Chinese math notes in Markdown. Normalize punctuation in prose without rewriting recognized LaTeX, code, or links. It works with Obsidian vaults but is **not an Obsidian plugin**. There are no Python dependencies or network calls at runtime.

[中文说明](docs/README.zh-CN.md) · [Releases](https://github.com/Stone-X1/math-punctuation-normalizer/releases)

## Install

With Git and Python 3.9 or later:

```sh
git clone --branch v1.3.2 --depth 1 https://github.com/Stone-X1/math-punctuation-normalizer.git
cd math-punctuation-normalizer
python3 normalize_math_vault.py --version
```

Or download the source ZIP for that release, extract it, and run the same Python command from the extracted directory. On Windows, use `py -3` if `python3` is not available. Nothing needs to be installed into Obsidian.

The CLI is tested on Ubuntu with Python 3.9, 3.11, and 3.13. The shell demo below is for macOS and Linux.

## See it run on a scratch note

```sh
sh examples/demo.sh
```

The demo makes its own temporary folder, previews a synthetic note, applies the change, and restores the original from the generated backup. It never reads your vault. The actual diff for the Chinese math profile is:

```diff
-由 $f(x,y)=x^2+y^2$, 可得 $f(1,2)=5$。
+由 $f(x,y)=x^2+y^2$，可得 $f(1,2)=5$．
```

Only the prose punctuation changes. The comma inside the formula stays as it was.

## Use it on your notes

Start with one file. Choose `zh-math` for fullwidth Chinese prose punctuation or `bplus` for the historical ASCII punctuation and spacing behavior (the default).

```sh
python3 normalize_math_vault.py "/path/to/one-note.md" --profile zh-math --dry-run
```

Preview does not rewrite the note. It creates a local Markdown report with a summary, selected diffs, and skipped files or review warnings. Use `--report` to specify a new file; existing files are never overwritten by reports. If an automatic report name is taken, the tool appends a number. Reports can contain excerpts from your notes; keep them out of public repositories.

For a folder, take a separate backup first, review the preview, and use the same profile when applying:

```sh
python3 normalize_math_vault.py "/path/to/notes" --profile zh-math --dry-run
python3 normalize_math_vault.py "/path/to/notes" --profile zh-math --apply \
  --backup-dir "/path/outside/notes/backup"
```

The ZIP contains originals affected by that run, not a full vault backup. Review skipped files and pause concurrent editors or sync before applying to a shared folder.

## Undo an apply

Pass the same folder used for the folder conversion and the exact backup ZIP printed during apply. Preview the restore before committing it.

```sh
python3 restore_math_vault.py "/path/to/notes" "/path/to/backup.zip"
python3 restore_math_vault.py "/path/to/notes" "/path/to/backup.zip" --apply
```

Restore does not overwrite a file that has changed since normalization. It also backs up files it is about to replace. Neither bulk conversion nor restoration is an all-or-nothing transaction.

## Limits

This is a conservative text processor, not a complete Markdown or MathJax parser. Recognized formulas, code and links are protected; unfamiliar plugin syntax or ambiguous mixed-language text may be skipped or need manual review. Delimit literal examples with `<!-- punctuation: off -->` and `<!-- punctuation: on -->` on separate lines. It does not validate math or reconstruct earlier punctuation.

Run the regression tests with `python3 -m unittest -v test_normalize_math_vault.py`. Licensed under [MIT](LICENSE).
