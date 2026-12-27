public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis.DisableEviction {
    public struct Item: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Redis.DisableEviction {
    public func callAsFunction(_ id: String) -> Upstash.Developer.Path.Redis.DisableEviction.Item { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Redis.DisableEviction.Item {
    public func update() async throws(Upstash.Developer.Failure) -> String { try await self.contract.redis.disableEviction.update(id: self.id) }
}
