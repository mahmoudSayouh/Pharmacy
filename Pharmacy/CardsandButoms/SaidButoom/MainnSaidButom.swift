
//
//  MainnSaidButom.swift
//  Pharmacy
//
//  Created by ماك on 20/08/2025.
//

import SwiftUI

struct MainnSaidButom: View {
    
    @EnvironmentObject var favoriteManager: FavoritManger
    @Environment(\.openURL) var openURL
    
    @AppStorage("isLoggedIn") var isLoggedIn: Bool = false
    
    @State private var showFavorites = false

    // عملت موديل ١
    struct MenuItem: Identifiable {
        let id = UUID()
        let icon: String
        let title: String
        let destination: AnyView
    }
    //  عملت ليست منه و عملت لكل واحده متفير الاكشن  و التيتل و الايكون ٢
    let menuItems: [MenuItem] = [
        MenuItem(icon: "circlebadge.2.fill", title: "My Points ",destination: AnyView(MyPoints()
            .navigationBarBackButtonHidden()
                                                          )),
        
        MenuItem(icon: "location", title: "My Address" ,destination: AnyView(AddressListView().navigationBarBackButtonHidden())) ,
        
        MenuItem(icon: "heart.fill", title:  "Favorites" ,destination: AnyView(Favorit( isPresented1: .constant(true )) .navigationBarBackButtonHidden())),
             
        MenuItem(icon: "bag", title:  "Orders",destination: AnyView(Orders().navigationBarBackButtonHidden()
                                                            )),
        
        MenuItem(icon: "network", title:  "Language",destination: AnyView(Language().navigationBarBackButtonHidden()
                                                             )),
        
        MenuItem(icon: "phone.fill", title:  "Contact Us" ,destination: AnyView(CuntactUs().navigationBarBackButtonHidden()
                                                            ))
    ]
    var body: some View {
        VStack {
          
               
            
            NavigationStack {
                HStack {
                
                }
                .frame(width:300, height: 70)
                .background(.green)
                ScrollView( showsIndicators: false){
                    VStack{
                        VStack (alignment: .center){
                            Text("Mohamed Abdo")
                                .fontWeight(.medium)
                                .font(.system(size: 23))
                            Text("Mohamed@gmail.com")
                                .font(.caption)
                            Divider()
                                .frame(width:260, height: 1)
                            
                        }// v
                        HStack {
                            Text("My Account")
                                .fontWeight(.medium)
                                .font(.system(size: 20))
                                .foregroundStyle(.green)
                            Spacer()
                        }
                        .padding()
                        // عملت forech  علشان مكتبش كتير و قلتله استدعي ال icon و  title و action
                        /// prefix دي علشان اعرض اول ٤ بس
                        ForEach(menuItems.prefix(4)) { item in
                            NavigationLink(destination: item.destination) {
                                EmptyView()
                               
                            }
                            .buttonStyle(MenuButtonStyle(icon1: item.icon, title1: item.title))
                            .environmentObject(FavoritManger())
                        }
                    

                     
                        HStack {
                            Text("Settings")
                                .fontWeight(.medium)
                                .font(.system(size: 20))
                                .foregroundStyle(.green)
                            Spacer()
                        }
                        .padding()
                        // suffixx علشان اعرض اخر عنصرين بس
                        ForEach(menuItems.suffix(2)){ item in
                              NavigationLink(destination: item.destination)
                            {
                                EmptyView()
                                      
                            }
                            .buttonStyle(MenuButtonStyle(icon1: item.icon, title1: item.title))
                            .environmentObject(FavoritManger())
                            
                        }
                        
                        HStack {
                            Text("Links")
                                .fontWeight(.medium)
                                .font(.system(size: 20))
                                .foregroundStyle(.green)
                            Spacer()
                        }
                        .padding()
                        Ulink(nmo: "About Us") {
                            print(" iii")
                        }
                        Ulink(nmo: "Terms and Conditions") {
                            print(" Poli")
                        }
                        Ulink(nmo: "Privacy Policy") {
                            print("show")
                        }
                        
                        Spacer()
                        
                        Divider()
                            .frame(width:260, height: 5)
                        
                        
                        VStack{
                            Text("Folow us ")
                                .fontWeight(.medium)
                                .font(.system(size: 20))
                                .foregroundStyle(.green)
                            HStack{
                                Button{
                                    if let url = URL(string: "https://www.facebook.com") {
                                        openURL(url)
                                    }
                                }label : {
                                    Image("20")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 25,height: 25)
                                        .cornerRadius(20)
                                    
                                }
                                Button{
                                    if let url = URL(string: "https://www.instgram.com") {
                                        openURL(url)
                                    }
                                }label : {
                                    Image("21")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 25,height: 25)
                                    
                                    
                                }
                                
                            }
                        }
                    }
                    .frame(width:300)
                    
                }
            }//Vstack
     
    }
        .padding(.horizontal)
        }
       
        
    }

#Preview {
    MainnSaidButom()
        .environmentObject(FavoritManger())
        .environmentObject(AddressManager())
}

struct MenuButtonStyle: ButtonStyle {
    var icon1: String
    var title1: String
    
    func makeBody(configuration: Configuration) -> some View {
        HStack {
            HStack {
                // الأيقونة
                Image(systemName: icon1)
                    .foregroundColor(.green)
                    .frame(width: 40 , height: 40)
                    .background(.gray.opacity(0.1))
                    .clipShape(Circle())
                // العنوان
                Text(title1)
                    .foregroundColor(.black)
                    .font(.system(size: 16, weight: .medium))
                
                Spacer()
                
                // السهم اللي على اليمين
                Image(systemName: "chevron.right")
                    .foregroundColor(.gray)
            }
            .padding()
            .background(Color.white)
            .cornerRadius(12)
            .shadow(color: Color.black.opacity(0.1),
                    radius: 4, x: 0, y: 4)
        }
    }
}


struct Ulink: View {
    var nmo: String = ""
    var zoti: () -> Void = {}
    var body: some View {
        Button(action:zoti ){
            HStack{
                Text(nmo)
                    .foregroundColor(.black)
                    .font(.system(size: 16, weight: .medium))
                Spacer()
                Image(systemName: "chevron.right")
                    .foregroundColor(.gray)
                
            }
            .padding()
            .background(Color.white)
            .cornerRadius(12)
            .shadow(color: Color.black.opacity(0.1),
                    radius: 4, x: 0, y: 4)
        }
    }
}

//  عملت كستم dsin
//struct Uniiii: View {
//
//    @State var TX: String = ""
//    @State var TX2: String = ""
//
//    var actionn: () -> Void
//
//    var body: some View {
//        Button(action: actionn){
//            HStack {
//                // الأيقونة
//                Image(systemName: TX)
//                    .foregroundColor(.green)
//                    .frame(width: 40 , height: 40)
//                    .background(.gray.opacity(0.1))
//                    .clipShape(Circle())
//                // العنوان
//                Text(TX2)
//                    .foregroundColor(.black)
//                    .font(.system(size: 16, weight: .medium))
//
//                Spacer()
//
//                // السهم اللي على اليمين
//                Image(systemName: "chevron.right")
//                    .foregroundColor(.gray)
//            }
//            .padding()
//            .background(Color.white)
//            .cornerRadius(12)
//            .shadow(color: Color.black.opacity(0.1),
//                    radius: 4, x: 0, y: 4)
//        }
//        .padding(.horizontal)
//    }
//}



