public import Upstash_Developer_Types

extension Upstash.Developer.Path.Qstash {
    public struct RollToken: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Qstash {
    public var rollToken: Upstash.Developer.Path.Qstash.RollToken { .init(contract: contract) }
}
