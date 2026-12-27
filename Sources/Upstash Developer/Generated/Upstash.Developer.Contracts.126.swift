public import Upstash_Developer_Types

extension Upstash.Developer.Path.Qstash {
    public struct DisableProdpack: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Qstash {
    public var disableProdpack: Upstash.Developer.Path.Qstash.DisableProdpack { .init(contract: contract) }
}
