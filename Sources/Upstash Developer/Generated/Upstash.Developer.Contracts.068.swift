public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis {
    public struct UpdateRegions: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Redis {
    public var updateRegions: Upstash.Developer.Path.Redis.UpdateRegions { .init(contract: contract) }
}
