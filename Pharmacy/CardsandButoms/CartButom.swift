//
//  CartButom.swift
//  Pharmacy
//
//  Created by ماك on 24/07/2025.
//

import SwiftUI

struct CartButom: View {
   @State  var numberOfProducts : Int
//    var model: Pruduct
    var body: some View {
        ZStack(alignment: .topTrailing, ){
            Image(systemName: "cart")
              .font(.system(size: 25))
              .padding(.top, 6 )
           if numberOfProducts > 0 {
               Text("\(numberOfProducts)")
                   
                   .font(.caption2)
                   .foregroundColor(.white)
                   .frame(width: 15, height: 15)
                   .background(Color(hue: 1.0, saturation: 0.89, brightness: 0.8260, opacity: 0.9))
                   .clipShape(Circle())
                   
          }
        }
    }
}

#Preview {
    CartButom( numberOfProducts: 1)
}
