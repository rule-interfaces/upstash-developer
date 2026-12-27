public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis {
    public struct ListBackup: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Redis {
    public var listBackup: Upstash.Developer.Path.Redis.ListBackup { .init(contract: contract) }
}
