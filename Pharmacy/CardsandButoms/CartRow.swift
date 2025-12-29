//
//  CartRow.swift
//  Pharmacy
//
//  Created by ماك on 28/07/2025.
//

import SwiftUI


struct CartRow: View {
    
    @EnvironmentObject var carmanger: CartManger
    var model: Pruduct
    
    var body: some View {
        HStack(spacing: 10){
           
            VStack(alignment: .leading, spacing: 5) {
                Spacer()
                Text(model.name)
                    .bold()
              Text("\(model.ml)")
               
                HStack(spacing:0  ){
                    
                    Text ("\(model.price) EL")
                        .bold()
                        .foregroundStyle(.green)
                    
                    
                    
                    steprplus(sizewid: 20,sizehi: 22)
                
                        
                }
                
            }
            Spacer()
            
            Image(systemName: "trash.fill")
                .foregroundStyle(.red)
                .onTapGesture {
                    carmanger.removeCart(product: model)
                }
            
            Image(model.imageName)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 90)
                .cornerRadius(10)
            
            
        }// Hstack
        .padding(.horizontal)
        .frame(width: 370, height: 110)
        .background(Color.gray.opacity(0.09))
        .cornerRadius(10)
        
    }
    
}
#Preview {
    CartRow(model: products[1])
        .environmentObject(CartManger())
}
