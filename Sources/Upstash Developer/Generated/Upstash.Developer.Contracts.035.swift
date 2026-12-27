public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Upstash_Developer_Types

extension UpstashDeveloperContracts.API.Qstash {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RotateToken: RotateToken.Interface, Sendable {
        public protocol Interface {
            func update(id: String) async throws(Upstash.Developer.Failure) -> Upstash.Developer.QStashUser
        }
    }
}

extension UpstashDeveloperContracts.API.Qstash.RotateToken: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Qstash.RotateToken.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/qstash/rotate-token"
        \.id
    }
}
