# Datacircle's Homebrew tap

Find the best GTM APIs from the terminal, on macOS or Linux. The `datacircle` command shows every API, who is best for each and every plan, from [Datacircle](https://datacircle.dev)'s open API. No key, no sign-up.

## Install

```sh
brew install waynehamadi/datacircle/datacircle
```

Or `brew tap waynehamadi/datacircle` and then `brew install datacircle`. Upgrade with `brew upgrade datacircle`.

## Use

```sh
datacircle apis                                    # every API, with its best plan
datacircle best email-finder                       # who is best for an API
datacircle plans --api email-finder --sort price   # an API's plans, lowest price per 1,000 first
datacircle provider bright-data                    # one provider's rank and plans on each API
```

Each command makes one call to https://api.datacircle.dev/v1: `GET /apis`, `GET /apis/{slug}/best`, `GET /plans` and `GET /providers/{slug}`. Add `--json` for the API's answer, or `--jq <expr>` to filter it.

Its code and every flag: [waynehamadi/datacircle-cli](https://github.com/waynehamadi/datacircle-cli). More at https://datacircle.dev.
