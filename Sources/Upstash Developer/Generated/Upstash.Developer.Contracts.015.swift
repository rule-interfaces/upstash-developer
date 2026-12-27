public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Upstash_Developer_Types

extension UpstashDeveloperContracts.API.Redis {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Insights: Insights.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: UpstashDeveloperContracts.API.Redis.Insights.Request.GetQuery) async throws(Upstash.Developer.Failure) -> Upstash.Developer.DatabaseInsights
        }
    }
}

extension UpstashDeveloperContracts.API.Redis.Insights: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Redis.Insights.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/redis/insights"
        \.id
        HTTP.Query.form(UpstashDeveloperContracts.API.Redis.Insights.Request.GetQuery.self)
    }
}

extension UpstashDeveloperContracts.API.Redis.Insights {
    public enum Request {}
}

extension UpstashDeveloperContracts.API.Redis.Insights.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var period: String?
        public var replica: String?
        public var by: String?

        public init(period: String? = nil, replica: String? = nil, by: String? = nil) {
            self.period = period
            self.replica = replica
            self.by = by
        }
    }
}
