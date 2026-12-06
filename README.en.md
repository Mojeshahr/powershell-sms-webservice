<div align="center">

<a href="https://payam-resan.com">
  <img src=".github/assets/logo.svg" width="64" height="64" alt="Payam Resan">
</a>

<h1>PowerShell examples for the Payam Resan SMS web service</h1>

Talk to the <a href="https://payam-resan.com"><b>Payam Resan SMS panel</b></a> from PowerShell<br>
One runnable file per API method, with no dependencies

[![API](https://img.shields.io/badge/API-V4%20%26%20V3-0a7cbd)](https://payam-resan.com)
[![PowerShell](https://img.shields.io/badge/PowerShell-5.1%2B-5391fe)](https://learn.microsoft.com/powershell)
[![Dependencies](https://img.shields.io/badge/dependencies-none-2ea44f)](#quick-start-v4--recommended)
[![License](https://img.shields.io/badge/license-MIT-6e7781)](LICENSE)

<a href="README.md">فارسی</a> · <b>English</b>

</div>

<sub>Looking for another language? The same examples exist for the others at
[github.com/Mojeshahr](https://github.com/Mojeshahr).</sub>

---

## Quick start (V4 — recommended)

V4 is recommended for new integrations. V3 examples remain available for
compatibility and reference.

```powershell
git clone https://github.com/Mojeshahr/powershell-sms-webservice.git
cd powershell-sms-webservice

$env:PAYAM_RESAN_API_KEY = '123456-XXXXXXXXXXXXXXX'
$env:PAYAM_RESAN_SENDER  = '30004040'

.\examples\v4\get-account-info.ps1
```

Start with [get-account-info.ps1](examples/v4/get-account-info.ps1): it sends
nothing, spends no credit, and checks your key and connection. It prints your
balance in rials and the sender lines allowed for your key.

**Requires** Windows PowerShell 5.1 or PowerShell 7. Nothing else to install:
`Invoke-RestMethod` ships with the shell. The examples read environment variables;
they do not load [.env.example](.env.example) or a `.env` file automatically.

Before running a send example, replace its sample recipients and values. At the
production URL it sends real messages and spends credit:

```powershell
.\examples\v4\send-bulk.ps1
```

For template operations, set `PAYAM_RESAN_TEMPLATE_KEY` to an approved key from
[GetToken](examples/v4/get-token.ps1). Set `PAYAM_RESAN_GROUP_ID` to an existing
phonebook group id for contact changes, and `PAYAM_RESAN_CAMPAIGN_ID` to a campaign
id for finalization or reports. Keep these ids as strings. These settings are
listed in [.env.example](.env.example). Phonebook operations change account data;
finalizing or submitting a campaign can send messages and spend credit.

All requests include the `source-app: fsc-powershell` header, which identifies
the calling application in API request logs. Authentication still uses the API key.

---

## Which V4 method do I want

| If you want to… | Use |
|---|---|
| send the same text to several people and track each one | `SendBulk` or `Send` (POST) |
| send a different text to each recipient | `SendMultiple` |
| send a 4–8 digit SMS code without a dedicated template | `SendOtp` |
| read a code by voice call | `SendVoiceOtp` |
| send an approved template to one person | `SendTokenSingle` |
| send a template with semicolon-separated values | `SendTokenSingleConcatParam` |
| send one template with individual values and tracking ids | `SendTokenMulti` |
| manage phonebook groups and contacts | `phonebook/*` methods |
| estimate the cost of a campaign before sending | `campaign/draft` |

---

## The V4 methods (recommended)

The 26 standalone examples in [examples/v4/](examples/v4/) use the production
base URL `https://www.payam-resan.com/uapi/v4` and follow the
[V4 specification](https://github.com/Mojeshahr/sms-webservice-spec/tree/main/specs/v4).

| Example | HTTP and path | What it does |
|---|---|---|
| [get-account-info.ps1](examples/v4/get-account-info.ps1) | `POST /GetAccountInfo` | Balance and allowed sender lines |
| [send.ps1](examples/v4/send.ps1) | `POST /Send` | One text to recipients with tracking ids |
| [send-bulk.ps1](examples/v4/send-bulk.ps1) | `POST /SendBulk` | One text to many recipients |
| [send-multiple.ps1](examples/v4/send-multiple.ps1) | `POST /SendMultiple` | A different text per recipient |
| [send-otp.ps1](examples/v4/send-otp.ps1) | `POST /SendOtp` | A 4–8 digit SMS code without a dedicated template |
| [send-voice-otp.ps1](examples/v4/send-voice-otp.ps1) | `POST /SendVoiceOtp` | A 4–8 digit code by voice; also accepts landlines |
| [send-token-multi.ps1](examples/v4/send-token-multi.ps1) | `POST /SendTokenMulti` | One approved template to several recipients |
| [send-token-single.ps1](examples/v4/send-token-single.ps1) | `POST /SendTokenSingle` | A template with individual parameters |
| [send-token-single-get.ps1](examples/v4/send-token-single-get.ps1) | `GET /SendTokenSingle` | The same, with query parameters |
| [send-token-single-concat-param.ps1](examples/v4/send-token-single-concat-param.ps1) | `POST /SendTokenSingleConcatParam` | A template with semicolon-separated parameters |
| [send-token-single-concat-param-get.ps1](examples/v4/send-token-single-concat-param-get.ps1) | `GET /SendTokenSingleConcatParam` | The same, with query parameters |
| [get-token.ps1](examples/v4/get-token.ps1) | `POST /GetToken` | Templates and approval statuses; does not generate a login token |
| [status-by-id.ps1](examples/v4/status-by-id.ps1) | `POST /StatusById` | Delivery status by message ids |
| [status-by-user-trace-id.ps1](examples/v4/status-by-user-trace-id.ps1) | `POST /StatusByUserTraceId` | Delivery status by your tracking ids |
| [get-inbox.ps1](examples/v4/get-inbox.ps1) | `POST /GetInbox` | Unread messages; returned messages are marked read |
| [phonebook-groups.ps1](examples/v4/phonebook-groups.ps1) | `POST /phonebook/groups` | List phonebook groups |
| [phonebook-group.ps1](examples/v4/phonebook-group.ps1) | `POST /phonebook/group` | Create a group |
| [phonebook-group-with-contacts.ps1](examples/v4/phonebook-group-with-contacts.ps1) | `POST /phonebook/group-with-contacts` | Create a group with contacts |
| [phonebook-contacts.ps1](examples/v4/phonebook-contacts.ps1) | `POST /phonebook/contacts` | Add or update group contacts |
| [phonebook-contacts-remove.ps1](examples/v4/phonebook-contacts-remove.ps1) | `POST /phonebook/contacts/remove` | Remove group contacts |
| [campaign-draft.ps1](examples/v4/campaign-draft.ps1) | `POST /campaign/draft` | Create a draft and cost estimate without sending |
| [campaign-draft-finalize.ps1](examples/v4/campaign-draft-finalize.ps1) | `POST /campaign/draft/finalize` | Finalize a draft for sending |
| [campaign-submit.ps1](examples/v4/campaign-submit.ps1) | `POST /campaign/submit` | Create and finalize a campaign in one request |
| [campaign-get.ps1](examples/v4/campaign-get.ps1) | `POST /campaign/get` | Campaign progress and costs |
| [campaign-search.ps1](examples/v4/campaign-search.ps1) | `POST /campaign/search` | Search campaigns, one page at a time |
| [campaign-recipients.ps1](examples/v4/campaign-recipients.ps1) | `POST /campaign/recipients` | Campaign recipients and their statuses, one page at a time |

In V4, `Send` and `SendBulk` both use POST and the same `SendBulkRequest` and
response schemas. Both accept multiple recipients with individual tracking ids;
the spec documents no behavioral difference beyond their endpoint paths.
Do not apply V3's GET-versus-POST distinction to V4.

Phonebook contacts are matched by `mobile`. `phonebook/contacts` updates an
existing number's details or adds a new number; replacing the number itself
requires adding the new contact and removing the old one. Check that the addition
succeeded before removing the old contact. `phonebook/groups` returns group
metadata and counts, not contact details; the spec has no contact-list endpoint.

**V4 field names and types matter.** POST JSON uses `apiKey`, `templateKey`,
`destination`, `p1`–`p10` or `p`; the two GET variants use `ApiKey`, `TemplateKey`,
`Destination`, `P1`–`P10` or `P`. Prefer POST to keep secrets out of URLs.
`Invoke-RestMethod` decodes JSON. Validate `success` as a boolean before
reading `errorCode`, `error`, `moreInfo` and `result`. HTTP `200` alone does not mean success;
HTTP `429` and other HTTP errors may lack that envelope. API error `20`
(`OtpApiLimitReached`) means the account's separate daily/nightly OTP quota is
exhausted; it is different from HTTP `429` request throttling.

Keep message, tracking, group and campaign ids as strings throughout, including
the `ids` and `userTraceIds` arrays in status requests. Use `userTraceId` where
supported and check `StatusByUserTraceId` after an uncertain outcome before
resending. The two single-template methods have no tracking-id input;
`SendTokenMulti` accepts one for each recipient. Template `status` values are
`1` pending, `2` approved, `3` rejected and `4` permanently rejected. The inbox
sender field is `from` (V3 uses `Form`); persist returned messages in a background
job because `GetInbox` marks them read.

V4 timestamps are Tehran local time (`UTC+03:30`) without `Z` or an offset.
Use `YYYY-MM-DDTHH:mm:ss` with optional fractional seconds for `date-time-local`
fields; inbox `time` uses `yyyy-MM-dd HH:mm:ss`. Campaign `sendTime: null` means
send immediately. A failed draft finalization retains the draft; a failed
`campaign/submit` deletes it. Campaign search and recipients use `page: 1`
through `totalPages`, returning `items` and `totalCount`; the server sets page
size. Wait for `recipientsSeeded: true` before requesting recipients. Campaign
recipient statuses have their own code table, separate from delivery statuses.
Amounts are in rials; `reducedCredit` is deducted credit minus refunded credit.
Campaign `createdAt` is the creation time, not the requested `sendTime`.
Do not infer immediate sending from a missing response `scheduledAt`; check the
campaign status. Completed processing does not mean every recipient received
the message; inspect recipient statuses. Campaign search lists API-created
campaigns, not necessarily all campaigns created in the account panel.

### V4 checks without production sends

Copy the selected V4 example and replace the URL prefix
`https://www.payam-resan.com/uapi/v4` with
`https://www.payam-resan.com/uapi/v4/sandbox`, keeping the method path and any
query string. Set the environment variables required by the example, then run
the copy with PowerShell.

The sandbox sends no real messages and spends no credit. `SendMultiple` is not
supported there; HTTP `404` or `405` is not a passing test. Other unsuccessful
HTTP responses or missing/invalid response envelopes are failures. Sandbox
checks do not verify the production key, permissions or delivery.

---

## Windows PowerShell 5.1 or PowerShell 7

Both. But three things in these examples are there only for 5.1, and removing
any of them leaves something that still works on 7 and breaks on 5.1:

**The files are saved with a BOM.** Windows PowerShell 5.1 reads a BOM-less
file using the system ANSI codepage, so the Persian text inside the script
arrives mangled and sometimes will not even parse. PowerShell 7 assumes UTF-8
and does not care, which is precisely what makes this easy to break without
noticing. `check-encoding.sh` is the guard.

**The body is sent as bytes, not as a string.** Give 5.1 a string and
`Invoke-RestMethod` encodes it with the default codepage, so a Persian message
arrives as question marks:

```powershell
-Body ([System.Text.Encoding]::UTF8.GetBytes($payload))
```

**Do not drop `-Depth` from `ConvertTo-Json`.** The default depth on 5.1 is 2,
so `recipients` is silently turned into the string
`System.Collections.Hashtable` and the service answers with a confusing error.

The `Tls12` line is there for older Windows builds that still default to
TLS 1.0 and get refused by the service.

## Running from Task Scheduler

The reader this repository is written for is a Windows server administrator,
and there a script usually runs from the scheduler rather than a console. Two
things matter.

Put the key in a **machine-level** environment variable, not in the task and
not in the code:

```powershell
[Environment]::SetEnvironmentVariable('PAYAM_RESAN_API_KEY', '123456-XXX', 'Machine')
```

And set the execution policy for that one call rather than permanently:

```
powershell.exe -NoProfile -ExecutionPolicy Bypass -File C:\scripts\send-bulk.ps1
```

## Using the V4 examples in your own project

Every example is independent of this repository, so copying the selected file
into your project is enough. If you need several methods together, wrap each
file's body in a `function` and take the key as a parameter. Preserve the UTF-8
byte body, JSON depth and TLS setting when copying it.

`Invoke-RestMethod` throws on HTTP errors and transport failures. In a long-running
application, catch these failures. A send timeout leaves the outcome unknown:
check `StatusByUserTraceId` before resending when the method supports tracking.
The standalone examples stop on a failed API response with exit code `1`.

---

## V3 compatibility and reference

Existing integrations can continue using [examples/v3/](examples/v3/), with base
URL `https://www.payam-resan.com/api/V3`. Check the key and connection without
sending anything:

```powershell
.\examples\v3\account-info.ps1
```

### The V3 methods

| Example | HTTP and path | What it does |
|---|---|---|
| [account-info.ps1](examples/v3/account-info.ps1) | `POST /AccountInfo` | Balance and active sender lines |
| [send.ps1](examples/v3/send.ps1) | `GET /Send` | One text to one or more numbers, over GET |
| [send-bulk.ps1](examples/v3/send-bulk.ps1) | `POST /SendBulk` | One text to many recipients, with tracking ids |
| [send-multiple.ps1](examples/v3/send-multiple.ps1) | `POST /SendMultiple` | A different text per recipient |
| [send-token-single.ps1](examples/v3/send-token-single.ps1) | `POST /SendTokenSingle` | Send a template to one number |
| [send-token-single-get.ps1](examples/v3/send-token-single-get.ps1) | `GET /SendTokenSingle` | The same, over GET |
| [send-token-single-concat-param.ps1](examples/v3/send-token-single-concat-param.ps1) | `POST /SendTokenSingleConcatParam` | Send a template with its parameters in one string |
| [send-token-single-concat-param-get.ps1](examples/v3/send-token-single-concat-param-get.ps1) | `GET /SendTokenSingleConcatParam` | The same, over GET |
| [send-token-multi.ps1](examples/v3/send-token-multi.ps1) | `POST /SendTokenMulti` | One template, many recipients |
| [token-list.ps1](examples/v3/token-list.ps1) | `POST /TokenList` | Your templates and their approval status |
| [status-by-id.ps1](examples/v3/status-by-id.ps1) | `POST /StatusById` | Delivery status by the service's id |
| [status-by-user-trace-id.ps1](examples/v3/status-by-user-trace-id.ps1) | `POST /StatusByUserTraceId` | Delivery status by your own id |
| [get-inbox.ps1](examples/v3/get-inbox.ps1) | `POST /GetInbox` | Messages people sent to your lines |

V3 uses `ApiKey`, `Success`, `ErrorCode`, `Error` and `Result`. All 13 operations
document HTTP `200`, `429` and default error responses; an HTTP error may lack
the normal envelope. Each example validates `Success` before checking it.
`ErrorCode` is meaningful only when `Success` is false.

For production sending on V3, prefer `SendBulk` to the GET `Send` method.
Recipient numbers have no leading zero: `9121112222` or `989121112222`.
`SendBulk`, `SendMultiple` and `SendTokenMulti` accept at most 99 recipients per
request. Send a unique numeric `UserTraceId` wherever supported. V3
`SendTokenSingle` has no tracking-id input; use `SendTokenMulti` with one
recipient if tracking is needed. `SendTokenSingleConcatParam` also has no
tracking-id input; its response tracking field is nullable.

`SendTokenSingleConcatParam` sends template values in one `p` string separated
by `;` in placeholder order, instead of individual `p1` to `p10` fields. The
examples use `BARCODE-AAA;شیراز` for `{1}` and `{2}` of the `postcode` template.
GET examples use `EscapeDataString` to encode exactly once; do not encode the
text beforehand.

Delivery codes `0`, `1`, `2`, `3` and `10` are pending. Poll at intervals of a
few minutes and branch on `StatusCode`, not the Persian `Status` text. After an
uncertain send, use `StatusByUserTraceId`; code `8` means the id was not found.
**V3 `GetInbox` permanently removes all messages it returns.** Persist them in
the same scheduled run. The sender field is spelled `Form`.

For V3 sandbox checks, replace `/api/V3/` with `/api/V3SandBox/` in a copy of the
example. The sandbox sends no messages and spends no credit. It accepts any
key and returns simulated credit, sender lines and templates; `TokenList` is
implemented there. Success does not validate the production key or account data.

---

## Key safety

The key is a secret. It does not belong in a code repository, in browser
JavaScript, or in a mobile app bundle. It belongs in an environment variable,
which is where every example here reads it from.

If a key leaks, issue a new one from the panel. A deleted key never comes back.

## Layout

| Path | What it holds |
|---|---|
| [examples/v4/](examples/v4/) | 26 standalone V4 operations; recommended for new integrations |
| [examples/v3/](examples/v3/) | 13 standalone V3 operations for compatibility and reference |
| [check-encoding.sh](check-encoding.sh) | Checks every version's scripts for a UTF-8 BOM |
| [.env.example](.env.example) | Environment variable examples |

Versioned folders keep V4 and V3 examples separate.

## Documentation and support

The full guide to the web service is at
[docs.payam-resan.com](https://docs.payam-resan.com), and the machine-readable
OpenAPI description is in
[sms-webservice-spec](https://github.com/Mojeshahr/sms-webservice-spec).

Question or bug? [Open an issue](https://github.com/Mojeshahr/powershell-sms-webservice/issues)
or contact [support](https://payam-resan.com).

## License

Released under the MIT license. Full text in [`LICENSE`](LICENSE).

<br>
<div align="center">
  <sub>
    <img src=".github/assets/logo.svg" width="16" height="16" alt="" align="top">
    &nbsp;<b>Payam Resan SMS Panel - Moje Shahr</b>&nbsp;
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset=".github/assets/mojeshahr-dark.svg">
      <img src=".github/assets/mojeshahr-light.svg" width="16" height="16" alt="" align="top">
    </picture>
  </sub>
  <br>
  <sub>
    <a href="https://payam-resan.com">payam-resan.com</a>
    &nbsp;·&nbsp;
    <a href="https://mojeshahr.ir">mojeshahr.ir</a>
  </sub>
</div>
