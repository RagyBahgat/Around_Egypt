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
        _viewModel = StateObject(wrappedValue: DependencyContainer.shared.makeHomeViewModel())
    }
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack(spacing: 15) {
                Image("menu")
                    .padding(.leading, 17)
                
                SearchTextField(searchText: $viewModel.searchQuery, onSearch: {
                    Task {
                        await viewModel.searchPressed()
                    }
                })
                
                Image("filter")
                    .padding(.trailing, 17)
            }
            
            ScrollView{
                if !viewModel.isSearching {
                    VStack(alignment: .leading) {
                        Text("Welcome!")
                            .font(.gothamRounderBold(size: 22))
                        
                        Text("Now you can explore any experience in 360 degrees and get all the details about it all in one place.")
                            .font(.gothamMedium(size: 14))
                        
                        Text("Recommended Experiences")
                            .font(.gothamBold(size: 22))
                            .padding(.top, 31)
                    }
                    .padding(.top, 22)
                    .padding(.horizontal, 19)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            ForEach(viewModel.recommendedExperiences, id: \.id) { experience in
                                ExperienceCellView(experience: experience, eperiencePressed: {
                                    viewModel.showExperienceDetails(experienceId: experience.id ?? "")
                                },likePressed: {
                                    Task {
                                        await viewModel.likeExperience(experienceId: experience.id ?? "")
                                    }
                                })
                                    .frame(width: UIScreen.main.bounds.width - 38)
                                    .accessibilityIdentifier("recommendedExperienceCell")
                            }
                        }
                        .padding(.horizontal, 19)
                    }
                    .padding(.top, 13)
                    .accessibilityIdentifier("recommendedScrollView")
                }
                VStack(alignment: .leading){
                    if !viewModel.isSearching {
                        Text("Most Recent")
                            .font(.gothamBold(size: 22))
                    }
                    
                    ForEach(viewModel.isSearching ? viewModel.searchResults : viewModel.recentExperiences, id: \.id) { experience in
                        ExperienceCellView(experience: experience, eperiencePressed: {
                            viewModel.showExperienceDetails(experienceId: experience.id ?? "")
                        },likePressed: {
                            Task {
                                await viewModel.likeExperience(experienceId: experience.id ?? "")
                            }
                        })
                    }
                    .padding(.top, 13)
                }
                .padding(.top, 34)
                .padding(.leading, 21)
                .padding(.trailing, 15)
                .accessibilityIdentifier("recentScrollView")
            }
        }
        .task {
            await viewModel.fetchData()
        }
        .sheet(isPresented: $viewModel.showExperienceDetails) {
            ExperienceDetailsScreen(experienceId: viewModel.selectedExperienceId ?? "")
                .accessibilityIdentifier("experienceDetailsScreen")
        }
        .alert(viewModel.errorMessage ?? "", isPresented: $viewModel.showErrorMessage) {
            Button("OK", role: .cancel) { }
        }
    }
}

#Preview {
    HomeScreen()
}
