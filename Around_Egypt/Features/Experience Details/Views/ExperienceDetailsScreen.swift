//
//  ExperienceDetailsScreen.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 18/11/2025.
//

import SwiftUI
import Kingfisher

struct ExperienceDetailsScreen: View {
    @StateObject var viewModel: ExperienceScreenViewModel
    
    init(experienceId: String) {
        _viewModel = StateObject(wrappedValue: DependencyContainer.shared.makeExperienceScreenViewModel(experienceId: experienceId))
    }
    
    var body: some View {
        VStack(alignment: .leading,spacing: 0) {
            ZStack{
                KFImage(URL(string: viewModel.experience?.coverPhoto ?? ""))
                    .resizable()
                    .placeholder {
                        ProgressView()
                    }
                
                LinearGradient(
                    gradient: Gradient(colors: [Color.black.opacity(1), Color.black.opacity(0), Color.black.opacity(0), Color.black.opacity(0), Color.black.opacity(0)]),
                    startPoint: .bottom,
                    endPoint: .top
                )
                
                VStack {
                    Spacer()
                    
                    HStack(spacing: 9.5) {
                        Image(systemName: "eye.fill")
                            .resizable()
                            .frame(width: 14.67, height: 10)
                            .foregroundStyle(Color.white)
                        
                        Text("\(viewModel.experience?.viewsNumber ?? 0) views")
                            .font(.gothamMedium(size: 14))
                            .foregroundStyle(Color.white)
                        
                        Spacer()
                        
                        Image("pictures")
                            .resizable()
                            .frame(width: 20.87, height: 16.13)
                    }
                    .padding(18)
                }
                
                Button {
                    
                } label: {
                    ZStack {
                        Text("EXPLORE NOW")
                            .font(.gothamBold(size: 14))
                            .foregroundStyle(Color.appOrange)
                    }
                    .frame(width: 152, height: 46)
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 7))
                }
                
                

            }
            .frame(height: 285)
            .frame(maxWidth: .infinity)
            
            HStack(spacing: 11) {
                Text(viewModel.experience?.title ?? "")
                    .font(.gothamBold(size: 16))
                
                Spacer()
                
                Image("share")
                    .resizable()
                    .frame(width: 20, height: 18)
                    .foregroundStyle(Color.appOrange)
                
                Image(systemName: (viewModel.experience?.isLiked ?? false) ? "heart.fill" : "heart")
                    .resizable()
                    .frame(width: 20, height: 18)
                    .foregroundStyle(Color.appOrange)
                    .onTapGesture {
                        Task {
                            await viewModel.likeExperience()
                        }
                    }
                
                Text("\(viewModel.experience?.likesNumber ?? 0)")
                    .font(.gothamMedium(size: 14))
            }
            .padding(.top, 15)
            .padding(.leading, 18)
            .padding(.trailing, 15)
            .padding(.bottom, 7)
            
            Text("\(viewModel.experience?.city?.name ?? ""), Egypt.")
                .font(.gothamMedium(size: 16))
                .foregroundStyle(Color(hex: "#555555"))
                .padding(.horizontal, 18)
            
            Divider()
                .padding(.top, 22.5)
                .padding(.leading, 16.5)
                .padding(.trailing, 17.5)
            
            Text("Description")
                .font(.gothamBold(size: 22))
                .padding(.top, 23.5)
                .padding(.leading, 17)
            
            ScrollView {
                Text(viewModel.experience?.description ?? "")
                    .font(.gothamMedium(size: 14))
                    .padding(.top, 7)
                    .padding(.horizontal, 18)
            }
            
            Spacer()
        }
        .ignoresSafeArea(.all)
        .alert(viewModel.errorMessage ?? "", isPresented: $viewModel.showErrorMessage) {
            Button("OK", role: .cancel) { }
        }
        .task {
            await viewModel.fetchExperience()
        }
        
    }
}

#Preview {
    ExperienceDetailsScreen(experienceId: "7f209d18-36a1-44d5-a0ed-b7eddfad48d6")
}
