public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Upstash_Developer_Types

extension UpstashDeveloperContracts.API.Qstash {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UpdateBudget: UpdateBudget.Interface, Sendable {
        public protocol Interface {
            func update(id: String, _ request: UpstashDeveloperContracts.API.Qstash.UpdateBudget.Request.Update) async throws(Upstash.Developer.Failure) -> String
        }
    }
}

extension UpstashDeveloperContracts.API.Qstash.UpdateBudget: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Qstash.UpdateBudget.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/qstash/update-budget"
        \.id
        HTTP.Body.json(UpstashDeveloperContracts.API.Qstash.UpdateBudget.Request.Update.self)
    }
}

extension UpstashDeveloperContracts.API.Qstash.UpdateBudget {
    public enum Request {}
}

extension UpstashDeveloperContracts.API.Qstash.UpdateBudget.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var budget: Int64

        public init(budget: Int64) {
            self.budget = budget
        }
    }
}
