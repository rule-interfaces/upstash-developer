public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis {
    public struct BackupAnalysis: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Redis {
    public var backupAnalysis: Upstash.Developer.Path.Redis.BackupAnalysis { .init(contract: contract) }
}
