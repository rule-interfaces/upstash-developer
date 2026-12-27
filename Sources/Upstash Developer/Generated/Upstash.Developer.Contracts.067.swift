public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis.UpdateBudget {
    public struct Item: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Redis.UpdateBudget {
    public func callAsFunction(_ id: String) -> Upstash.Developer.Path.Redis.UpdateBudget.Item { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Redis.UpdateBudget.Item {
    public func update(budget: Int64) async throws(Upstash.Developer.Failure) -> String {
        try await self.contract.redis.updateBudget.update(id: self.id, UpstashDeveloperContracts.API.Redis.UpdateBudget.Request.Update(budget: budget))
    }
}
