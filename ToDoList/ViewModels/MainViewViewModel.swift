//
//  MainViewViewModel.swift
//  ToDoList
//
//  Created by MTMadmin on 04/09/2025.
//

import Foundation
import FirebaseAuth

class MainViewViewModel : ObservableObject {
    @Published var currentUserId = ""
    private var handler : AuthStateDidChangeListenerHandle?
    
    init(){
        handler = Auth.auth().addStateDidChangeListener{[weak self] _, user in
            DispatchQueue.main.async {
                self?.currentUserId = user?.uid ?? ""
            }
        }
    }
    
    public var isSignedIn: Bool{
        return Auth.auth().currentUser != nil
    }
}
