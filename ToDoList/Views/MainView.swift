//
//  ContentView.swift
//  ToDoList
//
//  Created by MTMadmin on 04/09/2025.
//

import SwiftUI

struct MainView: View {
    @StateObject var viewModel = MainViewViewModel()
    
    var body: some View {
        if viewModel.isSignedIn, !viewModel.currentUserId.isEmpty{
            TabView(){
                ToDoListView()
                    .tabItem {
                        Label("Home",systemImage: "house")
                    }
                
                ProfileView()
                    .tabItem {
                        Label("Profile",systemImage:  "person.circle")
                    }
            }
        }else{
            LoginView()
        }
    }
}

#Preview {
    MainView()
}
