//
//  RegisterViewViewModel.swift
//  ToDoList
//
//  Created by MTMadmin on 04/09/2025.
//

import Foundation
import FirebaseAuth
import FirebaseFirestore


class RegisterViewViewModel : ObservableObject {
    @Published var name = ""
    @Published var email = ""
    @Published var password = ""
    @Published var errorMessage = ""
    @Published var isLoading = false
    
    init() {
    }
    
    
   func register(){
       // validate
       guard _validate() else {
           isLoading = false
           return;
       }
       
       // register
       Auth.auth().createUser(withEmail: email, password: password) { result, error in
           self.isLoading = false
           guard let userId = result?.user.uid else{
                  self.errorMessage = "❌ Register failed: \(error!.localizedDescription)"
                  print("❌ Register failed: \(error!.localizedDescription)")
                  return
            }
           
           // insert into user table
           self._insertUserRecord(id:userId)
            print("✅ Register success: \(result?.user.email ?? "")")
          }
   }
    
    private func _validate()-> Bool{
        isLoading = true
        errorMessage = ""
        guard !email.trimmingCharacters(in: .whitespaces).isEmpty,
              !password.trimmingCharacters(in: .whitespaces).isEmpty,
              !name.trimmingCharacters(in: .whitespaces).isEmpty else {
            
            errorMessage = "Please Fill in all fields."
            return false;
        }
        guard email.contains("@"),
              email.contains(".") else {
            
            errorMessage = "Please enter valid email."
            return false;
        }
        guard password.count >= 6 else {
            
            errorMessage = "Please enter password at least 6 characters."
            return false;
        }
        return true;
    }
    
    private func _insertUserRecord(id:String){
        let newUser = User(id: id, name: name, email: email, joined: Date().timeIntervalSince1970)
        let db = Firestore.firestore()
        
        db.collection("users")
          .document(id)
          .setData(newUser.asDictionary())
    }
    
}
