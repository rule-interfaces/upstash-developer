public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis.EnableEviction {
    public struct Item: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Redis.EnableEviction {
    public func callAsFunction(_ id: String) -> Upstash.Developer.Path.Redis.EnableEviction.Item { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Redis.EnableEviction.Item {
    public func update() async throws(Upstash.Developer.Failure) -> String { try await self.contract.redis.enableEviction.update(id: self.id) }
}
