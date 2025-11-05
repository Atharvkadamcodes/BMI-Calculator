//
//  AgeViewController.swift
//  BMICalculator
//
//  Created by SDC-USER on 05/09/25.
//

import UIKit

class AgeViewController: UIViewController {
    
    var age: Int?
    
    @IBOutlet weak var textField: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    @IBAction func ageButton(_ sender: Any) {
        let currYear = 2025
        let birthYear = Int(textField.text!) ?? 0
        age = currYear - birthYear
        performSegue(withIdentifier: "bmi", sender: nil)
    }
    
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if let destination = segue.destination as? AgeCalViewController {
            destination.cal = age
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
