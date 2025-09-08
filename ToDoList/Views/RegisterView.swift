//
//  RegisterView.swift
//  ToDoList
//
//  Created by MTMadmin on 04/09/2025.
//

import SwiftUI

struct RegisterView: View {
    @StateObject var viewModel = RegisterViewViewModel()
    
    var body: some View {
            VStack{
                // Header
                HeaderView(background:.orange, title:"Register", subTitle: "Get something new", angle: -15)
                
                // Login Form
                Form{
                    if !viewModel.errorMessage.isEmpty{
                        Text(viewModel.errorMessage)
                            .foregroundColor(Color.red)
                    }
                    // Name
                    TextField("Full Name",text:$viewModel.name)
                        .textFieldStyle(DefaultTextFieldStyle())
                        .textInputAutocapitalization(.none)
                        .autocorrectionDisabled()
                    
                    // Email
                    TextField("Emial Address",text:$viewModel.email)
                        .textFieldStyle(DefaultTextFieldStyle())
                        .textInputAutocapitalization(.none)
                    
                    // Password
                    SecureField("Password",text:$viewModel.password)
                        .textFieldStyle(DefaultTextFieldStyle())
                    
                    // Btn
                    CustomButton(title: "Create Account", background: Color.green) {
                        // Attempt register
                        viewModel.register()
                    }
                    .padding()
                }
                .offset(y:-50)
                
                // Create Account
                Spacer()
            }
    }
}

#Preview {
    RegisterView()
}
