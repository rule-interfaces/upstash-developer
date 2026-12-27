public import Coder
public import IETF_RFC_791
public import JSON
import JSON_IETF_RFC_791
public import JSON_Macros

extension Upstash.Developer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLog: Hashable, Sendable, JSON.Coded {
        public var logId: String?
        public var customerId: String?
        public var actor: String?
        public var timestamp: Int64?
        public var action: Int64?
        public var actionString: String?
        public var source: String?
        public var entity: String?
        public var secondaryEntity: String?
        public var thirdEntity: String?
        public var readableFormat: String?
        public var ip: Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>?
        public var ttl: Int64?
        public var reason: String?
        public var notes: String?

        public init(
            logId: String? = nil,
            customerId: String? = nil,
            actor: String? = nil,
            timestamp: Int64? = nil,
            action: Int64? = nil,
            actionString: String? = nil,
            source: String? = nil,
            entity: String? = nil,
            secondaryEntity: String? = nil,
            thirdEntity: String? = nil,
            readableFormat: String? = nil,
            ip: Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>? = nil,
            ttl: Int64? = nil,
            reason: String? = nil,
            notes: String? = nil
        ) {
            self.logId = logId
            self.customerId = customerId
            self.actor = actor
            self.timestamp = timestamp
            self.action = action
            self.actionString = actionString
            self.source = source
            self.entity = entity
            self.secondaryEntity = secondaryEntity
            self.thirdEntity = thirdEntity
            self.readableFormat = readableFormat
            self.ip = ip
            self.ttl = ttl
            self.reason = reason
            self.notes = notes
        }
    }
}
