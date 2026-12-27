public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis.RestoreBackup {
    public struct Item: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Redis.RestoreBackup {
    public func callAsFunction(_ id: String) -> Upstash.Developer.Path.Redis.RestoreBackup.Item { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Redis.RestoreBackup.Item {
    public func update(backupId: String) async throws(Upstash.Developer.Failure) -> String {
        try await self.contract.redis.restoreBackup.update(id: self.id, UpstashDeveloperContracts.API.Redis.RestoreBackup.Request.Update(backupId: backupId))
    }
}
