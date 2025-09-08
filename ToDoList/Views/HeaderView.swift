//
//  HeaderView.swift
//  ToDoList
//
//  Created by MTMadmin on 04/09/2025.
//

import SwiftUI

struct HeaderView: View {
    let background:Color;
    let title:String;
    let subTitle:String;
    let angle:Double;
    
    var body: some View {
        ZStack{
            RoundedRectangle(cornerRadius: 0)
                .foregroundColor(background)
                .rotationEffect(Angle(degrees: angle))
            
            VStack{
                Text(title)
                    .font(.system(size: 50))
                    .foregroundColor(Color.white)
                    .bold()
                
                Text(subTitle)
                    .font(.system(size: 30))
                    .foregroundColor(Color.white)
            }
            .padding(.top,80)
        }
        .frame(width: UIScreen.main.bounds.width * 3,height: 350)
        .offset(y:-150)
        
    }
}

#Preview {
    HeaderView(background: .pink, title:"title", subTitle:"subTitle", angle:15)
}
