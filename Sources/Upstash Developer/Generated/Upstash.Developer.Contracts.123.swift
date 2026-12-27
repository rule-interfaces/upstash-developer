public import Upstash_Developer_Types

extension Upstash.Developer.Path.Qstash.UpdateBudget {
    public struct Item: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Qstash.UpdateBudget {
    public func callAsFunction(_ id: String) -> Upstash.Developer.Path.Qstash.UpdateBudget.Item { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Qstash.UpdateBudget.Item {
    public func update(budget: Int64) async throws(Upstash.Developer.Failure) -> String {
        try await self.contract.qstash.updateBudget.update(id: self.id, UpstashDeveloperContracts.API.Qstash.UpdateBudget.Request.Update(budget: budget))
    }
}
