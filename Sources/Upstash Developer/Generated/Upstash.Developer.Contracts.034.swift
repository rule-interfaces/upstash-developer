public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Upstash_Developer_Types

extension UpstashDeveloperContracts.API.Qstash {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct User: User.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Upstash.Developer.Failure) -> Upstash.Developer.QStashUser
        }
    }
}

extension UpstashDeveloperContracts.API.Qstash.User: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Qstash.User.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/qstash/user"
        \.id
    }
}
