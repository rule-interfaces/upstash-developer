public import Upstash_Developer_Types

extension Upstash.Developer.Path.Qstash {
    public struct Stats: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Qstash {
    public var stats: Upstash.Developer.Path.Qstash.Stats { .init(contract: contract) }
}
