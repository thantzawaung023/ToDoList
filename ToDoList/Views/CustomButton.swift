//
//  CustomButton.swift
//  ToDoList
//
//  Created by MTMadmin on 05/09/2025.
//

import SwiftUI

struct CustomButton: View {
    let title : String;
    let background : Color;
    let action : () -> Void;
    
    var body: some View {
        // Btn
        Button {
            action()
        }label: {
           
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .foregroundColor(background)
                
                Text(title)
                    .foregroundColor(Color.white)
                    .bold()
            }
            
        }
    }
}

#Preview {
    CustomButton(title: "title", background: Color.blue) {
        // attach logic
    }
}
