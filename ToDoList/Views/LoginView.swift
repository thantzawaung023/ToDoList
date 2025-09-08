//
//  LoginView.swift
//  ToDoList
//
//  Created by MTMadmin on 04/09/2025.
//

import SwiftUI

struct LoginView: View {
    @StateObject var viewModel = LoginViewViewModel();
    
    var body: some View {
        NavigationStack{
            VStack{
                // Header
                HeaderView(background:.pink, title:"To Do App", subTitle: "Get something new", angle: 15)
                
                // Login Form
                Form{
                    if !viewModel.errorMessage.isEmpty {
                        Text(viewModel.errorMessage)
                            .foregroundColor(Color.red)
                    }
                    // Email
                    TextField("Emial Address",text:$viewModel.email)
                        .textFieldStyle(DefaultTextFieldStyle())
                        .textInputAutocapitalization(.none)
                    
                    // Password
                    SecureField("Password",text:$viewModel.password)
                        .textFieldStyle(DefaultTextFieldStyle())
                    
                    // Login Btn
                    CustomButton(title: "Login", background: Color.blue) {
                        // Attach login
                        viewModel.login()
                    }
                    .padding()
                }
                .offset(y:-50)
                
                // Create Account
                VStack{
                    Text("New around here?")
                    
                    NavigationLink("Create an Account",destination: RegisterView())
                }
                .padding(.bottom,50)
                
                Spacer()
            }
        }
    }
}

#Preview {
    LoginView()
}
