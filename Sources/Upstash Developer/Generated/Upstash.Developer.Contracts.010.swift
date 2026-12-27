public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Upstash_Developer_Types

extension UpstashDeveloperContracts.API.Redis {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UpdateBudget: UpdateBudget.Interface, Sendable {
        public protocol Interface {
            func update(id: String, _ request: UpstashDeveloperContracts.API.Redis.UpdateBudget.Request.Update) async throws(Upstash.Developer.Failure) -> String
        }
    }
}

extension UpstashDeveloperContracts.API.Redis.UpdateBudget: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Redis.UpdateBudget.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/redis/update-budget"
        \.id
        HTTP.Body.json(UpstashDeveloperContracts.API.Redis.UpdateBudget.Request.Update.self)
    }
}

extension UpstashDeveloperContracts.API.Redis.UpdateBudget {
    public enum Request {}
}

extension UpstashDeveloperContracts.API.Redis.UpdateBudget.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var budget: Int64

        public init(budget: Int64) {
            self.budget = budget
        }
    }
}
