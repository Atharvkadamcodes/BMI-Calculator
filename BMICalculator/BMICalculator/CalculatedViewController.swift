//
//  CalculatedViewController.swift
//  BMICalculator
//
//  Created by SDC-USER on 05/09/25.
//

import UIKit

class CalculatedViewController: UIViewController {
    
    var calculatedValue: Double?
    
    @IBOutlet weak var ansLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.\
        if let bmi = calculatedValue {
                    ansLabel.text = String(format: "%.2f", bmi)
                } else {
                    ansLabel.text = "Error calculating BMI"
                }
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
