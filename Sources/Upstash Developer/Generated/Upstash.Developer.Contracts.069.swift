public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis.UpdateRegions {
    public struct Item: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Redis.UpdateRegions {
    public func callAsFunction(_ id: String) -> Upstash.Developer.Path.Redis.UpdateRegions.Item { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Redis.UpdateRegions.Item {
    public func update(readRegions: [UpstashDeveloperContracts.API.Redis.UpdateRegions.Request.Update.ReadRegions]) async throws(Upstash.Developer.Failure) -> String {
        try await self.contract.redis.updateRegions.update(id: self.id, UpstashDeveloperContracts.API.Redis.UpdateRegions.Request.Update(readRegions: readRegions))
    }
}
