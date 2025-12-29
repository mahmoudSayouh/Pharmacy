//
//  FavoritManger.swift
//  Pharmacy
//
//  Created by ماك on 25/08/2025.
//

import Foundation
import SwiftUI

class FavoritManger: ObservableObject {
    @Published var favorites: [Pruduct] = []
    
    func toggleFavorite(product: Pruduct) {
        if favorites.contains(where: { $0.id == product.id }) {
            // لو موجود يتشال
            favorites.removeAll { $0.id == product.id }
        } else {
            // لو مش موجود يتضاف
            favorites.append(product)
        }
    }
    
    func isFavorite(product: Pruduct) -> Bool {
        return favorites.contains(where: { $0.id == product.id })
    }
}

