//
//  mapaViewController.swift
//  exAula3
//
//  Created by Usuário Convidado on 03/11/25.
//

import Foundation
import UIKit
import MapKit
class mapaViewController: UIViewController {

    @IBOutlet weak var mapaVW: MKMapView!
    override func viewDidLoad() {
        super.viewDidLoad()
        let annotation = MKPointAnnotation()
        annotation.coordinate = CLLocationCoordinate2D(latitude: 41.890251, longitude: 12.492373)
        
        mapaVW.addAnnotation(annotation)
        
        let region = MKCoordinateRegion(center: annotation.coordinate, latitudinalMeters: 300, longitudinalMeters: 300)
        mapaVW.setRegion(region, animated: true)
        // Do any additional setup after loading the view.
    }


}
