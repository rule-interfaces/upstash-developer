public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis {
    public struct Databases: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Redis {
    public var databases: Upstash.Developer.Path.Redis.Databases { .init(contract: contract) }
}

extension Upstash.Developer.Path.Redis.Databases {
    public func list() async throws(Upstash.Developer.Failure) -> [Upstash.Developer.Database] { try await self.contract.redis.databases.list() }
}
