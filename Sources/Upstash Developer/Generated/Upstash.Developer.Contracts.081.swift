public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis {
    public struct DeleteBackup: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Redis {
    public var deleteBackup: Upstash.Developer.Path.Redis.DeleteBackup { .init(contract: contract) }
}
