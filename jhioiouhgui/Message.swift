//
//  ContentView.swift
//  jhioiouhgui
//
//  Created by DANIEL ARGHAVANI BADRABAD on 2/4/26.
//

import SwiftUI

struct Message: View {
    let messageData: MessageData
    @State private var fontSize: CGFloat = 20
    
    @Binding var showEdit : Bool
    @Binding var msgData : MessageData
    @Binding var editMessage : String
    
    //msgData

    var body: some View {
        VStack(spacing: 0) {
            // top seperator
            Rectangle()
                .frame(height: 2)
                .foregroundStyle(ContentView.color.mix(with: .gray, by: 0.5))
                .opacity(0.4)

            // :(
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text("Username")//(messageData.username)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.green.mix(with: .black, by: 0.8))

                    Spacer()

                    //Text("\(messageData.timestamp) - \(messageData.distance)")
                    
                    // make this work
                    VStack {
                        /*Text("3000 years ago")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .bold()*/
                        
                        
                        
                        /*Text("10 seconds left")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .foregroundStyle(.red)
                            .bold()*/
                        
                        Button() {
                            
                            msgData = messageData
                            editMessage = messageData.message
                            showEdit = true
                            
                        } label: {
                            Image(systemName: "pencil.line")
                        }
                    }
                }
                
                Text(messageData.message)
                    .font(.custom("GillSans", size: fontSize).weight(.semibold))
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                    .offset(x: 15)
            }
            .padding(.horizontal, 15)
            .padding(.vertical, 10)
            .background(
                ContentView.color.mix(with: .white, by: 0.9)
            )

            // bottom seperator
            Rectangle()
                .frame(height: 2)
                .foregroundStyle(ContentView.color.mix(with: .gray, by: 0.5))
                .opacity(0.4)
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    ContentView()
}
