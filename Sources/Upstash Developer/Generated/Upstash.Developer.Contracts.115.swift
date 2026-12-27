public import Upstash_Developer_Types

extension Upstash.Developer.Path.Qstash.RollToken {
    public struct Item: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Qstash.RollToken {
    public func callAsFunction(_ id: String) -> Upstash.Developer.Path.Qstash.RollToken.Item { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Qstash.RollToken.Item {
    public func update(nextTokenHash: String) async throws(Upstash.Developer.Failure) -> Upstash.Developer.QStashUser {
        try await self.contract.qstash.rollToken.update(id: self.id, UpstashDeveloperContracts.API.Qstash.RollToken.Request.Update(nextTokenHash: nextTokenHash))
    }
}
