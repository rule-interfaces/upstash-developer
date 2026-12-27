public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis.Stats {
    public struct Item: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Redis.Stats {
    public func callAsFunction(_ id: String) -> Upstash.Developer.Path.Redis.Stats.Item { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Redis.Stats.Item {
    public func get(period: String? = nil) async throws(Upstash.Developer.Failure) -> Upstash.Developer.DatabaseStats {
        try await self.contract.redis.stats.get(id: self.id, UpstashDeveloperContracts.API.Redis.Stats.Request.GetQuery(period: period))
    }
}
