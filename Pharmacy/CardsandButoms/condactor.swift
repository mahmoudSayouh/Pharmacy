import SwiftUI
 

// مهم جدا علشان اعمل كونداكتور لنفسي
// محتاج يتذاكر


struct CustomIndicatorView: View {
    var total: Int          // ← عدد النقاط
    var currentIndex: Int   // ← المؤشر الحالي

    var body: some View {
        HStack(spacing: 8) {
            ForEach(0..<total, id: \.self) { index in
                Circle()
                    .fill(currentIndex == index ? Color.green : Color.gray.opacity(0.4))
                    .frame(width: currentIndex == index ? 12 : 8,
                           height: currentIndex == index ? 12 : 8)
            }
        }
    }
}

#Preview {
    
}
