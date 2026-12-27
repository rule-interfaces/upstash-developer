public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Upstash_Developer_Types

extension UpstashDeveloperContracts.API.Qstash {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NextToken: NextToken.Interface, Sendable {
        public protocol Interface {
            func update(id: String) async throws(Upstash.Developer.Failure) -> Upstash.Developer.QStashNextToken
        }
    }
}

extension UpstashDeveloperContracts.API.Qstash.NextToken: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Qstash.NextToken.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/qstash/next-token"
        \.id
    }
}
