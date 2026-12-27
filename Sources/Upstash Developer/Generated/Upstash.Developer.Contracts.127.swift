public import Upstash_Developer_Types

extension Upstash.Developer.Path.Qstash.DisableProdpack {
    public struct Item: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Qstash.DisableProdpack {
    public func callAsFunction(_ id: String) -> Upstash.Developer.Path.Qstash.DisableProdpack.Item { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Qstash.DisableProdpack.Item {
    public func update() async throws(Upstash.Developer.Failure) -> String { try await self.contract.qstash.disableProdpack.update(id: self.id) }
}
