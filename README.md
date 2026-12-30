# Homebrew tap for Permit

[Permit](https://github.com/glutamate-dev/permit) lets Claude Code and Codex work
with AWS without giving them your login.

```sh
brew install glutamate-dev/tap/permit
permit on
```

Update with `brew upgrade permit`. Before you uninstall, run `permit off`.

## Release a new version

1. Tag `vX.Y.Z` in the `permit` repository and publish a GitHub release for it.
2. Open the pull request for the formula:

   ```sh
   brew bump-formula-pr --no-fork --version=X.Y.Z glutamate-dev/tap/permit
   ```

3. When its checks pass, publish the bottle. Do not merge the pull request yourself.

   ```sh
   gh workflow run publish.yml --repo glutamate-dev/homebrew-tap \
     -f pull_request=NUMBER -f head_sha=COMMIT
   ```

The workflow attests and uploads the bottle, then pushes the formula to `main`.
