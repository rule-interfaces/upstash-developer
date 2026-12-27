public import Upstash_Developer_Types

extension Upstash.Developer.Path.Qstash {
    public struct Ipv4: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Qstash {
    public var ipv4: Upstash.Developer.Path.Qstash.Ipv4 { .init(contract: contract) }
}

extension Upstash.Developer.Path.Qstash.Ipv4 {
    public func list() async throws(Upstash.Developer.Failure) -> [String] { try await self.contract.qstash.ipv4.list() }
}
