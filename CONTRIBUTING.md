# Contributing

Maintainer notes for this repository: the rules that keep it consistent with the
other repositories in this organisation and with the documentation site.

For usage, start with the V4 quick start in [README.en.md](README.en.md).
V3 examples remain available for compatibility and reference.

## Rule one: no dependencies

An example runs with a stock PowerShell and nothing else. `Invoke-RestMethod`
ships with the shell, so there is no module from the gallery, no `Install-Module`
and no helper from this repository. A reader copies the file into their script
and it works.

## Rule two: write for 5.1, not just for 7

The reader is a Windows server administrator, which in practice means Windows
PowerShell 5.1. Three things in every example exist only for that, and each one
still works on 7 if removed, which is what makes them easy to lose:

- **A UTF-8 BOM at the start of the file.** Without it 5.1 reads the file with
  the system ANSI codepage and the Persian text is destroyed. `./check-encoding.sh`
  is the guard; git cannot enforce this, since a BOM is ordinary content to it.
- **The body sent as bytes:** `[System.Text.Encoding]::UTF8.GetBytes($payload)`.
  Hand 5.1 a string and it encodes with the default codepage, so a Persian
  message arrives as question marks.
- **`-Depth` on `ConvertTo-Json`.** The default on 5.1 is 2, and `Recipients`
  then serialises as the literal string `System.Collections.Hashtable`.

The `Tls12` line belongs to the same family: older Windows builds still default
to TLS 1.0 and the service refuses them.

## Rule three: ordered hashtables

Payloads use `[ordered]@{ … }`, not `@{ … }`. A plain hashtable has no order, so
the generated JSON comes out shuffled and no longer lines up with the field
order in the reference page. `[ordered]` costs nothing and keeps the two
readable side by side.

## Rule four: the examples are the documentation

Each file carries `# docs:start` and `# docs:end`. The region between them is
lifted verbatim into the method's page on docs.payam-resan.com, so it is read by
people who have never seen this repository.

Two consequences:

- **Full-line comments are stripped** when the region is lifted. Anything the
  reader must see has to be code. The `Success` check is an `if`, not a note.
- The file name matches the reference page slug exactly: `send-bulk.ps1`,
  `status-by-user-trace-id.ps1`. A path with two variants gets two files, the
  plain name for `POST` and a `-get` suffix for `GET`.

The API reference is available at [docs.payam-resan.com](https://docs.payam-resan.com).

## Rule five: check Success, never the status code

All V4 and V3 operations document `200`, `429` and default error responses.
HTTP errors may lack the normal envelope. `Invoke-RestMethod` throws on HTTP
and transport failures. Validate the boolean success field before using it.
V4 uses lowercase field names:

```powershell
if ($response.success -isnot [bool]) {
    Write-Error 'ساختار پاسخ وب‌سرویس معتبر نیست.'
    exit 1
}

if (-not $response.success) {
    if ($response.moreInfo) {
        Write-Output "جزئیات: $($response.moreInfo)"
    }
    Write-Error "ناموفق. کد $($response.errorCode): $($response.error)"
    exit 1
}
```

V3 uses `Success`, `ErrorCode`, `Error` and `Result`. Do not change the casing
of its request fields to match V4. Every request in both versions includes
`-Headers ([ordered]@{ 'source-app' = 'fsc-powershell' })`.

## Rule six: a version is a folder

A new service version means a new `examples/v<n>/`. No file inside an existing
version folder is moved or renamed; older versions still have users.

## Secrets

The key comes from `PAYAM_RESAN_API_KEY` in the environment. No key, no real
phone number and no customer name goes into a file here, not even a dead one.
Example numbers are `9121112222` upward and the example key is
`123456-XXXXXXXXXXXXXXX`.

## Layout

| Path | What it holds |
|---|---|
| [examples/v4/](examples/v4/) | 26 self-contained V4 operations; recommended for new integrations |
| [examples/v3/](examples/v3/) | 13 self-contained V3 operations for compatibility |
| `check-encoding.sh` | checks that every example starts with a BOM |
| `.env.example` | the environment variables the examples read |

## Before every commit

```bash
./check-encoding.sh

for f in examples/v[0-9]*/*.ps1; do
	errors=$(pwsh -NoLogo -NoProfile -Command "
		\$e = \$null
		[void][System.Management.Automation.Language.Parser]::ParseFile('$f', [ref]\$null, [ref]\$e)
		\$e.Count
	")
	[ "$errors" = "0" ] || echo "FAILED $f ($errors parse errors)"
done
```

For V4 sandbox checks, replace `/uapi/v4/` with `/uapi/v4/sandbox/` in a copy
of an example. `SendMultiple` is not supported there. For V3, replace
`/api/V3/` with `/api/V3SandBox/`; `TokenList` returns simulated templates.
Sandbox checks send no real messages, spend no credit, and do not validate
production keys, permissions or delivery. Run Windows PowerShell 5.1 checks
on Windows when available; parsing and running on PowerShell 7 alone does not
verify 5.1 behavior.

## Git

Semantic messages, `type(scope): subject`, with no explanatory body and no
attribution trailer. Commits here are authored as Payam Resan.
