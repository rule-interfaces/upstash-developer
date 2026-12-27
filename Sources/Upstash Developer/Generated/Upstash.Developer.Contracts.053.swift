public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis.Rename {
    public struct Item: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Redis.Rename {
    public func callAsFunction(_ id: String) -> Upstash.Developer.Path.Redis.Rename.Item { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Redis.Rename.Item {
    public func update(name: String) async throws(Upstash.Developer.Failure) -> Upstash.Developer.Database {
        try await self.contract.redis.rename.update(id: self.id, UpstashDeveloperContracts.API.Redis.Rename.Request.Update(name: name))
    }
}
