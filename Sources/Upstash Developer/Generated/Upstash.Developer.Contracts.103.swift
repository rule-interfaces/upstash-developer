public import Upstash_Developer_Types

extension Upstash.Developer.Path.Search {
    public struct Stats: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Search {
    public var stats: Upstash.Developer.Path.Search.Stats { .init(contract: contract) }
}

extension Upstash.Developer.Path.Search.Stats {
    public func get() async throws(Upstash.Developer.Failure) -> Upstash.Developer.GlobalStats { try await self.contract.search.stats.get() }
}
