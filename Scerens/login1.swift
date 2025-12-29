//
//  login1.swift
//  Pharmacy
//
//  Created by ماك on 29/03/2025.
//

import SwiftUI

struct login1: View {
    @AppStorage("isLoggedIn") var isLoggedIn: Bool = false

    @Binding var Indexx: Int
    
    @State var email: String = ""
   
    @State var gooo: Bool = false

    var model: Pruduct
    
    var body: some View {
        NavigationStack {
            VStack{
                Image("4")
                    .resizable()
                    .scaledToFit()
                    .padding()
                TextField( "Enter your phone", text: $email)
                    .padding()
                    .cornerRadius(10)
                    .background(.gray.opacity(0.1))
                    .cornerRadius(20)
                    .lineLimit(1)
                
                
                Button(action: {
                    withAnimation {
                        UserDefaults.standard.set(false, forKey: "bosol")
                    }
                }) {
                    Text("Login")
                        .font(.title)
                        .fontWeight(.medium)
                        .foregroundColor(.white)
                        .padding()
                        .frame(width: 350,height: 53)
                        .background(Color.green.opacity(0.8))
                        .cornerRadius(20)
                }
                
                HStack{
                    Text("Don't have an account? ")
                        .font(.caption)
                        .foregroundColor(.gray)
                    Button {
                        withAnimation{
                            Indexx = 4
                        }
                    } label: {
                        Text("Sing up")
                            .font(.caption)
                            .foregroundStyle(.green)
                        
                    }
                    
                }
            }// Vs
            .padding()
            .navigationDestination(isPresented: $gooo) {
                Tapabar(model: products [0])
                    .environmentObject(CartManger())
            }
            .navigationBarBackButtonHidden()
        }
    }
}

#Preview {
    login1(Indexx: OnbordView(Indexx: 3).$Indexx, model: products [0])
}
