public import Upstash_Developer_Types

extension Upstash.Developer.Path {
    public struct Redis: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path {
    public var redis: Upstash.Developer.Path.Redis { .init(contract: contract) }
}
