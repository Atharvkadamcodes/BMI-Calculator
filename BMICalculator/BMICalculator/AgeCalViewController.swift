//
//  AgeCalViewController.swift
//  BMICalculator
//
//  Created by SDC-USER on 05/09/25.
//

import UIKit

class AgeCalViewController: UIViewController {
    
    var cal: Int?
    
    @IBOutlet weak var agePrintLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if let age = cal {
            agePrintLabel.text = "\(age)"
        } else {
            agePrintLabel.text = "Age not available"
        }
        
        // Do any additional setup after loading the view.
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
