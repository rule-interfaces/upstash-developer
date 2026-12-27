public import Upstash_Developer_Types

extension Upstash.Developer.Path.Qstash.SetPlan {
    public struct Item: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Qstash.SetPlan {
    public func callAsFunction(_ id: String) -> Upstash.Developer.Path.Qstash.SetPlan.Item { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Qstash.SetPlan.Item {
    public func update(planName: UpstashDeveloperContracts.API.Qstash.SetPlan.Request.Update.PlanName) async throws(Upstash.Developer.Failure) -> String {
        try await self.contract.qstash.setPlan.update(id: self.id, UpstashDeveloperContracts.API.Qstash.SetPlan.Request.Update(planName: planName))
    }
}
