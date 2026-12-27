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
    public struct RollToken: RollToken.Interface, Sendable {
        public protocol Interface {
            func update(id: String, _ request: UpstashDeveloperContracts.API.Qstash.RollToken.Request.Update) async throws(Upstash.Developer.Failure) -> Upstash.Developer.QStashUser
        }
    }
}

extension UpstashDeveloperContracts.API.Qstash.RollToken: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Qstash.RollToken.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/qstash/roll-token"
        \.id
        HTTP.Body.json(UpstashDeveloperContracts.API.Qstash.RollToken.Request.Update.self)
    }
}

extension UpstashDeveloperContracts.API.Qstash.RollToken {
    public enum Request {}
}

extension UpstashDeveloperContracts.API.Qstash.RollToken.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var nextTokenHash: String

        public init(nextTokenHash: String) {
            self.nextTokenHash = nextTokenHash
        }
    }
}
