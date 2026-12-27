public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis {
    public struct EnableAutoupgrade: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Redis {
    public var enableAutoupgrade: Upstash.Developer.Path.Redis.EnableAutoupgrade { .init(contract: contract) }
}
