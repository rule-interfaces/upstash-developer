# upstash-developer

An unofficial interface for the Upstash API. Not affiliated with or endorsed by Upstash.

Upstash's Developer API in Swift, written from Upstash's own description. Unofficial.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/upstash-developer", branch: "main")`
- `.product(name: "Upstash Developer", package: "upstash-developer")`
- `.product(name: "Upstash Developer HTTP Client", package: "upstash-developer")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Upstash Developer Test Support", package: "upstash-developer")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Start

`swift run --traits Generator "Upstash Developer Generator" generate --description Tests/Fixtures/openapi.yaml` writes the code again, and `coverage` in the place of `generate` lists what is missing.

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

## Interface

### Upstash_Developer

- `Upstash.Developer.API` (typealias)
- `Upstash.Developer.Key` (struct)
- `Upstash.Developer.Path` (struct)
- `Upstash.Developer.Path.Auditlogs` (struct)
- `Upstash.Developer.Path.Qstash` (struct)
- `Upstash.Developer.Path.Qstash.DisableProdpack` (struct)
- `Upstash.Developer.Path.Qstash.DisableProdpack.Item` (struct)
- `Upstash.Developer.Path.Qstash.EnableProdpack` (struct)
- `Upstash.Developer.Path.Qstash.EnableProdpack.Item` (struct)
- `Upstash.Developer.Path.Qstash.Ipv4` (struct)
- `Upstash.Developer.Path.Qstash.MoveToTeam` (struct)
- `Upstash.Developer.Path.Qstash.NextToken` (struct)
- `Upstash.Developer.Path.Qstash.NextToken.Item` (struct)
- `Upstash.Developer.Path.Qstash.RollToken` (struct)
- `Upstash.Developer.Path.Qstash.RollToken.Item` (struct)
- `Upstash.Developer.Path.Qstash.RotateToken` (struct)
- `Upstash.Developer.Path.Qstash.RotateToken.Item` (struct)
- `Upstash.Developer.Path.Qstash.SetPlan` (struct)
- `Upstash.Developer.Path.Qstash.SetPlan.Item` (struct)
- `Upstash.Developer.Path.Qstash.Stats` (struct)
- `Upstash.Developer.Path.Qstash.Stats.Item` (struct)
- `Upstash.Developer.Path.Qstash.UpdateBudget` (struct)
- `Upstash.Developer.Path.Qstash.UpdateBudget.Item` (struct)
- `Upstash.Developer.Path.Qstash.User` (struct)
- `Upstash.Developer.Path.Qstash.User.Item` (struct)
- `Upstash.Developer.Path.Qstash.Users` (struct)
- `Upstash.Developer.Path.Redis` (struct)
- `Upstash.Developer.Path.Redis.Backup` (struct)
- `Upstash.Developer.Path.Redis.BackupAnalysis` (struct)
- `Upstash.Developer.Path.Redis.BackupAnalysisStep` (struct)
- `Upstash.Developer.Path.Redis.Backups` (struct)
- `Upstash.Developer.Path.Redis.CreateBackup` (struct)
- `Upstash.Developer.Path.Redis.CreateBackup.Item` (struct)
- `Upstash.Developer.Path.Redis.Database` (struct)
- `Upstash.Developer.Path.Redis.Database.Item` (struct)
- `Upstash.Developer.Path.Redis.Databases` (struct)
- `Upstash.Developer.Path.Redis.DeleteBackup` (struct)
- `Upstash.Developer.Path.Redis.DisableAutoupgrade` (struct)
- `Upstash.Developer.Path.Redis.DisableAutoupgrade.Item` (struct)
- `Upstash.Developer.Path.Redis.DisableDailybackup` (struct)
- `Upstash.Developer.Path.Redis.DisableDailybackup.Item` (struct)
- `Upstash.Developer.Path.Redis.DisableEviction` (struct)
- `Upstash.Developer.Path.Redis.DisableEviction.Item` (struct)
- `Upstash.Developer.Path.Redis.EnableAutoupgrade` (struct)
- `Upstash.Developer.Path.Redis.EnableAutoupgrade.Item` (struct)
- `Upstash.Developer.Path.Redis.EnableDailybackup` (struct)
- `Upstash.Developer.Path.Redis.EnableDailybackup.Item` (struct)
- `Upstash.Developer.Path.Redis.EnableEviction` (struct)
- `Upstash.Developer.Path.Redis.EnableEviction.Item` (struct)
- `Upstash.Developer.Path.Redis.EnableTls` (struct)
- `Upstash.Developer.Path.Redis.EnableTls.Item` (struct)
- `Upstash.Developer.Path.Redis.Insights` (struct)
- `Upstash.Developer.Path.Redis.Insights.Item` (struct)
- `Upstash.Developer.Path.Redis.Item` (struct)
- `Upstash.Developer.Path.Redis.ListBackup` (struct)
- `Upstash.Developer.Path.Redis.MoveToTeam` (struct)
- `Upstash.Developer.Path.Redis.Rename` (struct)
- `Upstash.Developer.Path.Redis.Rename.Item` (struct)
- `Upstash.Developer.Path.Redis.ResetPassword` (struct)
- `Upstash.Developer.Path.Redis.ResetPassword.Item` (struct)
- `Upstash.Developer.Path.Redis.RestoreBackup` (struct)
- `Upstash.Developer.Path.Redis.RestoreBackup.Item` (struct)
- `Upstash.Developer.Path.Redis.Stats` (struct)
- `Upstash.Developer.Path.Redis.Stats.Item` (struct)
- `Upstash.Developer.Path.Redis.Traffic` (struct)
- `Upstash.Developer.Path.Redis.Traffic.Item` (struct)
- `Upstash.Developer.Path.Redis.UpdateBudget` (struct)
- `Upstash.Developer.Path.Redis.UpdateBudget.Item` (struct)
- `Upstash.Developer.Path.Redis.UpdateRegions` (struct)
- `Upstash.Developer.Path.Redis.UpdateRegions.Item` (struct)
- `Upstash.Developer.Path.Search` (struct)
- `Upstash.Developer.Path.Search.Item` (struct)
- `Upstash.Developer.Path.Search.Item.Stats` (struct)
- `Upstash.Developer.Path.Search.Stats` (struct)
- `Upstash.Developer.Path.Team` (struct)
- `Upstash.Developer.Path.Team.Item` (struct)
- `Upstash.Developer.Path.TeamStep` (struct)
- `Upstash.Developer.Path.Teams` (struct)
- `Upstash.Developer.Path.Teams.Member` (struct)
- `Upstash.Developer.Path.Vector` (struct)
- `Upstash.Developer.Path.Vector.Index` (struct)
- `Upstash.Developer.Path.Vector.Index.Item` (struct)
- `Upstash.Developer.Path.Vector.Index.Item.Stats` (struct)
- `Upstash.Developer.Path.Vector.Index.Stats` (struct)
- `UpstashDeveloperContracts` (enum)
- `UpstashDeveloperContracts.API` (struct)
- `UpstashDeveloperContracts.API.Auditlogs` (struct)
- `UpstashDeveloperContracts.API.Auditlogs.Interface` (protocol)
- `UpstashDeveloperContracts.API.Interface` (protocol)
- `UpstashDeveloperContracts.API.Qstash` (struct)
- `UpstashDeveloperContracts.API.Qstash.DisableProdpack` (struct)
- `UpstashDeveloperContracts.API.Qstash.DisableProdpack.Interface` (protocol)
- `UpstashDeveloperContracts.API.Qstash.EnableProdpack` (struct)
- `UpstashDeveloperContracts.API.Qstash.EnableProdpack.Interface` (protocol)
- `UpstashDeveloperContracts.API.Qstash.Interface` (protocol)
- `UpstashDeveloperContracts.API.Qstash.Ipv4` (struct)
- `UpstashDeveloperContracts.API.Qstash.Ipv4.Interface` (protocol)
- `UpstashDeveloperContracts.API.Qstash.MoveToTeam` (struct)
- `UpstashDeveloperContracts.API.Qstash.MoveToTeam.Interface` (protocol)
- `UpstashDeveloperContracts.API.Qstash.MoveToTeam.Request` (enum)
- `UpstashDeveloperContracts.API.Qstash.MoveToTeam.Request.Create` (struct)
- `UpstashDeveloperContracts.API.Qstash.NextToken` (struct)
- `UpstashDeveloperContracts.API.Qstash.NextToken.Interface` (protocol)
- `UpstashDeveloperContracts.API.Qstash.RollToken` (struct)
- `UpstashDeveloperContracts.API.Qstash.RollToken.Interface` (protocol)
- `UpstashDeveloperContracts.API.Qstash.RollToken.Request` (enum)
- `UpstashDeveloperContracts.API.Qstash.RollToken.Request.Update` (struct)
- `UpstashDeveloperContracts.API.Qstash.RotateToken` (struct)
- `UpstashDeveloperContracts.API.Qstash.RotateToken.Interface` (protocol)
- `UpstashDeveloperContracts.API.Qstash.SetPlan` (struct)
- `UpstashDeveloperContracts.API.Qstash.SetPlan.Interface` (protocol)
- `UpstashDeveloperContracts.API.Qstash.SetPlan.Request` (enum)
- `UpstashDeveloperContracts.API.Qstash.SetPlan.Request.Update` (struct)
- `UpstashDeveloperContracts.API.Qstash.SetPlan.Request.Update.PlanName` (enum)
- `UpstashDeveloperContracts.API.Qstash.Stats` (struct)
- `UpstashDeveloperContracts.API.Qstash.Stats.Interface` (protocol)
- `UpstashDeveloperContracts.API.Qstash.Stats.Request` (enum)
- `UpstashDeveloperContracts.API.Qstash.Stats.Request.GetQuery` (struct)
- `UpstashDeveloperContracts.API.Qstash.Stats.Request.GetQuery.Period` (enum)
- `UpstashDeveloperContracts.API.Qstash.UpdateBudget` (struct)
- `UpstashDeveloperContracts.API.Qstash.UpdateBudget.Interface` (protocol)
- `UpstashDeveloperContracts.API.Qstash.UpdateBudget.Request` (enum)
- `UpstashDeveloperContracts.API.Qstash.UpdateBudget.Request.Update` (struct)
- `UpstashDeveloperContracts.API.Qstash.User` (struct)
- `UpstashDeveloperContracts.API.Qstash.User.Interface` (protocol)
- `UpstashDeveloperContracts.API.Qstash.Users` (struct)
- `UpstashDeveloperContracts.API.Qstash.Users.Interface` (protocol)
- `UpstashDeveloperContracts.API.Redis` (struct)
- `UpstashDeveloperContracts.API.Redis.BackupAnalysis` (struct)
- `UpstashDeveloperContracts.API.Redis.BackupAnalysis.Interface` (protocol)
- `UpstashDeveloperContracts.API.Redis.BackupAnalysis.Reply` (enum)
- `UpstashDeveloperContracts.API.Redis.BackupAnalysis.Reply.Update` (struct)
- `UpstashDeveloperContracts.API.Redis.CreateBackup` (struct)
- `UpstashDeveloperContracts.API.Redis.CreateBackup.Interface` (protocol)
- `UpstashDeveloperContracts.API.Redis.CreateBackup.Request` (enum)
- `UpstashDeveloperContracts.API.Redis.CreateBackup.Request.Update` (struct)
- `UpstashDeveloperContracts.API.Redis.Database` (struct)
- `UpstashDeveloperContracts.API.Redis.Database.Interface` (protocol)
- `UpstashDeveloperContracts.API.Redis.Database.Request` (enum)
- `UpstashDeveloperContracts.API.Redis.Database.Request.Create` (struct)
- `UpstashDeveloperContracts.API.Redis.Database.Request.Create.Plan` (enum)
- `UpstashDeveloperContracts.API.Redis.Database.Request.Create.Platform` (enum)
- `UpstashDeveloperContracts.API.Redis.Database.Request.Create.PrimaryRegion` (enum)
- `UpstashDeveloperContracts.API.Redis.Database.Request.Create.ReadRegions` (enum)
- `UpstashDeveloperContracts.API.Redis.Database.Request.GetQuery` (struct)
- `UpstashDeveloperContracts.API.Redis.Databases` (struct)
- `UpstashDeveloperContracts.API.Redis.Databases.Interface` (protocol)
- `UpstashDeveloperContracts.API.Redis.DeleteBackup` (struct)
- `UpstashDeveloperContracts.API.Redis.DeleteBackup.Interface` (protocol)
- `UpstashDeveloperContracts.API.Redis.DisableAutoupgrade` (struct)
- `UpstashDeveloperContracts.API.Redis.DisableAutoupgrade.Interface` (protocol)
- `UpstashDeveloperContracts.API.Redis.DisableDailybackup` (struct)
- `UpstashDeveloperContracts.API.Redis.DisableDailybackup.Interface` (protocol)
- `UpstashDeveloperContracts.API.Redis.DisableEviction` (struct)
- `UpstashDeveloperContracts.API.Redis.DisableEviction.Interface` (protocol)
- `UpstashDeveloperContracts.API.Redis.EnableAutoupgrade` (struct)
- `UpstashDeveloperContracts.API.Redis.EnableAutoupgrade.Interface` (protocol)
- `UpstashDeveloperContracts.API.Redis.EnableDailybackup` (struct)
- `UpstashDeveloperContracts.API.Redis.EnableDailybackup.Interface` (protocol)
- `UpstashDeveloperContracts.API.Redis.EnableEviction` (struct)
- `UpstashDeveloperContracts.API.Redis.EnableEviction.Interface` (protocol)
- `UpstashDeveloperContracts.API.Redis.EnableTls` (struct)
- `UpstashDeveloperContracts.API.Redis.EnableTls.Interface` (protocol)
- `UpstashDeveloperContracts.API.Redis.Insights` (struct)
- `UpstashDeveloperContracts.API.Redis.Insights.Interface` (protocol)
- `UpstashDeveloperContracts.API.Redis.Insights.Request` (enum)
- `UpstashDeveloperContracts.API.Redis.Insights.Request.GetQuery` (struct)
- `UpstashDeveloperContracts.API.Redis.Interface` (protocol)
- `UpstashDeveloperContracts.API.Redis.ListBackup` (struct)
- `UpstashDeveloperContracts.API.Redis.ListBackup.Interface` (protocol)
- `UpstashDeveloperContracts.API.Redis.MoveToTeam` (struct)
- `UpstashDeveloperContracts.API.Redis.MoveToTeam.Interface` (protocol)
- `UpstashDeveloperContracts.API.Redis.MoveToTeam.Request` (enum)
- `UpstashDeveloperContracts.API.Redis.MoveToTeam.Request.Create` (struct)
- `UpstashDeveloperContracts.API.Redis.Rename` (struct)
- `UpstashDeveloperContracts.API.Redis.Rename.Interface` (protocol)
- `UpstashDeveloperContracts.API.Redis.Rename.Request` (enum)
- `UpstashDeveloperContracts.API.Redis.Rename.Request.Update` (struct)
- `UpstashDeveloperContracts.API.Redis.Request` (enum)
- `UpstashDeveloperContracts.API.Redis.Request.ChangePlan` (struct)
- `UpstashDeveloperContracts.API.Redis.Request.ChangePlan.PlanName` (enum)
- `UpstashDeveloperContracts.API.Redis.ResetPassword` (struct)
- `UpstashDeveloperContracts.API.Redis.ResetPassword.Interface` (protocol)
- `UpstashDeveloperContracts.API.Redis.RestoreBackup` (struct)
- `UpstashDeveloperContracts.API.Redis.RestoreBackup.Interface` (protocol)
- `UpstashDeveloperContracts.API.Redis.RestoreBackup.Request` (enum)
- `UpstashDeveloperContracts.API.Redis.RestoreBackup.Request.Update` (struct)
- `UpstashDeveloperContracts.API.Redis.Stats` (struct)
- `UpstashDeveloperContracts.API.Redis.Stats.Interface` (protocol)
- `UpstashDeveloperContracts.API.Redis.Stats.Request` (enum)
- `UpstashDeveloperContracts.API.Redis.Stats.Request.GetQuery` (struct)
- `UpstashDeveloperContracts.API.Redis.Traffic` (struct)
- `UpstashDeveloperContracts.API.Redis.Traffic.Interface` (protocol)
- `UpstashDeveloperContracts.API.Redis.Traffic.Request` (enum)
- `UpstashDeveloperContracts.API.Redis.Traffic.Request.GetQuery` (struct)
- `UpstashDeveloperContracts.API.Redis.UpdateBudget` (struct)
- `UpstashDeveloperContracts.API.Redis.UpdateBudget.Interface` (protocol)
- `UpstashDeveloperContracts.API.Redis.UpdateBudget.Request` (enum)
- `UpstashDeveloperContracts.API.Redis.UpdateBudget.Request.Update` (struct)
- `UpstashDeveloperContracts.API.Redis.UpdateRegions` (struct)
- `UpstashDeveloperContracts.API.Redis.UpdateRegions.Interface` (protocol)
- `UpstashDeveloperContracts.API.Redis.UpdateRegions.Request` (enum)
- `UpstashDeveloperContracts.API.Redis.UpdateRegions.Request.Update` (struct)
- `UpstashDeveloperContracts.API.Redis.UpdateRegions.Request.Update.ReadRegions` (enum)
- `UpstashDeveloperContracts.API.Search` (struct)
- `UpstashDeveloperContracts.API.Search.Interface` (protocol)
- `UpstashDeveloperContracts.API.Search.Request` (enum)
- `UpstashDeveloperContracts.API.Search.Request.Create` (struct)
- `UpstashDeveloperContracts.API.Search.Request.Create.Region` (enum)
- `UpstashDeveloperContracts.API.Search.Request.Create.TypeValue` (enum)
- `UpstashDeveloperContracts.API.Search.Request.Rename` (struct)
- `UpstashDeveloperContracts.API.Search.Request.Transfer` (struct)
- `UpstashDeveloperContracts.API.Search.Stats` (struct)
- `UpstashDeveloperContracts.API.Search.Stats.Interface` (protocol)
- `UpstashDeveloperContracts.API.Search.Stats.Request` (enum)
- `UpstashDeveloperContracts.API.Search.Stats.Request.GetIdQuery` (struct)
- `UpstashDeveloperContracts.API.Search.Stats.Request.GetIdQuery.Period` (enum)
- `UpstashDeveloperContracts.API.Team` (struct)
- `UpstashDeveloperContracts.API.Team.Interface` (protocol)
- `UpstashDeveloperContracts.API.Team.Request` (enum)
- `UpstashDeveloperContracts.API.Team.Request.Create` (struct)
- `UpstashDeveloperContracts.API.Teams` (struct)
- `UpstashDeveloperContracts.API.Teams.Interface` (protocol)
- `UpstashDeveloperContracts.API.Teams.Member` (struct)
- `UpstashDeveloperContracts.API.Teams.Member.Interface` (protocol)
- `UpstashDeveloperContracts.API.Teams.Member.Request` (enum)
- `UpstashDeveloperContracts.API.Teams.Member.Request.Create` (struct)
- `UpstashDeveloperContracts.API.Teams.Member.Request.Create.MemberRole` (enum)
- `UpstashDeveloperContracts.API.Teams.Member.Request.Delete` (struct)
- `UpstashDeveloperContracts.API.Vector` (struct)
- `UpstashDeveloperContracts.API.Vector.Index` (struct)
- `UpstashDeveloperContracts.API.Vector.Index.Interface` (protocol)
- `UpstashDeveloperContracts.API.Vector.Index.Request` (enum)
- `UpstashDeveloperContracts.API.Vector.Index.Request.Create` (struct)
- `UpstashDeveloperContracts.API.Vector.Index.Request.Create.EmbeddingModel` (enum)
- `UpstashDeveloperContracts.API.Vector.Index.Request.Create.IndexType` (enum)
- `UpstashDeveloperContracts.API.Vector.Index.Request.Create.Region` (enum)
- `UpstashDeveloperContracts.API.Vector.Index.Request.Create.SimilarityFunction` (enum)
- `UpstashDeveloperContracts.API.Vector.Index.Request.Create.SparseEmbeddingModel` (enum)
- `UpstashDeveloperContracts.API.Vector.Index.Request.Create.TypeValue` (enum)
- `UpstashDeveloperContracts.API.Vector.Index.Request.Rename` (struct)
- `UpstashDeveloperContracts.API.Vector.Index.Request.SetPlan` (struct)
- `UpstashDeveloperContracts.API.Vector.Index.Request.SetPlan.TargetPlan` (enum)
- `UpstashDeveloperContracts.API.Vector.Index.Request.Transfer` (struct)
- `UpstashDeveloperContracts.API.Vector.Index.Stats` (struct)
- `UpstashDeveloperContracts.API.Vector.Index.Stats.Interface` (protocol)
- `UpstashDeveloperContracts.API.Vector.Index.Stats.Request` (enum)
- `UpstashDeveloperContracts.API.Vector.Index.Stats.Request.GetIdQuery` (struct)
- `UpstashDeveloperContracts.API.Vector.Index.Stats.Request.GetIdQuery.Period` (enum)
- `UpstashDeveloperContracts.API.Vector.Interface` (protocol)

### Upstash_Developer_Test_Support

- `UpstashDeveloperContracts.API.Laws` (enum)

### Upstash_Developer_Types

- `69` (generated declarations)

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
