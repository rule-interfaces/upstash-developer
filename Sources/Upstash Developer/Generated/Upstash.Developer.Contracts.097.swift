public import Upstash_Developer_Types

extension Upstash.Developer.Path {
    public struct Vector: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path {
    public var vector: Upstash.Developer.Path.Vector { .init(contract: contract) }
}
