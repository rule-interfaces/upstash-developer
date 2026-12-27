public import Upstash_Developer_Types

extension Upstash.Developer.Path.Qstash {
    public struct SetPlan: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Qstash {
    public var setPlan: Upstash.Developer.Path.Qstash.SetPlan { .init(contract: contract) }
}
