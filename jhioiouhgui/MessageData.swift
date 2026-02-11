//
//  Student.swift
//  firebaseNotes
//
//  Created by DANIEL ARGHAVANI BADRABAD on 1/29/26.
//

import SwiftUI
import FirebaseDatabase

struct MessageData : Identifiable {
    var id : UUID;
    var key = "";
    
    var message = "this is default text lowk"
    var geoLocation = [0.0, 0.0]
    var timeSinceEPOCH = 0.0
    
    init(message : String) {
        id = UUID()
        
        key = "TEMPORARY_\(UUID().uuidString)"
        
        self.message = message
        self.geoLocation = ContentView.locationManager.getLatLong()
        timeSinceEPOCH = Date().timeIntervalSince1970 // this app will self destruct in 2038 or 2554, devastating
    }
    
    init(key : String, dict: [String:Any]) {
        id = UUID()
        self.key = key
        
        self.message = (dict["msg"] as? String) ?? "i failed to load"
        self.geoLocation = (dict["geoLoc"] as? [Double]) ?? [0.0, 0.0]
        self.timeSinceEPOCH = dict["time"] as? Double ?? 0.0
    }
    
    func saveToFirestore() {
        print("message to save: \(message)" )
        
        ContentView.ref.child("messages").child(key).setValue(
            [
                "msg": message,
                "geoLoc": geoLocation,
                "time" : timeSinceEPOCH
            ]
        )
        
        print("saved" )
        
    }
    
    func deleteFromFirebase() {
        //ContentView.ref.child("messages").child(key).removeValue()
    }
}
