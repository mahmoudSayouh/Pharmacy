import SwiftUI

// MARK: - Model
struct Address: Identifiable, Equatable {
    let id = UUID()
    var name: String
    var details: String
    var phone: String
}

// MARK: - Manager
class AddressManager: ObservableObject {
    @Published var addresses: [Address] = []
    @Published var selectedAddress: Address? = nil
}

// MARK: - Address List
struct AddressListView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var manager: AddressManager
    @State private var showAddForm = false
    
    var body: some View {
       
        VStack {
            HStack {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left") // chevron أحسن شكلاً
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundStyle(.white)
                        .padding(.leading, 12) // padding داخلي
                        .padding(.vertical, 8)
                }
                
                Spacer()
                
                Text(" Add Address")
                    .foregroundStyle(.white)
                    .font(.title2)
                    .fontWeight(.semibold)
                
                Spacer()
                
                // علشان النص يكون في النص بالظبط
                Spacer()
                    .frame(width: 40)
            }
            .frame(maxWidth: .infinity, maxHeight: 90, alignment: .center)
            .background(.green)
            // زرار إضافة عنوان جديد
            Button(action: { showAddForm = true }) {
                HStack {
                    Image(systemName: "plus.circle")

                    Text("Add new address")
                    Spacer()
                }
                .foregroundStyle(.green)
                .padding()
                .background(Color.green.opacity(0.1))
                .cornerRadius(8)
            }
            .padding()
            .sheet(isPresented: $showAddForm) {
                AddAddressForm()
                    .environmentObject(manager)
            }
            
            // لو مفيش عناوين
            if manager.addresses.isEmpty {
                Spacer()
                Text("No Address")
                    .foregroundColor(.gray)
                
                Spacer()
            } else {
                // قائمة العناوين
                List(manager.addresses) { address in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(address.name).font(.headline)
                            Text(address.details)
                                .font(.subheadline)
                                .foregroundColor(.gray)
                            Text(address.phone)
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        Spacer()
                        if manager.selectedAddress == address {
                            Image(systemName: "checkmark.square.fill")
                                .foregroundColor(.green)
                        } else {
                            Image(systemName: "square")
                                .foregroundColor(.gray)
                        }
                    }
                    .contentShape(Rectangle())
                    .onTapGesture {
                        manager.selectedAddress = (manager.selectedAddress == address) ? nil : address
                    }
                }
            }
            
            // أزرار Add / Delete
            if let selected = manager.selectedAddress {
                HStack {
                    Button("Add") {
                        print("Added: \(selected.name)")
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green.opacity(0.2))
                    .cornerRadius(8)
                    
                    Button("Delete") {
                        manager.addresses.removeAll { $0 == selected }
                        manager.selectedAddress = nil
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.red.opacity(0.2))
                    .cornerRadius(8)
                }
                .padding()
            }
        }
      
    }
}

// MARK: - Add Address Form
struct AddAddressForm: View {
    @EnvironmentObject var manager: AddressManager
    @Environment(\.presentationMode) var presentationMode
    
    @State private var name = ""
    @State private var area = ""
    @State private var street = ""
    @State private var building = ""
    @State private var apartment = ""
    @State private var phone = ""
    
    var body: some View {
        Form {
            TextField("Address Name", text: $name)
            TextField("Area", text: $area)
            TextField("Street Name", text: $street)
            TextField("Building No.", text: $building)
            TextField("Apartment No.", text: $apartment)
            TextField("Phone", text: $phone)
            
            Button("Save") {
                let newAddress = Address(
                    name: name,
                    details: "\(street), \(area), Building \(building), Apt \(apartment)",
                    phone: phone
                )
                manager.addresses.append(newAddress)
                presentationMode.wrappedValue.dismiss()
            }
        }
        .navigationTitle("Add Address")
    }
}

// MARK: - App Entry Point
//struct ContentView: View {
//    @StateObject var manager = AddressManager()
//    
//    var body: some View {
//        NavigationView {
//            AddressListView()
//                .environmentObject(manager)
//        }
//    }
//}

// MARK: - Previews
struct AddressListView_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            // الحالة الأولى: مفيش عناوين
            NavigationView {
                AddressListView()
                    .environmentObject(AddressManager())
            }
            .previewDisplayName("No Address")

            // الحالة الثانية: في عناوين
            NavigationView {
                let manager = AddressManager()
                manager.addresses = [
                    Address(name: "Home", details: "w3-092, 9th Floor, wellington Estate, Near DLF Phase 5 club, Opposite ...", phone: "+91 955 523 8994"),
                    Address(name: "Office", details: "w3-092, 9th Floor, wellington Estate, Near DLF Phase 5 club, Opposite ...", phone: "+91 955 523 8994"),
                    Address(name: "Other Location", details: "w3-092, 9th Floor, wellington Estate, Near DLF Phase 5 club, Opposite ...", phone: "+91 955 523 8994")
                ]
                return AddressListView()
                    .environmentObject(manager)
            }
            .previewDisplayName("With Addresses")

            // الحالة الثالثة: عنوان متعلم عليه
            NavigationView {
                let manager = AddressManager()
                let address = Address(name: "Home", details: "w3-092, 9th Floor, wellington Estate, Near DLF Phase 5 club, Opposite ...", phone: "+91 955 523 8994")
                manager.addresses = [address]
                manager.selectedAddress = address
                return AddressListView()
                    .environmentObject(manager)
            }
            .previewDisplayName("Selected Address")

            // الحالة الرابعة: فورم الإضافة
            NavigationView {
                AddAddressForm()
                    .environmentObject(AddressManager())
            }
            .previewDisplayName("Add Form")
        }
    }
}
