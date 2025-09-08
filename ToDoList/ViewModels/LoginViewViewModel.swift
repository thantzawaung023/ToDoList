//
//  LoginViewViewModel.swift
//  ToDoList
//
//  Created by MTMadmin on 04/09/2025.
//

import Foundation
import FirebaseAuth


class LoginViewViewModel : ObservableObject {
    @Published var email = ""
    @Published var password = ""
    @Published var errorMessage = ""
    @Published var isLoading = false
    
    init() {
    }
    
    
   func login(){
       // validate
       guard _validate() else {
           isLoading = false
           return;
       }
       
       // login
       Auth.auth().signIn(withEmail: email, password: password) { result, error in
           self.isLoading = false
              if let error = error {
                  self.errorMessage = "❌ Login failed: \(error.localizedDescription)"
                  print("❌ Login failed: \(error.localizedDescription)")
                  return
              }
              print("✅ Login success: \(result?.user.email ?? "")")
          }
   }
    
    private func _validate()-> Bool{
        isLoading = true
        errorMessage = ""
        guard !email.trimmingCharacters(in: .whitespaces).isEmpty,
              !password.trimmingCharacters(in: .whitespaces).isEmpty else {
            
            errorMessage = "Please Fill in all fields."
            return false;
        }
        guard email.contains("@"),
              email.contains(".") else {
            
            errorMessage = "Please enter valid email."
            return false;
        }
        return true;
    }
    
}
