
import SwiftUI

struct KeychainView: View {
    @State private var showSecurityWarning = false
    var body: some View {
        VStack{
            Text("Current Environment:")
                       
                       Text(AppConfigurationHelper.environment)
                           .font(.title)
                       
                       Text("API Base URL:")
                       
                       Text(AppConfigurationHelper.apiBaseURL)
                           
            
            Button("Save"){
                
               let result = KeychainHelper.save("my secret", forKey: "KeyChain")
                
                print(result)
            }
            Button("read"){
                if let token = KeychainHelper.read(forKey: "KeyChain") {
                    print(token)
                } else {
                    print("No token found")
                }
            }
            Button("Delete"){
                let status = KeychainHelper.delete(forKey: "KeyChain")
                print(status)
            }
            
            Button("Update") {
                let status = KeychainHelper.update(
                    "updated secret",
                    forKey: "KeyChain"
                )
                
                print(status)
            }
            
        }.onAppear {
            showSecurityWarning = JailbreakDetectionHelper.isJailbroken
                
        }.alert("Security Warning", isPresented: $showSecurityWarning) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("This device may be jailbroken. Some security features may be compromised.")
        }
            
        
    }
}
#Preview {
    KeychainView()
}
