public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Upstash.Developer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QStashNextToken: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var nextToken: String?
        public var nextReadOnlyToken: String?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, nextToken: String? = nil, nextReadOnlyToken: String? = nil) {
            self.id = id
            self.nextToken = nextToken
            self.nextReadOnlyToken = nextReadOnlyToken
        }
    }
}
