public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis {
    public struct DisableEviction: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Redis {
    public var disableEviction: Upstash.Developer.Path.Redis.DisableEviction { .init(contract: contract) }
}
