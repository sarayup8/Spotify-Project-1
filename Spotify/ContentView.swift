//
//  ContentView.swift
//  Spotify
//
//  Created by Sarayu Pesala on 2/22/26.
//

import SwiftUI

struct ContentView: View {
    @State private var progress: Double = 0
    
    var body: some View {
        ZStack{
            LinearGradient(gradient: Gradient(colors: [Color("LightBlue"),Color("DarkBlue")]), startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            
            VStack {
                HStack{
                    Image(systemName: "chevron.down").foregroundStyle(Color.white)
                    Spacer()
                    Text("Zara Larsson").foregroundStyle(Color.white).bold()
                    Spacer()
                    Image(systemName: "ellipsis").foregroundStyle(Color.white)
                }
                
                Spacer()
                Image("ZaraLarsson").resizable().frame(width: 350, height: 350).clipShape(RoundedRectangle(cornerRadius: 10)).padding(.vertical, 45)
                
                Spacer()
                HStack{
                    VStack (alignment: .leading){
                        Text("Ain't My Fault").foregroundStyle(Color.white).font(.system(size: 24, weight: .bold))
                        Text("Zara Larsson").foregroundStyle(Color.gray).bold()
                    }
                    Spacer()
                    Image(systemName: "plus.circle").resizable().frame(width: 30, height: 30).foregroundStyle(Color.white)
                }
                .padding()
                
                VStack{
                    Slider(value: $progress, in: 0...222)
                    HStack{
                        Text("0:00").foregroundStyle(Color.gray)
                        Spacer()
                        Text("-3:42").foregroundStyle(Color.gray)
                    }
                }
                .padding()
                
                HStack{
                    Image(systemName: "shuffle").resizable().frame(width: 30, height: 30).foregroundStyle(Color.green).padding(.horizontal)
                    Image(systemName: "backward.end.fill").resizable().frame(width: 25, height: 25).foregroundStyle(Color.white).padding(.horizontal)
                    Image(systemName: "pause.circle.fill").resizable().frame(width: 60, height: 60).foregroundStyle(Color.white).padding(.horizontal)
                    Image(systemName: "forward.end.fill").resizable().frame(width: 25, height: 25).foregroundStyle(Color.white).padding(.horizontal)
                    Image(systemName: "stopwatch").resizable().frame(width: 30, height: 30).foregroundStyle(Color.white).padding(.horizontal)
                }
                
                HStack{
                    Image(systemName: "tv.and.hifispeaker.fill").foregroundStyle(Color.white)
                    Spacer()
                    Image(systemName: "square.and.arrow.up").foregroundStyle(Color.white).padding(.horizontal)
                    Image(systemName: "list.bullet").foregroundStyle(Color.white)
                }
                .padding()
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
