# upstash-developer

An unofficial interface for the Upstash API. Not affiliated with or endorsed by Upstash.

Upstash's Developer API in Swift, written from Upstash's own description. Unofficial.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/upstash-developer", branch: "main")`
- `.product(name: "Upstash Developer", package: "upstash-developer")`
- `.product(name: "Upstash Developer HTTP Client", package: "upstash-developer")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Upstash Developer Test Support", package: "upstash-developer")`

## Products

- `Upstash Developer` (library)
- `Upstash Developer HTTP Client` (library)
- `Upstash Developer Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `UpstashDeveloperContracts.API.Auditlogs`

- `list()`: `GET /auditlogs`

### `UpstashDeveloperContracts.API.Qstash.DisableProdpack`

- `update(id:)`: `POST /v2/qstash/disable-prodpack/{id}`

### `UpstashDeveloperContracts.API.Qstash.EnableProdpack`

- `update(id:)`: `POST /v2/qstash/enable-prodpack/{id}`

### `UpstashDeveloperContracts.API.Qstash.Ipv4`

- `list()`: `GET /v2/qstash/ipv4`

### `UpstashDeveloperContracts.API.Qstash.MoveToTeam`

- `create(_:)`: `POST /v2/qstash/move-to-team`

### `UpstashDeveloperContracts.API.Qstash.NextToken`

- `update(id:)`: `POST /v2/qstash/next-token/{id}`

### `UpstashDeveloperContracts.API.Qstash.RollToken`

- `update(id:_:)`: `POST /v2/qstash/roll-token/{id}`

### `UpstashDeveloperContracts.API.Qstash.RotateToken`

- `update(id:)`: `POST /v2/qstash/rotate-token/{id}`

### `UpstashDeveloperContracts.API.Qstash.SetPlan`

- `update(id:_:)`: `POST /v2/qstash/set-plan/{id}`

### `UpstashDeveloperContracts.API.Qstash.Stats`

- `get(id:_:)`: `GET /v2/qstash/stats/{id}`

### `UpstashDeveloperContracts.API.Qstash.UpdateBudget`

- `update(id:_:)`: `PATCH /v2/qstash/update-budget/{id}`

### `UpstashDeveloperContracts.API.Qstash.User`

- `get(id:)`: `GET /v2/qstash/user/{id}`

### `UpstashDeveloperContracts.API.Qstash.Users`

- `list()`: `GET /v2/qstash/users`

### `UpstashDeveloperContracts.API.Redis`

- `changePlan(id:_:)`: `POST /v2/redis/{id}/change-plan`

### `UpstashDeveloperContracts.API.Redis.BackupAnalysis`

- `get(id:backupid:)`: `GET /v2/redis/backup-analysis/{id}/{backupid}`
- `update(id:backupid:)`: `POST /v2/redis/backup-analysis/{id}/{backupid}`

### `UpstashDeveloperContracts.API.Redis.CreateBackup`

- `update(id:_:)`: `POST /v2/redis/create-backup/{id}`

### `UpstashDeveloperContracts.API.Redis.Database`

- `get(id:_:)`: `GET /v2/redis/database/{id}`
- `delete(id:)`: `DELETE /v2/redis/database/{id}`
- `create(_:)`: `POST /v2/redis/database`

### `UpstashDeveloperContracts.API.Redis.Databases`

- `list()`: `GET /v2/redis/databases`

### `UpstashDeveloperContracts.API.Redis.DeleteBackup`

- `delete(id:backupId:)`: `DELETE /v2/redis/delete-backup/{id}/{backupId}`

### `UpstashDeveloperContracts.API.Redis.DisableAutoupgrade`

- `update(id:)`: `POST /v2/redis/disable-autoupgrade/{id}`

### `UpstashDeveloperContracts.API.Redis.DisableDailybackup`

- `update(id:)`: `PATCH /v2/redis/disable-dailybackup/{id}`

### `UpstashDeveloperContracts.API.Redis.DisableEviction`

- `update(id:)`: `POST /v2/redis/disable-eviction/{id}`

### `UpstashDeveloperContracts.API.Redis.EnableAutoupgrade`

- `update(id:)`: `POST /v2/redis/enable-autoupgrade/{id}`

### `UpstashDeveloperContracts.API.Redis.EnableDailybackup`

- `update(id:)`: `PATCH /v2/redis/enable-dailybackup/{id}`

### `UpstashDeveloperContracts.API.Redis.EnableEviction`

- `update(id:)`: `POST /v2/redis/enable-eviction/{id}`

### `UpstashDeveloperContracts.API.Redis.EnableTls`

- `update(id:)`: `POST /v2/redis/enable-tls/{id}`

### `UpstashDeveloperContracts.API.Redis.Insights`

- `get(id:_:)`: `GET /v2/redis/insights/{id}`

### `UpstashDeveloperContracts.API.Redis.ListBackup`

- `list(id:)`: `GET /v2/redis/list-backup/{id}`

### `UpstashDeveloperContracts.API.Redis.MoveToTeam`

- `create(_:)`: `POST /v2/redis/move-to-team`

### `UpstashDeveloperContracts.API.Redis.Rename`

- `update(id:_:)`: `POST /v2/redis/rename/{id}`

### `UpstashDeveloperContracts.API.Redis.ResetPassword`

- `update(id:)`: `POST /v2/redis/reset-password/{id}`

### `UpstashDeveloperContracts.API.Redis.RestoreBackup`

- `update(id:_:)`: `POST /v2/redis/restore-backup/{id}`

### `UpstashDeveloperContracts.API.Redis.Stats`

- `get(id:_:)`: `GET /v2/redis/stats/{id}`

### `UpstashDeveloperContracts.API.Redis.Traffic`

- `get(id:_:)`: `GET /v2/redis/traffic/{id}`

### `UpstashDeveloperContracts.API.Redis.UpdateBudget`

- `update(id:_:)`: `PATCH /v2/redis/update-budget/{id}`

### `UpstashDeveloperContracts.API.Redis.UpdateRegions`

- `update(id:_:)`: `POST /v2/redis/update-regions/{id}`

### `UpstashDeveloperContracts.API.Search`

- `list()`: `GET /v2/search`
- `create(_:)`: `POST /v2/search`
- `get(id:)`: `GET /v2/search/{id}`
- `delete(id:)`: `DELETE /v2/search/{id}`
- `resetPassword(id:)`: `POST /v2/search/{id}/reset-password`
- `transfer(id:_:)`: `POST /v2/search/{id}/transfer`
- `rename(id:_:)`: `POST /v2/search/{id}/rename`

### `UpstashDeveloperContracts.API.Search.Stats`

- `get()`: `GET /v2/search/stats`
- `get(id:_:)`: `GET /v2/search/{id}/stats`

### `UpstashDeveloperContracts.API.Team`

- `create(_:)`: `POST /v2/team`
- `delete(id:)`: `DELETE /v2/team/{id}`

### `UpstashDeveloperContracts.API.Teams`

- `list()`: `GET /v2/teams`
- `members(teamId:)`: `GET /v2/teams/{teamId}`

### `UpstashDeveloperContracts.API.Teams.Member`

- `create(_:)`: `POST /v2/teams/member`
- `delete(_:)`: `DELETE /v2/teams/member`

### `UpstashDeveloperContracts.API.Vector.Index`

- `list()`: `GET /v2/vector/index`
- `create(_:)`: `POST /v2/vector/index`
- `get(id:)`: `GET /v2/vector/index/{id}`
- `delete(id:)`: `DELETE /v2/vector/index/{id}`
- `rename(id:_:)`: `POST /v2/vector/index/{id}/rename`
- `resetPassword(id:)`: `POST /v2/vector/index/{id}/reset-password`
- `setPlan(id:_:)`: `POST /v2/vector/index/{id}/setplan`
- `transfer(id:_:)`: `POST /v2/vector/index/{id}/transfer`

### `UpstashDeveloperContracts.API.Vector.Index.Stats`

- `get()`: `GET /v2/vector/index/stats`
- `get(id:_:)`: `GET /v2/vector/index/{id}/stats`

## Laws

- `Upstash.Developer.API.Laws.reads(_:)`

## Left out

- Keeping or creating API keys: `Upstash.Developer.client(email:key:over:)` sends the address and the key it is given. A key is made in the Upstash console.
- The QStash and Workflow APIs themselves, which Upstash describes in files that state no licence.
- What a refusal says beyond a text: the description states no shape for errors, so `Upstash.Developer.Failure.refused` holds the status and, where Upstash sends a text, that text.

## Notice

`Tests/Fixtures/openapi.yaml` is Upstash's own description, 64 operations, copied from [upstash/docs](https://github.com/upstash/docs/blob/30105c07a80e/devops/developer-api/openapi.yaml) with 37 lines indented further and nothing else changed. It keeps its own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Upstash, which neither makes nor endorses it.

`swift run --traits Generator "Upstash Developer Generator" generate --description Tests/Fixtures/openapi.yaml` writes the code again, and `coverage` in the place of `generate` lists what is missing.
