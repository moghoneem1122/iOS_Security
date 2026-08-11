import Foundation
import Security


struct KeychainHelper{
    //MARK: -save
    static func save (_ value: String, forKey key: String )->OSStatus{
        let data = Data(value.utf8)
       let status = SecItemAdd(
            [
                kSecClass : kSecClassGenericPassword,
                kSecAttrAccount : key,
                kSecValueData : data
            ] as CFDictionary,
            nil
        )
        return status
    }
    
    //MARK: -Read
    static func read(forKey key: String) -> String? {
        let query: [CFString: Any] = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrAccount: key,
            kSecReturnData: true
        ]

        var result: AnyObject?

        let status = SecItemCopyMatching(
            query as CFDictionary,
            &result
        )

        guard status == errSecSuccess,
              let data = result as? Data,
              let value = String(data: data, encoding: .utf8) else {
            return nil
        }

        return value
    }
    //MARK: -Delete
    
    static func delete(forKey key: String) -> OSStatus {
        let query: [CFString: Any] = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrAccount: key
        ]

        let status = SecItemDelete(
            query as CFDictionary
        )

        return status
    }
    
    //MARK: -Update
    
    static func update(_ value: String, forKey key: String) -> OSStatus {
        let query: [CFString: Any] = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrAccount: key
        ]

        let data = Data(value.utf8)

        let attributes: [CFString: Any] = [
            kSecValueData: data
        ]

        let status = SecItemUpdate(
            query as CFDictionary,
            attributes as CFDictionary
        )

        return status
    }
    
    
}
