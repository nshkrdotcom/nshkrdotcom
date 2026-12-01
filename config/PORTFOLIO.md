# Portfolio maintenance

The atlas comes from all pages of the public repository listings for
`nshkrdotcom` and `North-Shore-AI`. The profile skips private, disabled,
GitHub-archived, forked, and `nshkr-archive` repositories. The site also
lists GitHub-archived repositories with an Archived label, as it did before.
Both include the owned Jido integration fork. The upstream Jido repo is
linked in the architecture notes.

The atlas requires no manifest entry. Its categories come from the first
`nshkr-*` category topic in lexical order. Repositories without a category
appear under Other Projects. An `experimental` topic, an Elixir language
classification, or North Shore AI ownership supplies the default Experimental
status. The manifest’s `tiers` map assigns reviewed repos by lowercase owner/name. Tier 1 is recently maintained, Tier 2 is regular, and Tier 3 is the lowest non-experimental tier. A tier assignment overrides the Experimental default. Featured is independent.

Use `portfolio.json` for Featured. Each entry gives `repo`, `hex`, `summary`,
and an `evidence` object with `result`, `check`, `checked_at`, and `expires_at`.
Use UTC timestamps in `YYYY-MM-DDTHH:MM:SSZ` form. Record the version, test
command, and outcome in `check`. For a service SDK, the evidence must include
a compatibility check against that service and state the API or SDK version
covered. Star counts order the eligible featured projects.

The generators accept passing, unexpired evidence. Record a failed check as
`result: "fail"` to remove the feature on the next refresh. Evidence expires
without a manual change. Refreshing GitHub metadata does not run library
or upstream service tests.
