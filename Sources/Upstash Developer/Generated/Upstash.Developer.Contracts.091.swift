public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis {
    public struct Item: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Redis {
    public func callAsFunction(_ id: String) -> Upstash.Developer.Path.Redis.Item { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Redis.Item {
    public func changePlan(
        planName: UpstashDeveloperContracts.API.Redis.Request.ChangePlan.PlanName,
        databaseId: String? = nil,
        autoUpgrade: Bool? = nil,
        prodPackEnabled: Bool? = nil
    ) async throws(Upstash.Developer.Failure) -> String {
        try await self.contract.redis.changePlan(
            id: self.id,
            UpstashDeveloperContracts.API.Redis.Request.ChangePlan(planName: planName, databaseId: databaseId, autoUpgrade: autoUpgrade, prodPackEnabled: prodPackEnabled)
        )
    }
}
