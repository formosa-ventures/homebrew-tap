# Homebrew tap for Arneb

[Arneb](https://github.com/formosa-ventures/arneb) is a distributed SQL query
engine. This tap installs its command-line binary on macOS and Linux:

```bash
brew install formosa-ventures/tap/arneb
arneb --version
```

`brew upgrade arneb` picks up new releases. Other ways to install are in the
[install guide](https://arneb.io/guide/install).

`Formula/arneb.rb` is generated: each Arneb release renders it from
`packaging/homebrew/arneb.rb.in` in the Arneb repository and attaches it to
the release, and the workflow here copies the latest one in. Change the
template there, not the file here.
