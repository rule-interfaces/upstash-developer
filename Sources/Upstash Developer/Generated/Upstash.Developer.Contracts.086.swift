public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis {
    public struct DisableDailybackup: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Redis {
    public var disableDailybackup: Upstash.Developer.Path.Redis.DisableDailybackup { .init(contract: contract) }
}
