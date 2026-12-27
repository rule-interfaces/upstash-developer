public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis {
    public struct EnableEviction: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Redis {
    public var enableEviction: Upstash.Developer.Path.Redis.EnableEviction { .init(contract: contract) }
}
