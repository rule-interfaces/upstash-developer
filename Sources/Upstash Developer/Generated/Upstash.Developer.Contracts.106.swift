public import Upstash_Developer_Types

extension Upstash.Developer.Path {
    public struct Qstash: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path {
    public var qstash: Upstash.Developer.Path.Qstash { .init(contract: contract) }
}
