import SwiftUI

struct Home: View {
    @EnvironmentObject var cartmanger: CartManger
    
    @State var Serch: String = ""
    @State private var currentIndex = 0
    @State private var path = NavigationPath()
    @State var shoIn: Bool = false
    var model: Pruduct
    var body: some View {
        NavigationStack(path: $path) {
            ZStack {
                ZStack {
                    VStack(spacing: 0) {
                        // ✅ الهيدر الأخضر
                        VStack(spacing: 10) {
                            HStack {
                                
                                Button(action: {
                                    shoIn.toggle()
                                }) {
                                    Image(systemName: "line.3.horizontal")
                                        .foregroundColor(.white)
                                        .font(.system(size: 22, weight: .bold))
                                }
                                
                                Spacer()
                                
                                HStack(spacing: 4) {
                                    Text("Ahmed Abdelaziz street")
                                        .font(.system(size: 16))
                                        .foregroundColor(.white)
                                    Image(systemName: "location.circle")
                                        .foregroundColor(.white)
                                        .font(.system(size: 18))
                                }
                                
                                Spacer()
                                
                                NavigationLink {
                                    cartView(model: products[1])
                                        .environmentObject(cartmanger)
                                        .navigationBarBackButtonHidden(true)
                                } label: {
                                    CartButom(numberOfProducts: cartmanger.products.count)
                                        .foregroundStyle(.white)
                                }
                            }
                            .padding(.horizontal)
                            
                            TextField("Search", text: $Serch)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 10)
                                .background(Color.white)
                                .overlay(
                                    HStack {
                                        Spacer()
                                        Image(systemName: "magnifyingglass")
                                            .foregroundColor(.gray)
                                            .padding(.trailing, 12)
                                    }
                                )
                                .cornerRadius(25)
                                .frame(height: 40)
                                .padding(.horizontal)
                                .padding(.bottom, 10)
                        }
                        .padding(.top, 4)
                        .padding(.bottom, 10)
                        .background(Color.green)
                        
                        // ✅ باقي المحتوى
                        ScrollView(.vertical, showsIndicators: false) {
                            VStack(spacing: 20) {
                                TabView(selection: $currentIndex) {
                                    ForEach(0..<3) { index in
                                        Image("5")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: UIScreen.main.bounds.width * 0.9, height: 150)
                                            .tag(index)
                                        
                                    }
                                    
                                }
                                .frame(height: 150)
                                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                                
                                CustomIndicatorView(total: 3, currentIndex: currentIndex)
                                
                                SectionHeader(title: "Categories")
                                
                                HStack {
                                    ForEach(Catigories) { item in
                                        Bt1(im: item.image, txt: item.texxt) {
                                            path.append(item.type)
                                        }
                                    }
                                }
                                
                                SectionHeader(title: "New Products")
                                
                                HStack {
                                    ForEach(products.prefix(2)) { product in
                                        MainProducts(model: product)
                                    }
                                }
                            }
                            .padding(.vertical)
                        }
                        .navigationDestination(for: CategoryType.self) { type in
                            switch type {
                            case .medicines:
                                Medesin(model: products[0])
                            case .vitamins, .cosmetics:
                                Testeees()
                            }
                            
                        }
                    }
                    
                    // ✅ زر واتساب العائم
                    VStack {
                        Spacer()
                        HStack {
                            Spacer()
                            Button {
                                // Add your action here
                            } label: {
                                Image("10")
                                    .resizable()
                                    .scaledToFit()
                                    .background(Color(.systemBackground))
                                    .cornerRadius(30)
                                    .shadow(radius: 5)
                                    .frame(width: 65, height: 65)
                            }
                        }
                        .padding(.horizontal)
                        .padding(.bottom)
                    }
                }
                Shadooo(isShoww: $shoIn)
//            }
//            .frame(maxHeight: geo.size.height)
//            .background(Color.red)
        }
        }
        .navigationBarBackButtonHidden()
    }
}

        
        
        #Preview {
            Home( model: products[1] )
                .environmentObject(CartManger())
                .environmentObject(FavoritManger())
        }
        // عملت اكستراكت فيو لل ٣زراير بدل ما اكتب الكود ٣ مرات و عملت فولدر تاني للموديل و الفود لوب  اسمه catigory
    struct Bt1: View {
        var im: String
        var txt: String
        var action: () -> Void // ✅ تم الإضافة: لتمرير الإجراء من الخارج

        var body: some View {
            Button(action: action) { // ✅ تم التعديل
                VStack {
                    Image(im)
                        .resizable()
                        .scaledToFit()
                        .frame(width: UIScreen.main.bounds.width * 0.30, height: 100)
                    Text(txt)
                        .font(.caption)
                        .foregroundStyle(.black)
                }
            }
        }
    }
        
        struct SectionHeader: View {
            var title: String
            var body: some View {
                HStack {
                    Text(title)
                        .font(.callout)
                        .bold()
                    Spacer()
                    Button {
                        withAnimation{
                        }
                    } label: {
                        Text("View All")
                            .foregroundStyle(.green)
                        Image(systemName: "chevron.compact.forward")
                            .foregroundStyle(.green)
                    }
                }
                .padding(.horizontal)
            }
        }


