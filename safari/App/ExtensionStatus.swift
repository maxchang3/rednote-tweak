import SafariServices
import Security

enum ExtensionStatus {
    case checking
    case enabled
    case disabled
    case notFound
    case unavailable(NSError)

    init(error: NSError) {
        if error.domain == SFErrorDomain && error.code == SFErrorCode.noExtensionFound.rawValue {
            self = .notFound
        } else {
            self = .unavailable(error)
        }
    }

    func retryDelay(attempt: Int, watchingSafari: Bool) -> Duration? {
        switch self {
        case .notFound where watchingSafari, .disabled where watchingSafari:
            return attempt < 30 ? .seconds(2) : nil
        case .notFound where attempt < 2:
            // macOS may still be registering the extension on first launch.
            return .seconds(attempt + 1)
        default:
            return nil
        }
    }

    var canOpenSettings: Bool {
        switch self {
        case .enabled, .disabled: return true
        default: return false
        }
    }

    // The host and embedded extension are signed together by Xcode.
    static let isAdHocBuild: Bool = {
        var code: SecCode?
        var signature: SecStaticCode?
        var info: CFDictionary?
        guard SecCodeCopySelf([], &code) == errSecSuccess, let code,
              SecCodeCopyStaticCode(code, [], &signature) == errSecSuccess, let signature,
              SecCodeCopySigningInformation(signature, SecCSFlags(rawValue: kSecCSSigningInformation), &info) == errSecSuccess,
              let values = info as? [String: Any],
              let flags = values[kSecCodeInfoFlags as String] as? UInt32 else { return false }
        return flags & SecCodeSignatureFlags.adhoc.rawValue != 0
    }()
}
