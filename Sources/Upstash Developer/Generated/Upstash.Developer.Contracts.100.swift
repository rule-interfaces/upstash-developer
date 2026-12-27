public import Upstash_Developer_Types

extension Upstash.Developer.Path.Vector.Index {
    public struct Item: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Vector.Index {
    public func callAsFunction(_ id: String) -> Upstash.Developer.Path.Vector.Index.Item { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Vector.Index.Item {
    public func get() async throws(Upstash.Developer.Failure) -> Upstash.Developer.VectorIndex { try await self.contract.vector.index.get(id: self.id) }

    public func delete() async throws(Upstash.Developer.Failure) -> String { try await self.contract.vector.index.delete(id: self.id) }

    public func rename(name: String) async throws(Upstash.Developer.Failure) -> String {
        try await self.contract.vector.index.rename(id: self.id, UpstashDeveloperContracts.API.Vector.Index.Request.Rename(name: name))
    }

    public func resetPassword() async throws(Upstash.Developer.Failure) -> String { try await self.contract.vector.index.resetPassword(id: self.id) }

    public func setPlan(targetPlan: UpstashDeveloperContracts.API.Vector.Index.Request.SetPlan.TargetPlan) async throws(Upstash.Developer.Failure) -> String {
        try await self.contract.vector.index.setPlan(id: self.id, UpstashDeveloperContracts.API.Vector.Index.Request.SetPlan(targetPlan: targetPlan))
    }

    public func transfer(targetAccount: String) async throws(Upstash.Developer.Failure) -> String {
        try await self.contract.vector.index.transfer(id: self.id, UpstashDeveloperContracts.API.Vector.Index.Request.Transfer(targetAccount: targetAccount))
    }
}
