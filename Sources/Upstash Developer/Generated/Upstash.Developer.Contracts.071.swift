public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis {
    public struct Stats: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Redis {
    public var stats: Upstash.Developer.Path.Redis.Stats { .init(contract: contract) }
}
