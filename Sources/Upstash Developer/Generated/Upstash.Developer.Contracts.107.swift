public import Upstash_Developer_Types

extension Upstash.Developer.Path.Qstash {
    public struct Users: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Qstash {
    public var users: Upstash.Developer.Path.Qstash.Users { .init(contract: contract) }
}

extension Upstash.Developer.Path.Qstash.Users {
    public func list() async throws(Upstash.Developer.Failure) -> [Upstash.Developer.QStashUser] { try await self.contract.qstash.users.list() }
}
