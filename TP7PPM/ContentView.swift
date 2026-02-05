//
//  ContentView.swift
//  TP7PPM
//
//  Created by Georges Gaetan Tatchum Fotso on 05/02/2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            VStack {
                Text("Hello master BI&A").font(.largeTitle).shadow(color: .black, radius: 10, x: 10, y: 10)
                Text("GeorgesT").font(.title)
            }.frame(maxWidth: .infinity, minHeight: 200).background(
                Color(.init(srgbRed: 0.9, green: 0.9, blue: 0.9, alpha: 1))
            )
            VStack(alignment: .center) {
                Text("Jeu nb Mystère again !").font(.title3).padding()
                Text("Nombre de tentative").font(.title3)
                TextField("Template zone de saisie", text: /*@START_MENU_TOKEN@*//*@PLACEHOLDER=Value@*/.constant("")/*@END_MENU_TOKEN@*/).frame(maxWidth: 200).background(.white)
                Button("Jouer") { }
            }.frame(minWidth: 100, maxWidth: .infinity, minHeight: 100, maxHeight: .infinity, alignment: .top)
                .background(Color(.init(srgbRed: 245, green: 0.9, blue: 0.9, alpha: 1)))
            
        }.background(Color.blue).ignoresSafeArea()
    }
}

#Preview {
    ContentView()
}
