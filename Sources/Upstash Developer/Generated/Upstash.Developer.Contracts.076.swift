public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis.Insights {
    public struct Item: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Redis.Insights {
    public func callAsFunction(_ id: String) -> Upstash.Developer.Path.Redis.Insights.Item { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Redis.Insights.Item {
    public func get(period: String? = nil, replica: String? = nil, by: String? = nil) async throws(Upstash.Developer.Failure) -> Upstash.Developer.DatabaseInsights {
        try await self.contract.redis.insights.get(id: self.id, UpstashDeveloperContracts.API.Redis.Insights.Request.GetQuery(period: period, replica: replica, by: by))
    }
}
