public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis {
    public struct DisableAutoupgrade: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Redis {
    public var disableAutoupgrade: Upstash.Developer.Path.Redis.DisableAutoupgrade { .init(contract: contract) }
}
