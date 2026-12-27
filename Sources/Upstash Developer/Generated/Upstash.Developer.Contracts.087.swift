public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis.DisableDailybackup {
    public struct Item: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Redis.DisableDailybackup {
    public func callAsFunction(_ id: String) -> Upstash.Developer.Path.Redis.DisableDailybackup.Item { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Redis.DisableDailybackup.Item {
    public func update() async throws(Upstash.Developer.Failure) -> String { try await self.contract.redis.disableDailybackup.update(id: self.id) }
}
