public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis {
    public struct Backups: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Redis {
    public func backups(_ id: String) -> Upstash.Developer.Path.Redis.Backups { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Redis.Backups {
    public func list() async throws(Upstash.Developer.Failure) -> [Upstash.Developer.Backup] { try await self.contract.redis.listBackup.list(id: self.id) }
}
