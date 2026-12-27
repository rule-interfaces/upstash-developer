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
    public struct SetPlan: SetPlan.Interface, Sendable {
        public protocol Interface {
            func update(id: String, _ request: UpstashDeveloperContracts.API.Qstash.SetPlan.Request.Update) async throws(Upstash.Developer.Failure) -> String
        }
    }
}

extension UpstashDeveloperContracts.API.Qstash.SetPlan: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Qstash.SetPlan.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/qstash/set-plan"
        \.id
        HTTP.Body.json(UpstashDeveloperContracts.API.Qstash.SetPlan.Request.Update.self)
    }
}

extension UpstashDeveloperContracts.API.Qstash.SetPlan {
    public enum Request {}
}

extension UpstashDeveloperContracts.API.Qstash.SetPlan.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var planName: UpstashDeveloperContracts.API.Qstash.SetPlan.Request.Update.PlanName

        public init(planName: UpstashDeveloperContracts.API.Qstash.SetPlan.Request.Update.PlanName) {
            self.planName = planName
        }
    }
}

extension UpstashDeveloperContracts.API.Qstash.SetPlan.Request.Update.PlanName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "paid": .paid
            case "qstash_fixed_1m": .qstashFixed1M
            case "qstash_fixed_10m": .qstashFixed10M
            case "qstash_fixed_100m": .qstashFixed100M
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .paid: "paid"
        case .qstashFixed1M: "qstash_fixed_1m"
        case .qstashFixed10M: "qstash_fixed_10m"
        case .qstashFixed100M: "qstash_fixed_100m"
        case .other(let value): value
        }
    }
}

extension UpstashDeveloperContracts.API.Qstash.SetPlan.Request.Update {
    public enum PlanName: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paid
        case qstashFixed1M
        case qstashFixed10M
        case qstashFixed100M
        case other(String)
    }
}
