//
//  Catigory.swift
//  Pharmacy
//
//  Created by ماك on 08/05/2025.
//

import Foundation

enum CategoryType: Hashable {
    case vitamins
    case cosmetics
    case medicines
}


struct category: Identifiable {
    let id: Int
    let image : String
    let texxt : String
    let type: CategoryType // ✅ نوع القسم (جديد)
}


let Catigories: [category] = [
    category(id: 1, image: "8", texxt: "Vitamins" , type: .medicines),
    category(id: 2, image: "6", texxt: "Cosmatics" , type: .medicines),
    category(id: 3, image: "7", texxt: "Mediciens" , type: .medicines),
        
]
