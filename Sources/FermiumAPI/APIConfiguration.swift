#if os(macOS)
import FermiumCore
import Foundation

public struct APILimits: Sendable {
    public var maxBodyBytes: Int
    public var maxHeaderBytes: Int
    public var requestsPerMinute: Int
    public var buckets: [String: Int]
    public var refusesOversizeBeforeReading: Bool

    public init(maxBodyBytes: Int = 64 * 1024 * 1024, maxHeaderBytes: Int = 32 * 1024, requestsPerMinute: Int = 120, buckets: [String: Int] = [:],
                refusesOversizeBeforeReading: Bool = true) {
        self.refusesOversizeBeforeReading = refusesOversizeBeforeReading
        self.maxBodyBytes = maxBodyBytes
        self.maxHeaderBytes = maxHeaderBytes
        self.requestsPerMinute = requestsPerMinute
        self.buckets = buckets
    }
}

public struct APIDocs: Sendable {
    public var theme: DocsTheme
    public var intro: @Sendable (Int) -> String

    public init(theme: DocsTheme, intro: @escaping @Sendable (Int) -> String) {
        self.theme = theme
        self.intro = intro
    }
}

public struct APIConfiguration: Sendable {
    public var port: Int
    public var identity: AppIdentity
    public var tokenStore: TokenStore
    public var limits: APILimits
    public var description: APIDescription
    public var docs: APIDocs
    public var mcp: MCPConfiguration?

    public init(port: Int, identity: AppIdentity, tokenStore: TokenStore, limits: APILimits = APILimits(), description: APIDescription,
                docs: APIDocs, mcp: MCPConfiguration? = nil) {
        self.port = port
        self.identity = identity
        self.tokenStore = tokenStore
        self.limits = limits
        self.description = description
        self.docs = docs
        self.mcp = mcp
    }
}
#endif
