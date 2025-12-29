//
//  CuntactUs.swift
//  Pharmacy
//
//  Created by ماك on 29/08/2025.
//

import SwiftUI

struct CuntactUs: View {
    @Environment(\.dismiss) var dismiss
    @State var Name: String = ""
    @State var Email: String = ""
    @State var Number: String = ""
    @State var text: String = ""
    @State var text2: String = ""
    
    var body: some View {
        HStack {
            Button { dismiss() } label: {
                Image(systemName: "chevron.left")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(.white)
                    .padding(.leading, 12)
                    .padding(.vertical, 8)
            }
            Spacer()
            Text("Oredrs")
                .font(.system(size: 28, weight: .bold))
                .padding(.trailing, 21.0)
                .foregroundStyle(.white)
            Spacer()
        }
        
        .frame(height: 80)
        .background(.green)

        VStack (alignment : .leading, spacing: 10){
            Text(" Full Name")
            
            TextField(" Enter your Name", text: $Name)
                .textFieldStyle(Stylish())
            
            Text(" Email")
            TextField(" Enter your Email", text: $Email)
                .textFieldStyle(Stylish())
            
            Text("Phone")
            TextField("    +20 xxxxxxxxxx ", text: $Number)
                .textFieldStyle(Stylish())
                .overlay(
                    HStack {
                       
                        Text("  🇪🇬")
                            .foregroundColor(.gray)
                            .padding(.trailing, 12)
                        Spacer()
                    }
                )
               
            
            Text("Write Message ")
                .font(.title3)
                .fontWeight(.semibold)
                .foregroundStyle(.black)
            
            TextField("XXXXXXX", text: $text)
                .padding()
                .frame(width: 350, height: 120)
                .background(Color.ggg)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.green.opacity(0.6), lineWidth: 1.2) // أنعم من border
                )
                .cornerRadius(12)
                .shadow(color: .green.opacity(0.15), radius: 4, x: 0, y: 2)
            
            
             
            TextField("Attachment  image or document         ", text: $text2)
                .padding(.top, 16.0)
                .textFieldStyle(Stylish())
            
        }
        .padding()
      
        Spacer()
        Button {
            
        } label: {
            Text("Send ")
                .font(.title2)
                .bold()
                .foregroundStyle(.white)
                .frame(width: 350 , height: 50)
                .background(.green)
                .cornerRadius(10)
        }
        .padding(.vertical, 58.0)
    }
}

#Preview {
    CuntactUs()
}
