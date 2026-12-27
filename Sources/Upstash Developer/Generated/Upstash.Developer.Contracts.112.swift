public import Upstash_Developer_Types

extension Upstash.Developer.Path.Qstash {
    public struct NextToken: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Qstash {
    public var nextToken: Upstash.Developer.Path.Qstash.NextToken { .init(contract: contract) }
}
