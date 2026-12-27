public import Upstash_Developer_Types

extension Upstash.Developer.Path.Vector.Index.Item {
    public struct Stats: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Vector.Index.Item {
    public var stats: Upstash.Developer.Path.Vector.Index.Item.Stats { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Vector.Index.Item.Stats {
    public func get(period: UpstashDeveloperContracts.API.Vector.Index.Stats.Request.GetIdQuery.Period? = nil) async throws(Upstash.Developer.Failure) -> Upstash.Developer.VectorStats {
        try await self.contract.vector.index.stats.get(id: self.id, UpstashDeveloperContracts.API.Vector.Index.Stats.Request.GetIdQuery(period: period))
    }
}
