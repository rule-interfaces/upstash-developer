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

extension UpstashDeveloperContracts.API.Vector.Index {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Upstash.Developer.Failure) -> Upstash.Developer.GlobalStats
            func get(id: String, _ query: UpstashDeveloperContracts.API.Vector.Index.Stats.Request.GetIdQuery) async throws(Upstash.Developer.Failure) -> Upstash.Developer.VectorStats
        }
    }
}

extension UpstashDeveloperContracts.API.Vector.Index.Stats: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Vector.Index.Stats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/vector/index/stats"
    }
}

extension UpstashDeveloperContracts.API.Vector.Index.Stats.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/vector/index"
        \.id
        "stats"
        HTTP.Query.form(UpstashDeveloperContracts.API.Vector.Index.Stats.Request.GetIdQuery.self)
    }
}

extension UpstashDeveloperContracts.API.Vector.Index.Stats {
    public enum Request {}
}

extension UpstashDeveloperContracts.API.Vector.Index.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        public var period: UpstashDeveloperContracts.API.Vector.Index.Stats.Request.GetIdQuery.Period?

        public init(period: UpstashDeveloperContracts.API.Vector.Index.Stats.Request.GetIdQuery.Period? = nil) {
            self.period = period
        }
    }
}

extension UpstashDeveloperContracts.API.Vector.Index.Stats.Request.GetIdQuery.Period {
    public var description: String { rawValue }
}

extension UpstashDeveloperContracts.API.Vector.Index.Stats.Request.GetIdQuery {
    public enum Period: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _1H = "1h"
        case _3H = "3h"
        case _12H = "12h"
        case _1D = "1d"
        case _3D = "3d"
        case _7D = "7d"
        case _30D = "30d"
    }
}
