//
//  MyPoints.swift
//  Pharmacy
//
//  Created by ماك on 29/08/2025.
//

import SwiftUI

struct MyPoints: View {
    @Environment(\.dismiss) var dismiss
    var body: some View {
        NavigationStack{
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
            
            VStack{
                
                Image("27")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 250, height: 250)
                    .padding()
                HStack{
                    VStack{
                        Text("Available Points ")
                            .font(.title2)
                        
                        Text("16 points = 500 EL ")
                            .foregroundStyle(.gray)
                            .font(.caption)
                    }
                    
                    Spacer()
                    ZStack{
                        RoundedRectangle(cornerRadius: 7)
                            .stroke(Color.gray)
                            .font(.title)
                            .frame(width: 50, height: 50)
                        Text(" 16")
                            .padding(.trailing,0.9 )
                            .foregroundStyle(.green)
                            .font(.title)
                        
                    }
                    
                    
                    
                }
                Text(" Expires on 12/12/2025")
                    .foregroundStyle(.red)
                    .font(.callout)
                
                
            }.padding()
            // MoHem Gedn fe e4kl
            
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.gray.opacity(0.5), lineWidth: 1) // الإطار
                )
                .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
            
                .padding()
            Spacer()
        }
    }
}

#Preview {
    MyPoints()
}
