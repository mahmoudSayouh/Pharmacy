//
//  CartManger.swift
//  Pharmacy
//
//  Created by ماك on 26/07/2025.
//

import Foundation

class CartManger: ObservableObject {
    @Published private(set) var products: [Pruduct] = []
    @Published private(set) var total: Int = 0
    // زيادة عنصر و زيادة حسابه 
    func addCart(product : Pruduct) {
        products.append(product)
        total += product.price
        
    }
     //  حذف عنصر و خصم حسابه
    func removeCart (product : Pruduct) {
        products = products.filter { $0.id != product.id }
        total -= product.price
    }
    // حساب ال Quantity
//    func calculateQuantity(for product: Pruduct) -> Int {
//           return products.filter { $0.id == product.id }.count
//       }
    
    
    
}
