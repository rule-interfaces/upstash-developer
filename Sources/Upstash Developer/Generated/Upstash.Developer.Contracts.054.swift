public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis {
    public struct ResetPassword: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Redis {
    public var resetPassword: Upstash.Developer.Path.Redis.ResetPassword { .init(contract: contract) }
}
