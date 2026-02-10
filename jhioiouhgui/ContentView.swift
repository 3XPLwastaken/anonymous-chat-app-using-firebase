//
//  ContentView.swift
//  jhioiouhgui
//
//  Created by DANIEL ARGHAVANI BADRABAD on 2/4/26.
//

import SwiftUI
import SwiftData

import FirebaseCore
import FirebaseDatabase

struct ContentView: View {
    var screenSize = UIScreen.main.bounds
    static var locationManager = LocationManager()
    static var ref = Database.database().reference()
    
    static var color = Color.green
    
    @State var msgText : String = ""
    @State var messages : [MessageData] = []
    
    
    var body: some View {
            ZStack {
            // topbar
            var topbarsizeloki = 130.0
            
            
            Rectangle()
                .frame(width: screenSize.width, height: topbarsizeloki)
                .position(x:screenSize.width/2, y:topbarsizeloki/2)
                .foregroundStyle(ContentView.color.mix(with: .white, by: 0.6))
            
            Image("repeated-square")
                .resizable(resizingMode: .tile)
                .frame(width: screenSize.width, height: topbarsizeloki)
                .position(x:screenSize.width/2, y:topbarsizeloki/2)
                .mask(
                    LinearGradient(
                        gradient: Gradient(stops: [
                            .init(color: .white.opacity(0), location: 0),
                            .init(color: .white, location: 0.2)
                        ]),
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                
            
            /*Text("proximity chat")
                .position(x:200, y:topbarsizeloki/1.4)
                .monospaced()
                .opacity(0.5)
                .fontWeight(.black)
                .font(.system(size: 20))*/
            
            //
            
            Rectangle()
                .frame(width: screenSize.width, height:5)
                .position(x: screenSize.width/2, y: topbarsizeloki + 2.5)
                .foregroundStyle(ContentView.color.opacity(0.3))
            
            // bottom bar
            
            ScrollView {
                VStack(spacing: 0) {
                    //Message()
                    //Message()
                    ForEach(messages, id: \.timeSinceEPOCH) { message in
                        Message(
                            messageData: message
                        )
                    }
                    
                    Button("test add") {
                        MessageData(message: "testing message 123")
                            .saveToFirestore()
                    }
                }
            }
            .contentMargins(0)
            .frame(width: screenSize.width)
            .padding(.top, topbarsizeloki + 5)
            .listRowSpacing(0) // i wanted to remove spacing but this shifted it all down and i liked it so its staying
            //.frame(minWidth:screenSize.width, maxHeight: .infinity, alignment: .top)
            .frame(minWidth:screenSize.width, maxHeight: screenSize.height - topbarsizeloki * 1/1.5, alignment: .top)
            .offset(y: -topbarsizeloki/(1.5 * 2))
            
            
            Rectangle()
                .frame(width: screenSize.width, height: topbarsizeloki/1.25)
                .position(x: screenSize.width/2, y: screenSize.height - topbarsizeloki/(1.25 * 1.75) + 10)
                .foregroundStyle(ContentView.color.mix(with: .gray, by: 0.2))

            Image("repeated-square")
                .resizable(resizingMode: .tile)
                .frame(width: screenSize.width, height: topbarsizeloki/1.25)
                .position(
                    x: screenSize.width / 2,
                    y: screenSize.height - topbarsizeloki/(1.25 * 1.75) + 10  // Same position as rectangle
                )
                .mask(
                    LinearGradient(
                        gradient: Gradient(stops: [
                            .init(color: .white.opacity(1), location: 0.8),
                            .init(color: .white.opacity(0.5), location: 1)
                        ]),
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
            
            Rectangle()
                .frame(width: screenSize.width, height:5)
                .position(x: screenSize.width/2, y: screenSize.height - topbarsizeloki/(1.25))
                .foregroundStyle(ContentView.color.opacity(0.3))
        
                .overlay {
                    TextField("Say hello!", text: $msgText)
                        //.background(.white)
                        .padding(.leading, 15)
                        .frame(
                            width: screenSize.width - 50 - 62.5,
                            height: 50
                        )
                        
                        .glassEffect(.clear.interactive().tint(.green.opacity(0.1)), in: .capsule)
                        
                        //.background(in: .capsule)
                        .position(x: screenSize.width/2 - 62.5/2, y: screenSize.height - topbarsizeloki/(1.25) + 50)
                    
                    Button {
                        // action
                        MessageData(
                            message: msgText
                        ).saveToFirestore()
                        
                        msgText = ""
                    } label: {
                        Image(systemName: msgText.isEmpty ? "plus" : "paperplane")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 24, height: 24)
                            .foregroundStyle(.white)
                            .blur(radius: 0)
                    }
                    .frame(width: 50, height: 50)
                    .glassEffect(
                        .clear.interactive().tint(.blue.opacity(0.8)),
                        in: .capsule
                    )
                    .position(
                        x: screenSize.width - 50,
                        y: screenSize.height - topbarsizeloki / 1.25 + 50
                    )
                }
            
            
            //.background(.red)
            
        }.ignoresSafeArea(.container, edges: .all)
            .onAppear() {
                // LOAD IN THE DATA!!!
                ContentView.ref.child("messages").observe(.childAdded, with: { (snapshot) in
                    
                    if let yar = snapshot.value as? [String:Any] {
                        messages.append(
                            MessageData(key: UUID().uuidString, dict: yar)
                        )
                        
                        // sort messages
                        for i in 0..<messages.count {
                            for j in 0..<messages.count - 1 {
                                if messages[j].timeSinceEPOCH > messages[j + 1].timeSinceEPOCH {
                                    let temp = messages[j]
                                    messages[j] = messages[j + 1]
                                    messages[j + 1] = temp
                                }
                            }
                        }
                    }
                })
                
                ContentView.ref.child("students").observe(.childChanged) { snapshot in
                    print("CHANGE!!!")
                
                    for i in 0..<messages.count {
                        if messages[i].key == snapshot.key {
                            messages.remove(at: i)
                            print("OK i remove index: \(i)")
                            break
                        }
                    }
                
                    if let yar = snapshot.value as? [String:Any] {
                        messages.append(
                            MessageData(key: UUID().uuidString, dict: yar)
                        )
                    }
                }
            }
    }
}

#Preview {
    ContentView()
}


