    //
    //  Cart Row Detils.swift
    //  Pharmacy
    //
    //  Created by ماك on 09/08/2025.
    //

    import SwiftUI

    struct Cart_Row_Detils: View {
        @EnvironmentObject var carmanger: CartManger
        var model: Pruduct
        var body: some View {
           HStack{
               VStack(alignment: .leading){
                   Text(model.name)
                       .font(.system(size: 17, weight: .bold, design: .default))
                   Text(model.ml)

               }
               Spacer()
               Text(" \(model.price) EL")
                   .font(.system(size: 20, weight: .bold, design: .default))
                   .foregroundStyle(.green)
            }// Hstack
           .padding(.horizontal)
           .frame(width: 370, height: 80)
           .background(Color.gray.opacity(0.09))
           .cornerRadius(10)
        }
    }

    #Preview {
        Cart_Row_Detils(model: products[0])
            .environmentObject(CartManger())
    }
