public import JSON
public import JSON_Macros

extension Upstash.Developer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightGroup: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var label: String?
        public var kind: Upstash.Developer.InsightGroup.Kind?

        public init(key: String? = nil, label: String? = nil, kind: Upstash.Developer.InsightGroup.Kind? = nil) {
            self.key = key
            self.label = label
            self.kind = kind
        }
    }
}

extension Upstash.Developer.InsightGroup.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "region": .region
            case "replica": .replica
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .region: "region"
        case .replica: "replica"
        case .other(let value): value
        }
    }
}

extension Upstash.Developer.InsightGroup {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case region
        case replica
        case other(String)
    }
}
