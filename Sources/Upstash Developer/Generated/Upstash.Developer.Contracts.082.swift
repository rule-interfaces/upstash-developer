public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis {
    public struct RestoreBackup: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Redis {
    public var restoreBackup: Upstash.Developer.Path.Redis.RestoreBackup { .init(contract: contract) }
}
