public import Upstash_Developer_Types

extension Upstash.Developer.Path.Qstash {
    public struct RotateToken: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Qstash {
    public var rotateToken: Upstash.Developer.Path.Qstash.RotateToken { .init(contract: contract) }
}
