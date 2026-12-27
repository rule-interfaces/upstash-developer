public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis {
    public struct Rename: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Redis {
    public var rename: Upstash.Developer.Path.Redis.Rename { .init(contract: contract) }
}
