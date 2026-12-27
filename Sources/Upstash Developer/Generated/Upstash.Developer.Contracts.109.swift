public import Upstash_Developer_Types

extension Upstash.Developer.Path.Qstash.User {
    public struct Item: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Qstash.User {
    public func callAsFunction(_ id: String) -> Upstash.Developer.Path.Qstash.User.Item { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Qstash.User.Item {
    public func get() async throws(Upstash.Developer.Failure) -> Upstash.Developer.QStashUser { try await self.contract.qstash.user.get(id: self.id) }
}
