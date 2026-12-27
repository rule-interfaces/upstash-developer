public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis.EnableAutoupgrade {
    public struct Item: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Redis.EnableAutoupgrade {
    public func callAsFunction(_ id: String) -> Upstash.Developer.Path.Redis.EnableAutoupgrade.Item { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Redis.EnableAutoupgrade.Item {
    public func update() async throws(Upstash.Developer.Failure) -> String { try await self.contract.redis.enableAutoupgrade.update(id: self.id) }
}
