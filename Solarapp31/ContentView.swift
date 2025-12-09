//
//  ContentView.swift
//  Solarapp31
//
//  Created by USER922-31 on 29/11/2568 BE.
//

import SwiftUI

struct ContentView: View {
    
    @State var isCheck:Bool = false
    
    var body: some View {
        ZStack{
            Image("bg")
                .resizable()
                .ignoresSafeArea()
            Image("m1")
                .resizable()
                .scaledToFit()
                .frame(width: 150)
                .position(x:100, y:50)
            Image("m2")
                .resizable()
                .scaledToFit()
                .frame(width: 150)
                .position(x:300, y:50)
            Image("m3")
                .resizable()
                .scaledToFit()
                .frame(width: 150)
                .position(x:100, y:250)
            Image("m9")
                .resizable()
                .scaledToFit()
                .frame(width: 150)
                .position(x:300, y:250)
            Image("m5")
                .resizable()
                .scaledToFit()
                .frame(width: 150)
                .position(x:100, y:450)
            Image("m6")
                .resizable()
                .scaledToFit()
                .frame(width: 150)
                .position(x:300, y:450)
            VStack{
                Spacer()
                VStack {
                    Text("Hello!")
                        .font(.largeTitle)
                        .bold()
                    Text("Welcome to galaxy app!")
                        .font(.title)
                    Button(action: {
                        isCheck.toggle()
                    }, label: {
                        Text("Start")
                    })
                    .padding()
                    .background(.purple)
                    .foregroundStyle(.white)
                    .cornerRadius(80)
                }.frame(maxWidth: .infinity)
                    .padding()
                    .background(.white)
                    .cornerRadius(12)
            }
            .padding()
            .fullScreenCover(isPresented: $isCheck, content: {StarList()})
        }
    }
}

#Preview {
    ContentView()
}
