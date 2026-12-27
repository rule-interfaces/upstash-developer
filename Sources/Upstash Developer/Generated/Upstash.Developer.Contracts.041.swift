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
    public struct MoveToTeam: MoveToTeam.Interface, Sendable {
        public protocol Interface {
            func create(_ request: UpstashDeveloperContracts.API.Qstash.MoveToTeam.Request.Create) async throws(Upstash.Developer.Failure) -> String
        }
    }
}

extension UpstashDeveloperContracts.API.Qstash.MoveToTeam: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Qstash.MoveToTeam.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/qstash/move-to-team"
        HTTP.Body.json(UpstashDeveloperContracts.API.Qstash.MoveToTeam.Request.Create.self)
    }
}

extension UpstashDeveloperContracts.API.Qstash.MoveToTeam {
    public enum Request {}
}

extension UpstashDeveloperContracts.API.Qstash.MoveToTeam.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var qstashId: String
        public var targetTeamId: String

        public init(qstashId: String, targetTeamId: String) {
            self.qstashId = qstashId
            self.targetTeamId = targetTeamId
        }
    }
}
