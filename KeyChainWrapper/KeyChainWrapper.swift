// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation
import Security

@MainActor
public class KeyChainWrapper {
    
     public static let shared = KeyChainWrapper()
    
    private init() { }
    
    public func save(key: String, value: Data) -> OSStatus {
        
        let query: [String: Any] = [kSecClass as String: kSecClassGenericPassword, kSecAttrAccount as String: key, kSecValueData as String: value]
        SecItemDelete(query as CFDictionary)
        return SecItemAdd(query as CFDictionary, nil)
    }
    
    public func retrive(key: String) -> Data? {
        
        let query: [String: Any] = [kSecClass as String: kSecClassGenericPassword, kSecAttrAccount as String: key, kSecReturnData as String: kCFBooleanTrue ?? false, kSecMatchLimit as String: kSecMatchLimitOne]
        var item: CFTypeRef?
        let status = SecItemCopyMatching(query as CFDictionary, &item)
        guard status == errSecSuccess else { return nil }
        return item as? Data
    }
    
    public func delete(key: String) -> OSStatus {
        
        let query: [String: Any] = [kSecClass as String: kSecClassGenericPassword, kSecAttrAccount as String: key]
        
        return SecItemDelete(query as CFDictionary)
    }
}
