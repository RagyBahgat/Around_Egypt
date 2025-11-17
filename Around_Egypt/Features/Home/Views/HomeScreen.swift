//
//  HomeScreen.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 17/11/2025.
//

import SwiftUI

struct HomeScreen: View {
    
    @StateObject var viewModel: HomeScreenViewModel
    
    init() {
        _viewModel = StateObject(wrappedValue: HomeScreenViewModel())
    }
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack(spacing: 15) {
                Image("menu")
                    .padding(.leading, 17)
                
                SearchTextField(searchText: $viewModel.searchQuery, onSearch: {
                    
                })
                
                Image("filter")
                    .padding(.trailing, 17)
            }
        }
    }
}

#Preview {
    HomeScreen()
}
