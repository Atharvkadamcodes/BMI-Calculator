//
//  ViewController.swift
//  BMICalculator
//
//  Created by SDC-USER on 05/09/25.
//

import UIKit

class HomeViewController: UIViewController {
    
    var bmi: Double?
    
    @IBOutlet weak var heightLabel: UITextField!
    
    @IBOutlet weak var weightLabel: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    @IBAction func bmiButton(_ sender: Any) {
        if let height = Double(heightLabel.text ?? ""),
           let weight = Double(weightLabel.text ?? "") {
        bmi = weight / (height * height)
        }
        
        performSegue(withIdentifier: "bmi", sender: nil)
    }
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if let destination = segue.destination as? CalculatedViewController {
            destination.calculatedValue = bmi
        }
    }
}

