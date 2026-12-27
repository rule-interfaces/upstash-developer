public import Upstash_Developer_Types

extension Upstash.Developer.Path.Qstash {
    public struct User: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Qstash {
    public var user: Upstash.Developer.Path.Qstash.User { .init(contract: contract) }
}
