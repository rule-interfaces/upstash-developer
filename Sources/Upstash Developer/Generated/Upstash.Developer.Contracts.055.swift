public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis.ResetPassword {
    public struct Item: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Redis.ResetPassword {
    public func callAsFunction(_ id: String) -> Upstash.Developer.Path.Redis.ResetPassword.Item { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Redis.ResetPassword.Item {
    public func update() async throws(Upstash.Developer.Failure) -> Upstash.Developer.Database { try await self.contract.redis.resetPassword.update(id: self.id) }
}
