//
//  Pruduct.swift
//  Pharmacy
//
//  Created by ماك on 08/05/2025.
//

import Foundation

struct Pruduct: Identifiable {
        let id = UUID()
        let imageName: String
        let name: String
        let description: String
        let price: Int
        let originalPrice: Double? // السعر الأصلي (للعرض عند وجود خصم)
        var quantity: Int = 0 // الكمية المضافة للسلة
        var ml: String
}

let products: [Pruduct] = [
    Pruduct(imageName: "15", name: "Bronchicum ", description: "a fever-reducing medicine that helps get rid of high fever a fever-reducing medicine that helps get rid of high fever a fever-reducing medicine that helps get rid of high fever a fever-reducing medicine that helps get rid of high fever..", price: 25, originalPrice: 12, ml: "Cough Syrup 100 ml "),
    Pruduct(imageName: "9", name: "Tusskan ", description: "a fever-reducing medicine that helps get rid of high fever a fever-reducing medicine that helps get rid of high fever a fever-reducing medicine that helps get rid of high fever a fever-reducing medicine that helps get rid of high fever..", price: 15, originalPrice: 13, ml: "Cough Syrup 100 ml "),
    Pruduct(imageName: "14", name: "Tusskan ", description: "Description. Tobramycin and dexamethasone is a combination of an antibiotic and a corticosteroid. It is used in the eye to prevent permanent damage, which may occur with certain eye problems. This medicine is available only with your doctor's prescription."
, price: 67, originalPrice: 150, ml: "cough syrup 100 ml "),
    Pruduct(imageName: "9", name: "Tusskan",description: "a fever-reducing medicine that helps get rid of high fever a fever-reducing medicine that helps get rid of high fever a fever-reducing medicine that helps get rid of high fever a fever-reducing medicine that helps get rid of high fever..",price: 30, originalPrice: 201, ml: "cough syrup 100 ml "),
    Pruduct(imageName: "9", name: "Tusskan",description: "a fever-reducing medicine that helps get rid of high fever a fever-reducing medicine that helps get rid of high fever a fever-reducing medicine that helps get rid of high fever a fever-reducing medicine that helps get rid of high fever..",price: 30, originalPrice: 201, ml: "cough syrup 100 ml "),
    Pruduct(imageName: "12", name: "Teramicin", description: "fever-reducing medicine that helps get rid of high fever a fever-reducing medicine that helps get rid of high fever a fever-reducing medicine that helps get rid of high fever.. ", price: 10, originalPrice: 1, ml: "cough syrup 100 ml ")
]




