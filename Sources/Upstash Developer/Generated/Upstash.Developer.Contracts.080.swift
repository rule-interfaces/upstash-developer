public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis.CreateBackup {
    public struct Item: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Redis.CreateBackup {
    public func callAsFunction(_ id: String) -> Upstash.Developer.Path.Redis.CreateBackup.Item { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Redis.CreateBackup.Item {
    public func update(name: String) async throws(Upstash.Developer.Failure) -> String {
        try await self.contract.redis.createBackup.update(id: self.id, UpstashDeveloperContracts.API.Redis.CreateBackup.Request.Update(name: name))
    }
}
