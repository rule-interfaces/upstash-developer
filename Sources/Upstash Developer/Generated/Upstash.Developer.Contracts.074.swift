public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis.Traffic {
    public struct Item: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Redis.Traffic {
    public func callAsFunction(_ id: String) -> Upstash.Developer.Path.Redis.Traffic.Item { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Redis.Traffic.Item {
    public func get(period: String? = nil) async throws(Upstash.Developer.Failure) -> Upstash.Developer.DatabaseTraffic {
        try await self.contract.redis.traffic.get(id: self.id, UpstashDeveloperContracts.API.Redis.Traffic.Request.GetQuery(period: period))
    }
}
