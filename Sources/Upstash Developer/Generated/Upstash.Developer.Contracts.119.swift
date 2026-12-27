public import Upstash_Developer_Types

extension Upstash.Developer.Path.Qstash.Stats {
    public struct Item: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Qstash.Stats {
    public func callAsFunction(_ id: String) -> Upstash.Developer.Path.Qstash.Stats.Item { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Qstash.Stats.Item {
    public func get(period: UpstashDeveloperContracts.API.Qstash.Stats.Request.GetQuery.Period? = nil) async throws(Upstash.Developer.Failure) -> Upstash.Developer.QStashStats {
        try await self.contract.qstash.stats.get(id: self.id, UpstashDeveloperContracts.API.Qstash.Stats.Request.GetQuery(period: period))
    }
}
