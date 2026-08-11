import Foundation
import UIKit

struct JailbreakDetectionHelper {
    
    static var isJailbroken: Bool {
        return hasSuspiciousFiles
            || hasSuspiciousApplications
            || canWriteOutsideSandbox
    }
    
    // MARK: - Check 1: Suspicious Files / Directories
    
    private static var hasSuspiciousFiles: Bool {
        let suspiciousPaths = [
            "/Applications/Cydia.app",
            "/Applications/Sileo.app",
            "/Applications/Zebra.app",
            "/Library/MobileSubstrate/MobileSubstrate.dylib",
            "/usr/sbin/sshd",
            "/usr/bin/ssh",
            "/etc/apt",
            "/private/var/lib/apt/",
            "/private/var/lib/cydia/",
            "/var/jb/"
        ]
        
        return suspiciousPaths.contains { path in
            FileManager.default.fileExists(atPath: path)
        }
    }
    
    // MARK: - Check 2: Suspicious Applications
    
    private static var hasSuspiciousApplications: Bool {
        let suspiciousApplications = [
            "cydia://",
            "sileo://",
            "zebra://"
        ]
        
        return suspiciousApplications.contains { scheme in
            guard let url = URL(string: scheme) else {
                return false
            }
            
            return UIApplication.shared.canOpenURL(url)
        }
    }
    
    // MARK: - Check 3: Sandbox Escape
    
    private static var canWriteOutsideSandbox: Bool {
        let testPath = "/private/jailbreak_test.txt"
        
        do {
            try "jailbreak_test".write(
                toFile: testPath,
                atomically: true,
                encoding: .utf8
            )
            
            try? FileManager.default.removeItem(atPath: testPath)
            
            return true
        } catch {
            return false
        }
    }
}
