public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis {
    public struct EnableDailybackup: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Redis {
    public var enableDailybackup: Upstash.Developer.Path.Redis.EnableDailybackup { .init(contract: contract) }
}
