//
//  LocationManager.swift
//  jhioiouhgui
//
//  Created by DANIEL ARGHAVANI BADRABAD on 2/5/26.
//


import CoreLocation
import Foundation
import Combine

// i never ended up using this

class LocationManager {
    var manager = CLLocationManager()
    
    // its only gonna be 2 long
    func getLatLong() -> [Double] {
        if (manager.authorizationStatus == .notDetermined) {
            manager.requestWhenInUseAuthorization()
        } else if (manager.authorizationStatus == .restricted) {
            // i should lowkey make a menu that restricts chat if location is restricted
            return [0.0, 0.0]
        }
        
        return [
            manager.location?.coordinate.latitude ?? 0.0,
            manager.location?.coordinate.longitude ?? 0.0
        ]
    }
}
