//
//  login2.swift
//  Pharmacy
//
//  Created by ماك on 11/04/2025.
//

import SwiftUI

struct login2: View {
    // علشان الباص
    @AppStorage("isLoggedIn") var isLoggedIn: Bool = false
    @Binding var Indexx: Int
    //
    
    @State private var username: String = ""
    @State private var email: String = ""
    @State var number: String = ""
    @State private var rongusername: Bool = false
    @State private var rongemaile: Bool = false
    @State private var rongnumber: Bool = false
    @State private var agree: Bool = false
    @State private var shouldNavigateToHome: Bool = false
    
    //
    private let ShorEmail = "Mohamed@gmail.com"
    private let shorePassword = "11111111"
    private let shorePhone = "01012345678"
    
    
    // باكد علي صيغة ال emile الرسميه ثابت
    var EmaileValed: Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        return NSPredicate(format: "SELF MATCHES %@", emailRegex).evaluate(with: email)
    }
    
    // ارقام بس و مش اقل من ١٠ و مش اكتر من ١٢
    var NumperValed: Bool {
        let phoneRegex = "^[0-9]{10,12}$"
        return NSPredicate(format: "SELF MATCHES %@", phoneRegex).evaluate(with: number)
    }
    
    // علشان الاسم يبقي حروف بس
    var UserNameValed: Bool {
        return username.count >= 2
    }
    
    var FormVallid: Bool {
        return EmaileValed && NumperValed && UserNameValed && agree
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 10) {
                Image("4")
                    .resizable()
                    .scaledToFit()
                    .padding()
                
                TextField("usern ", text: $username)
                    .textFieldStyle(Textsstyle(smpol1: "person"))
                    .overlay(RoundedRectangle(cornerRadius: 10)
                        .stroke(rongusername ? Color.red : Color.clear, lineWidth: 2))
                
                TextField("email", text: $email)
                    .textFieldStyle(Textsstyle(smpol1: "envelope"))
                    .overlay(RoundedRectangle(cornerRadius: 10)
                        .stroke(rongemaile ? Color.red : Color.clear, lineWidth: 2))
                
                TextField("number", text: $number)
                    .textFieldStyle(Textsstyle(smpol1: "iphone"))
                    .keyboardType(.numberPad)
                    .overlay(RoundedRectangle(cornerRadius: 20)
                        .stroke(rongnumber ? Color.red : Color.clear, lineWidth: 2))
                
                HStack {
                    Toggle(isOn: $agree) {
                        Text("I agree with Privacy & Policy")
                            .foregroundStyle(.green)
                    }
                    .toggleStyle(Togglestyl1())
                    .padding()
                    Spacer()
                }
                
                Button {
                    rongemaile = !EmaileValed
                    rongnumber = !NumperValed
                    rongusername = !UserNameValed
                    
                    if FormVallid {
                        shouldNavigateToHome = true
                        isLoggedIn = true
                    }
                } label: {
                    Text("Register")
                        .font(.title)
                        .bold()
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.green)
                        .cornerRadius(20)
                }
            }
            .padding()
            .navigationDestination(isPresented: $shouldNavigateToHome) {
                Tapabar(model: products[1])
                    .environmentObject(CartManger())
                    .navigationBarBackButtonHidden()
                    .toolbarBackground(.hidden, for: .navigationBar)
            }
            
            HStack {
                Spacer()
                Text("Already have an account?")
                    .font(.callout)
                
                Button {
                    withAnimation {
                        Indexx = 3
                    }
                } label: {
                    Text("Login")
                        .foregroundColor(.green)
                        .font(.title3)
                        .fontWeight(.bold)
                }
                Spacer()
            }
            .padding()
            
            Spacer()
        }
    }
}

// كتبته مره واحده بدل ما اكتبه اكتر من مره  عملت custom tixt style
struct Textsstyle: TextFieldStyle {
    @State var smpol1: String = ""
    func _body(configuration: TextField<Self._Label>) -> some View {
        configuration
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(Color.gray.opacity(0.1))
            .overlay(
                HStack {
                    Spacer()
                    Image(systemName: smpol1)
                        .foregroundColor(.gray)
                        .padding(.trailing, 12)
                }
            )
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.gray, lineWidth: 0.5)
            )
            .cornerRadius(20)
    }
}

struct Togglestyl1: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        Button {
            configuration.isOn.toggle()
        } label: {
            Image(systemName: configuration.isOn ? "checkmark.square.fill" : "square")
                .foregroundStyle(configuration.isOn ? .green : .gray)
            configuration.label
        }
        // علشان افصل الزرار عن الكلام ميتاثرش بيه
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    @Previewable @State var indexx = 0
    return login2(Indexx: $indexx)
}
