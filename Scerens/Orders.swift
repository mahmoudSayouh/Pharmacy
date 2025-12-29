//
//  Orders.swift
//  Pharmacy
//
//  Created by ماك on 27/08/2025.
//

import SwiftUI

struct Orders: View {
    @Environment(\.dismiss) var dismiss
    // الحالة اللي بتحدد أي تاب مفتوح
    
    @State  private var  selectedTab: Int = 0
       
    
    var body: some View {
        VStack(spacing: 20){
            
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
            ZStack(alignment: .leading){
                Button {
                    selectedTab = 0
                } label: {
                    ZStack{
                        Rectangle()
                            .fill(selectedTab == 0 ? .white: .gray.opacity(0.3))
                            .frame( width: 285, height: 70)
                            .cornerRadius(9)
                        Text("                            History")
                            .foregroundColor(selectedTab == 0 ? .green: .black)
                            .font(.title2)
                            .fontWeight(.medium)
                    }
                }
                Button {
                    selectedTab = 1
                } label: {
                    ZStack{
                      
                        Rectangle()
                            .fill(selectedTab == 1 ? .white: .gray.opacity(0.3))
                            .frame(width: 130, height: 65)
                            .cornerRadius(9)
                        Text("Active")
                            .foregroundColor(selectedTab == 1 ? .green: .black)
                            .font(.title2)
                            .fontWeight(.medium)
                    }.padding(8)
                                         
                }

                
            }
            
            if selectedTab == 1 {
                
                HStack {
                        // الجزء الشمال (الأيقونات + الخط)
                        VStack {
                            // Pickup icon
                            Image(systemName: "arrow.down.circle.fill")
                                .font(.system(size: 24))
                                .foregroundColor(.green)
                            
                            // Dashed line
                            
                            // divider costmized
                            Rectangle()
                                .fill(Color.gray.opacity(0.3))
                                .frame(width: 1, height: 40)
                                .overlay(
                                    Rectangle()
                                        .stroke(style: StrokeStyle(lineWidth: 1, dash: [4]))
                                        .foregroundColor(.gray.opacity(0.5))
                                )
                            
                            
                            // Destination icon
                            Image(systemName: "mappin.circle.fill")
                                .font(.system(size: 24))
                                .foregroundColor(.gray)
                        }
                        
                        // الجزء اليمين (النصوص)
                        VStack(alignment: .leading, spacing: 16) {
                            
                            // Pickup Row
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("344 Elm Street, Springfield")
                                        .font(.system(size: 16, weight: .semibold))
                                        .foregroundColor(.black)
                                    
                                    Text("Pickup point")
                                        .font(.system(size: 14))
                                        .foregroundColor(.gray)
                                }
                                
                                Spacer()
                                
                                VStack(alignment: .trailing, spacing: 4) {
                                    Text("Payment")
                                        .font(.system(size: 12))
                                        .foregroundColor(.gray)
                                    
                                    Text("50 EL")
                                        .font(.system(size: 14, weight: .semibold))
                                        .foregroundColor(.green)
                                        .padding(.horizontal, 8)
                                        .padding(.vertical, 4)
                                        .background(Color.green.opacity(0.15))
                                        .cornerRadius(8)
                                }
                            }
                            
                            // Destination Row
                            VStack(alignment: .leading, spacing: 4) {
                                Text("344 Elm Street, Springfield")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.black)
                                
                                Text("Destination")
                                    .font(.system(size: 14))
                                    .foregroundColor(.gray)
                            }
                        }
                        .padding(.leading, 8)
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(12)
                    .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
                    .frame(width: 343, height: 161)
                Spacer()
            } else {
                
                VStack{
                    HStack(spacing: 140){
                        
                        Text("History points ")
                            .foregroundStyle(.gray)
                        
                        Text(" 3 Results  ")
                    }
                    VStack{
                        HStack(spacing: 100){
                            Text("Today ,04:00 PM ")
                            
                            Text(" #1223344 ")
                                .foregroundStyle(.gray)
                        }
                        HStack(spacing: 100){
                            Text("Payment #12344 ")
                            
                            HStack{
                                Image(systemName: "sun.min.fill")
                                    .foregroundStyle(.yellow)
                                    .font(.title2)
                                Text(" - 100")
                                
                            }
                        }
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.white) // خلفية بيضا
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.gray.opacity(0.5), lineWidth: 1) // الإطار
                    )
                    .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
                }
             
                
            }
            
            
          
            Spacer()
        }//Vstack
    }
}

#Preview {
    Orders()
}
