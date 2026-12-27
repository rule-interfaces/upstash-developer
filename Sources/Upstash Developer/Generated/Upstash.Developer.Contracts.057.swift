public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis.EnableTls {
    public struct Item: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Redis.EnableTls {
    public func callAsFunction(_ id: String) -> Upstash.Developer.Path.Redis.EnableTls.Item { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Redis.EnableTls.Item {
    public func update() async throws(Upstash.Developer.Failure) -> Upstash.Developer.Database { try await self.contract.redis.enableTls.update(id: self.id) }
}
