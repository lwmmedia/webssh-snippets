# CLAUDE.md

Mobile-first SSH snippets for the WebSSH client, mirrored to a public gist by
`.github/workflows/sync-gist.yml`. Read CONTRIBUTING.md before changing a
snippet: it holds the naming table and the acceptance checklist.

Hard rules for anything under `snippets/`:

- ASCII only, English only, first line is a `#` comment (purpose + output shape).
- Read-only, non-interactive, finishes in a few seconds, network calls capped.
- 8 output lines or fewer, narrow enough for a ~380px phone screen.
- No real hosts, IPs, domains, users or DNs: use `{{{ HOST }}}` (WebSSH
  connection host), `192.0.2.10`, `example.com`, `OU=PLACEHOLDER,DC=example`.
- Never renumber an existing file; take the next free prefix in the range.

Before pushing, run the `guard` job checks locally: `bash -n` and
`shellcheck -s bash` on `snippets/*.sh`, plus the IP, hostname, DC= and ASCII
greps from the workflow.
