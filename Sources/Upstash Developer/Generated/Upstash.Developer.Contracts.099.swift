public import Upstash_Developer_Types

extension Upstash.Developer.Path.Vector.Index {
    public struct Stats: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Vector.Index {
    public var stats: Upstash.Developer.Path.Vector.Index.Stats { .init(contract: contract) }
}

extension Upstash.Developer.Path.Vector.Index.Stats {
    public func get() async throws(Upstash.Developer.Failure) -> Upstash.Developer.GlobalStats { try await self.contract.vector.index.stats.get() }
}
