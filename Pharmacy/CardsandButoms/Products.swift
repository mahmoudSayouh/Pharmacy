//
//  Products.swift
//  Pharmacy
//
//  Created by ماك on 08/05/2025.
//

import SwiftUI

struct MainProducts: View {
    @EnvironmentObject var carmanger: CartManger
    var model: Pruduct
    
    var body: some View {
        ZStack {
            VStack(alignment: .leading, spacing: 4) {
                Image(model.imageName)
                    .resizable()
                    .scaledToFit()
                    .frame( height: 120)
                Text(model.name)
                    .foregroundStyle(Color.black)
                    .font(.title2)
                    .bold()
                
                Text(model.description)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                Text("\(model.price) EL")
                    .font(.subheadline)
                    .bold()
                    .foregroundStyle(Color.green)
                
            }
            .padding()
            .background(Color(.systemBackground))
            .frame(width: 180,height: 270)
            .cornerRadius(30)
            .shadow(radius: 3)
            HStack {
                Spacer() // يدز الزرار ناحية اليمين
                Button {
                 carmanger.addCart(product: model)
                } label: {
                    Image(systemName: "plus")
                        .padding()
                        .foregroundStyle(Color.green)
                        .background(.white)
                        .cornerRadius(40)
                       
                }
            } .frame(width: 150, height: 240) 
        }
    }
}

#Preview {
    MainProducts(model: products[2])
        .environmentObject(CartManger())
}
