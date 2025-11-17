//
//  ExperienceCellView.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 17/11/2025.
//

import SwiftUI

struct ExperienceCellView: View {
    var body: some View {
        VStack {
            ZStack {
                Image("noba")
                    .resizable()
                
                Image("360")
                    .resizable()
                    .frame(width: 37,height: 37)
                
                VStack {
                    HStack {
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
                        
                        Text("120")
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
            
            HStack(spacing: 11) {
                Text("Aswan")
                    .font(.gothamBold(size: 14))
                
                Spacer()
                
                Text("150")
                    .font(.gothamMedium(size: 14))
                
                Image(systemName:"heart")
                    .resizable()
                    .frame(width: 20, height: 18)
                    .foregroundStyle(Color.appOrange)
                    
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
