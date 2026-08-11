import Foundation

struct AppConfigurationHelper {
    
    static let environment: String = {
        return Bundle.main.object(
            forInfoDictionaryKey: "APP_ENVIRONMENT"
        ) as? String ?? "Unknown"
    }()
    
    static let apiBaseURL: String = {
        return Bundle.main.object(
            forInfoDictionaryKey: "API_BASE_URL"
        ) as? String ?? "Unknown"
    }()
}
