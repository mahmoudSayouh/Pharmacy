//
//  MedesinDetils.swift
//  Pharmacy
//
//  Created by ماك on 30/05/2025.
//

import SwiftUI

struct MedesinDetils: View {
    var model: Pruduct
    @StateObject var cartmanger = CartManger()
    @State private var showCart = false
    
    @EnvironmentObject var carmanger: CartManger
    @EnvironmentObject var favoriteManager: FavoritManger
    
    @State var shoIn: Bool = false
    
    @State private var availablePoints = 16
    @State private var applyPoints = false
    
    var body: some View {
        NavigationStack {
            ZStack {   // ✅ غيّرت من VStack → ZStack
                VStack(spacing: 0) {
                    
                    // ✅ الهيدر العلوي
                    ZStack {
                        Rectangle()
                            .foregroundStyle(Color.green)
                        
                        
                        VStack(spacing: 12) {
                            Spacer().frame(height: 37)
                            HStack {
                                Spacer()
                                Button(action: {
                                    shoIn.toggle()
                                }) {
                                    Image(systemName: "line.3.horizontal")
                                        .foregroundColor(.white)
                                        .font(.system(size: 25, weight: .bold))
                                }
                                Spacer()
                                HStack {
                                    Spacer()
                                    Text("Ahmed Abdelaziz street")
                                        .font(.system(size: 20))
                                        .foregroundColor(.white)
                                    Image(systemName: "location.circle")
                                        .font(.system(size: 20))
                                        .foregroundColor(.white)
                                    Spacer()
                                }
                                Spacer()
                                ///  3lshan yro7 lil cart shoping
                                NavigationLink{
                                    cartView(model: products[1])
                                        .environmentObject(cartmanger)
                                        .navigationBarBackButtonHidden(true)
                                }label: {
                                    CartButom(numberOfProducts: cartmanger.total)
                                        .foregroundStyle(.white)
                                }
                                
                                Spacer()
                            }
                            .padding()
                            .overlay(
                                HStack {
                                    Spacer()
                                    Image(systemName: "chevron.left")
                                        .foregroundColor(.gray)
                                        .padding(.trailing, 12)
                                }
                            )
                            .cornerRadius(30)
                        }
                        
                    }
                    .frame(height: 150)
                    
                    // ✅ لغيت الـ List وحطيت ScrollView
                    ScrollView(.vertical, showsIndicators: false) {
                        VStack {
                            ZStack(alignment: .topTrailing) {
                                VStack(spacing: 16) {
                                    Image(model.imageName)
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 350, height: 250)
                                        .cornerRadius(20)
                                }
                                Button {
                                    favoriteManager.toggleFavorite(product: model)
                                } label: {
                                    Image(systemName: favoriteManager.isFavorite(product: model) ? "heart.fill" : "heart")
//                                    Image(systemName: favoriteManager.AddToFa(product: model) ? "heart.fill" : "heart")
//                                    Image(systemName: "heart")
                                }
                            }
                            
                            VStack {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 15)
                                        .fill(Color.gray)
                                        .opacity(0.2)
                                    
                                    VStack {
                                        HStack {
                                            Spacer()
                                            Text("\(model.name)")
                                                .font(.system(size: 13, weight: .bold))
                                            
                                            Spacer()
                                            Text(" cough syrup")
                                                .font(.system(size: 11))
                                            Spacer()
                                            Text(" Islam Pharmacy")
                                                .foregroundStyle(.orange)
                                                .font(.system(size: 13, weight: .bold))
                                            Spacer()
                                        }
                                        Spacer()
                                        Text("\(model.description)")
                                            .font(.system(size: 12))
                                            .lineLimit(3)
                                    }
                                    .padding()
                                }
                            }
                            .frame(width: 370, height: 100)
                            
                            ZStack {
                                RoundedRectangle(cornerRadius: 15)
                                    .fill(Color.gray)
                                    .opacity(0.2)
                                
                                HStack {
                                    VStack {
                                        Text("Price:")
                                            .font(.system(size: 15, weight: .bold))
                                        Text("\(model.name) ")
                                            .font(.system(size: 11))
                                    }
                                    Spacer()
                                    Text("\(model.price) El ")
                                        .font(.system(size: 13, weight: .bold))
                                        .foregroundStyle(.white)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 6)
                                        .background(Color.black)
                                        .clipShape(Capsule())
                                        .frame(width: 100, height: 30)
                                }
                                .padding()
                            }
                            .frame(width: 370, height: 70)
                            
                            HStack {
                                steprplus()
                                Spacer()
                                Button {
                                    showCart.toggle()
                                } label: {
                                    Image(systemName: "cart")
                                    Text("Add to Cart")
                                }
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(.white)
                                .padding()
                                .background(Color.green)
                                .cornerRadius(10)
                            }
                            .padding()
                            
                            Text("Similar Products")
                                .font(.system(size: 16, weight: .bold))
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.leading)
                            
                            HStack {
                                ForEach(products.prefix(2)) { products in
                                    MainProducts(model: products)
                                }.padding()
                            }
                        }
                        .disabled(showCart)
                    }
                }
                
                // ✅ خليت الـ Shadooo في آخر طبقة
                Shadooo(isShoww: $shoIn)
                    .zIndex(1)
                
                
            }
            .ignoresSafeArea()
        }
        }
    
       
    }



#Preview {
    MedesinDetils(model: products[1])
        .environmentObject(CartManger())
        .environmentObject(FavoritManger())
}


/// Steper
struct steprplus: View {
    @State var quantity: Int = 0
    @State var sizewid: Int = 30
    @State var sizehi: Int = 30
    
    var body: some View {
        HStack(spacing: 0) {
            Button(action: {
                if quantity > 1 {
                    quantity -= 1
                }
            }) {
                Image(systemName: "minus")
                    .foregroundColor(.white)
                    .frame(width: CGFloat(sizewid), height: CGFloat(sizehi))
                    .background(Color.green)
                    .cornerRadius(5)
            }
            
            Text("\(quantity)")
                .font(.title2)
                .frame(width: 40)
            
            Button(action: {
                quantity += 1
            }) {
                Image(systemName: "plus")
                    .foregroundColor(.white)
                    .frame(width: CGFloat(sizewid), height: CGFloat(sizehi))
                    .background(Color.green)
                    .cornerRadius(5)
            }
        }
        .padding()
    }
}
