//
//  Profile.swift
//  Pharmacy
//
//  Created by ماك on 03/06/2025.
//

import SwiftUI

struct Profile: View {
    @Environment(\.dismiss) var dismiss
    @AppStorage("isLoggedIn") var isLoggedIn: Bool = false
    @State var Name: String = ""
    @State var Email: String = ""
    @State var Number: String = ""
 
    
    var body: some View {
        VStack{
            // ===== Header =====
            HStack {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left") // chevron أحسن شكلاً
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundStyle(.white)
                        .padding(.leading, 12) // padding داخلي
                        .padding(.vertical, 8)
                }
                
                Spacer()
                
                Text("Prescription")
                    .foregroundStyle(.white)
                    .font(.title2)
                    .fontWeight(.semibold)
                
                Spacer()
                
                // علشان النص يكون في النص بالظبط
                Spacer()
                    .frame(width: 40)
            }
            .frame(maxWidth: .infinity, maxHeight: 90, alignment: .center)
            .background(.green)

            ///  ====== Edit Button
         HStack{
             Spacer()
             Button {
                 
             } label: {
                 Image(systemName: "person.fill")
                    
                 Text("Edit Profile ")
                   
             } .foregroundColor(.green)
                 .background{
                     RoundedRectangle(cornerRadius: 12)
                         .fill(Color.green.opacity(0.15)
                          
                               
                ) }
                 
                 .padding()
                 
             

            }
            
            VStack (alignment : .leading){
           
                   
               Text(" Full Name")
                    .fontWeight(.medium)
                
                TextField("Ahmed Ali", text: $Name)
                    .textFieldStyle(Stylish())
                
                Text(" Email")
                     .fontWeight(.medium)
                 
                TextField("alie@gmail.com", text: $Email)
                    .textFieldStyle(Stylish())
                
                Text(" Phone Number")
                     .fontWeight(.medium)
                 
                TextField("    +20 xxxxxxxxxx", text: $Number)
                    .textFieldStyle(Stylish())
                    .overlay(
                        HStack {
                           
                            Text("  🇪🇬")
                                .foregroundColor(.gray)
                                .padding(.trailing, 12)
                            Spacer()
                        }
                    )
            }
            
            Spacer()
            
            Button {
                withAnimation {
                    isLoggedIn.toggle()
                   }
            } label: {
                Text("تسجيل الخروج")
                                   .foregroundColor(.white)
                                   .padding()
                                   .background(Color.red)
                                   .cornerRadius(10)
            }

        }
    }
}

struct Stylish: TextFieldStyle {
    @State var corint: String = ""
    func _body(configuration: TextField<Self._Label>) -> some View {
        configuration
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(Color.ggg)
            .cornerRadius(10)
            .shadow(radius: 2)
            .frame(width: 350)
    }
}

#Preview {
    Profile()
}
