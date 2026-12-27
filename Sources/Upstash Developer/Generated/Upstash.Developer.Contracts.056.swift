public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis {
    public struct EnableTls: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Redis {
    public var enableTls: Upstash.Developer.Path.Redis.EnableTls { .init(contract: contract) }
}
