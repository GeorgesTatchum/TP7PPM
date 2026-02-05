//
//  ContentView.swift
//  TP7PPM
//
//  Created by Georges Gaetan Tatchum Fotso on 05/02/2026.
//

import SwiftUI


struct ContentView: View {
    @State var nbJoue : String = "";
    @State var indication : String = "";
    @State var tentative : Int = 0;
    @State var nombreMystere : Int = Int.random(in: 1..<100);
    var body: some View {
        
        VStack {
            VStack {
                Text("Hello master CIM").font(.largeTitle).shadow(color: .black, radius: 10, x: 10, y: 10)
                Text("GeorgesT").font(.title)
            }.frame(maxWidth: .infinity, minHeight: 200).background(
                Color(.init(srgbRed: 0.9, green: 0.9, blue: 0.9, alpha: 1))
            )
            VStack(alignment: .center) {
                Text("Jeu nb Mystère again !").font(.title3).padding()
                Text("Nombre de tentative : \(tentative)").font(.title3)
                TextField("Template zone de saisie", text: $nbJoue).frame(maxWidth: 200).background(.white)
                Button("Jouer") {
                    guard let n = Int(nbJoue) else {
                        print("Saisie invalide, on arrête tout.")
                        return
                    }
                    tentative += 1
                    
                    if n > nombreMystere {
                        indication = tentative < 10 ? "Nombre trop grand" : "vous avez perdu"
                    } else if n < nombreMystere {
                        indication = tentative < 10 ? "Nombre trop petit" : "vous avez perdu"
                    } else {
                        indication = "C'est gagné"
                    }
                }.disabled(tentative == 10 )
                if (indication != "") {
                    Text("\(indication)").padding().background(.green)
                }
                if (indication == "C'est gagné" || tentative == 10) {
                    Button("ReJouer"){
                        indication = ""
                        tentative = 0
                    }
                }
                
            }.frame(minWidth: 100, maxWidth: .infinity, minHeight: 100, maxHeight: .infinity, alignment: .top)
                .background(Color(.init(srgbRed: 245, green: 0.9, blue: 0.9, alpha: 1)))
            
            
            
        }.background(Color.blue).ignoresSafeArea()
    }
}

#Preview {
    ContentView()
}
