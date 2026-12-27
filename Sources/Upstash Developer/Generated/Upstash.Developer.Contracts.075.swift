public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis {
    public struct Insights: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Redis {
    public var insights: Upstash.Developer.Path.Redis.Insights { .init(contract: contract) }
}
