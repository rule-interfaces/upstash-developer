public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis {
    public struct Traffic: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Redis {
    public var traffic: Upstash.Developer.Path.Redis.Traffic { .init(contract: contract) }
}
