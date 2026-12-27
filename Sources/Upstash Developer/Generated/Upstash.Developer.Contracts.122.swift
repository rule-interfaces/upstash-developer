public import Upstash_Developer_Types

extension Upstash.Developer.Path.Qstash {
    public struct UpdateBudget: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Qstash {
    public var updateBudget: Upstash.Developer.Path.Qstash.UpdateBudget { .init(contract: contract) }
}
