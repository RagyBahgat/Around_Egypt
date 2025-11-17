//
//  SearchTextFieldView.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 17/11/2025.
//

//
//  SearchTextField.swift
//  Around_Egypt_Test
//
//  Created by Ragy Bahgat on 17/11/2025.
//

import SwiftUI

struct SearchTextField: View {
    
    @Binding var searchText: String
    var onSearch: (() -> Void)?
    
    var body: some View {
        ZStack {
            HStack(spacing: 4) {
                Image("search")
                    .frame(width: 14, height: 14)
                
                TextField("Try \"Luxor\"", text: $searchText)
                    .font(.gothamRegular(size: 16))
                    .frame(maxWidth: .infinity)
                    .submitLabel(.search)
                    .onSubmit {
                        onSearch?()
                    }
                    .accessibilityIdentifier("searchTextField")
            }
            .padding(.horizontal, 14)
        }
        .frame(maxWidth: .infinity, maxHeight: 36)
        .background(Color.init(hex: "#8E8E93").opacity(0.12))
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}

#Preview {
    SearchTextField(searchText: .constant(""))
}
