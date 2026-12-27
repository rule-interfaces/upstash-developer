public import Upstash_Developer_Types

extension Upstash.Developer.Path.Search.Item {
    public struct Stats: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Search.Item {
    public var stats: Upstash.Developer.Path.Search.Item.Stats { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Search.Item.Stats {
    public func get(period: UpstashDeveloperContracts.API.Search.Stats.Request.GetIdQuery.Period? = nil) async throws(Upstash.Developer.Failure) -> Upstash.Developer.VectorStats {
        try await self.contract.search.stats.get(id: self.id, UpstashDeveloperContracts.API.Search.Stats.Request.GetIdQuery(period: period))
    }
}
