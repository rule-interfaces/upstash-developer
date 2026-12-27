public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis.Database {
    public struct Item: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Redis.Database {
    public func callAsFunction(_ id: String) -> Upstash.Developer.Path.Redis.Database.Item { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Redis.Database.Item {
    public func get(credentials: String? = nil) async throws(Upstash.Developer.Failure) -> Upstash.Developer.Database {
        try await self.contract.redis.database.get(id: self.id, UpstashDeveloperContracts.API.Redis.Database.Request.GetQuery(credentials: credentials))
    }

    public func delete() async throws(Upstash.Developer.Failure) -> String { try await self.contract.redis.database.delete(id: self.id) }
}
