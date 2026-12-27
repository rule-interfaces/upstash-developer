public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis {
    public struct UpdateBudget: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Redis {
    public var updateBudget: Upstash.Developer.Path.Redis.UpdateBudget { .init(contract: contract) }
}
