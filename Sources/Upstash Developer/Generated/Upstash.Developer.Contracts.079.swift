public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis {
    public struct CreateBackup: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Redis {
    public var createBackup: Upstash.Developer.Path.Redis.CreateBackup { .init(contract: contract) }
}
