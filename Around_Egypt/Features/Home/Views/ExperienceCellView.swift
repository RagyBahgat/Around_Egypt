//
//  ExperienceCellView.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 17/11/2025.
//

import SwiftUI
import Kingfisher

struct ExperienceCellView: View {
    
    var experience: Experience = Experience()
    var isSearching: Bool = false
    var eperiencePressed: (() -> Void)?
    var likePressed: (() -> Void)?
    
    var body: some View {
        VStack {
            ZStack {
                KFImage(URL(string: experience.coverPhoto ?? ""))
                    .resizable()
                    .placeholder {
                        ProgressView()
                    }
                
                if isSearching {
                    LinearGradient(
                        gradient: Gradient(colors: [Color.black.opacity(1), Color.black.opacity(0), Color.black.opacity(0), Color.black.opacity(0), Color.black.opacity(0)]),
                        startPoint: .bottom,
                        endPoint: .top
                    )
                }
                
                Image("360")
                    .resizable()
                    .frame(width: 37,height: 37)
                
                VStack {
                    HStack {
                        if experience.recommended == 1 {
                            ZStack{
                                Color.black.opacity(0.4975)
                                HStack(spacing: 4.5) {
                                    Image(systemName: "star.fill")
                                        .resizable()
                                        .frame(width: 9.12, height: 9.11)
                                        .foregroundStyle(Color.appOrange)
                                    
                                    Text("RECOMMENDED")
                                        .font(.gothamBold(size: 10))
                                        .foregroundStyle(Color.white)
                                }
                                .padding(.vertical, 3.5)
                                .padding(.horizontal, 6.5)
                            }
                            .fixedSize()
                            .clipShape(RoundedRectangle(cornerRadius: 17.5 / 2))
                        }
                        
                        Spacer()
                        
                        Image(systemName: "info.circle")
                            .resizable()
                            .frame(width: 20, height: 20)
                            .foregroundStyle(Color.white)
                    }
                    .padding(7)
                    
                    Spacer()
                    
                    HStack(spacing: 9.5) {
                        Image(systemName: "eye.fill")
                            .resizable()
                            .frame(width: 14.67, height: 10)
                            .foregroundStyle(Color.white)
                        
                        Text("\(experience.reviewsNumber ?? 0)")
                            .font(.gothamMedium(size: 14))
                            .foregroundStyle(Color.white)
                        
                        Spacer()
                        
                        Image("pictures")
                            .resizable()
                            .frame(width: 20.87, height: 16.13)
                    }
                    .padding(7)
                }
                
            }
            .frame(height: 154)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .onTapGesture {
                eperiencePressed?()
            }
            
            HStack(spacing: 11) {
                Text(experience.title ?? "")
                    .font(.gothamBold(size: 14))
                
                Spacer()
                
                Text("\(experience.likesNumber ?? 0)")
                    .font(.gothamMedium(size: 14))
                
                Image(systemName: experience.isLiked ? "heart.fill" : "heart")
                    .resizable()
                    .frame(width: 20, height: 18)
                    .foregroundStyle(Color.appOrange)
                    .onTapGesture {
                        likePressed?()
                    }
            }
            .padding(.top, 5)
            .padding(.leading, 2)
            .padding(.trailing, 6)
        }
    }
}

#Preview {
    ExperienceCellView()
}
