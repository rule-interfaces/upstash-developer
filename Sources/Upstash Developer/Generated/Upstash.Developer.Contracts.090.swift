public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis {
    public struct Backup: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
        package let backupId: String
    }
}

extension Upstash.Developer.Path.Redis {
    public func backup(_ id: String, _ backupId: String) -> Upstash.Developer.Path.Redis.Backup { .init(contract: contract, id: id, backupId: backupId) }
}

extension Upstash.Developer.Path.Redis.Backup {
    public func delete() async throws(Upstash.Developer.Failure) -> String { try await self.contract.redis.deleteBackup.delete(id: self.id, backupId: self.backupId) }
}
