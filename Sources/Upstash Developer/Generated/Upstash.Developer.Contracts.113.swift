public import Upstash_Developer_Types

extension Upstash.Developer.Path.Qstash.NextToken {
    public struct Item: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Qstash.NextToken {
    public func callAsFunction(_ id: String) -> Upstash.Developer.Path.Qstash.NextToken.Item { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Qstash.NextToken.Item {
    public func update() async throws(Upstash.Developer.Failure) -> Upstash.Developer.QStashNextToken { try await self.contract.qstash.nextToken.update(id: self.id) }
}
