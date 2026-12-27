public import Upstash_Developer_Types

extension Upstash.Developer.Path.Qstash.RotateToken {
    public struct Item: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Qstash.RotateToken {
    public func callAsFunction(_ id: String) -> Upstash.Developer.Path.Qstash.RotateToken.Item { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Qstash.RotateToken.Item {
    public func update() async throws(Upstash.Developer.Failure) -> Upstash.Developer.QStashUser { try await self.contract.qstash.rotateToken.update(id: self.id) }
}
