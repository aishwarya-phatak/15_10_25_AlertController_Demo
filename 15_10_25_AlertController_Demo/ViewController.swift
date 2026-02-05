//
//  ViewController.swift
//  15_10_25_AlertController_Demo
//
//  Created by Vishal Jagtap on 05/02/26.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var alertStyle1: UIButton!
    @IBOutlet weak var alertStyle2: UIButton!
    @IBOutlet weak var actionSheetStyle: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    
    @IBAction func btnAlertStyle1Clicked(_ sender: Any) {
        
        let alertController = UIAlertController(title: "Simple Alert",
                                                message: "Do you really want to Submit the exam?",
                                                preferredStyle: .alert)
        
        let okAction = UIAlertAction(title: "OK",
                                     style: .default) { action in
            print("Ok is the action selected")
        }
        
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel) { action in
            print("Cancel is the action selected")
        }
        
        alertController.addAction(okAction)
        alertController.addAction(cancelAction)
        self.present(alertController, animated: true)
    }
    
    
    @IBAction func btnAlertStyle2Clicked(_ sender: Any) {
        let uiAlertController = UIAlertController(title: "Alert Style 2",
                                                  message: "Please add your information",
                                                  preferredStyle: .alert)
        
        
        uiAlertController.addTextField { textField in
            textField.placeholder = "Enter the email"
            textField.borderStyle = .bezel
            textField.backgroundColor = .lightGray
            textField.textColor = .brown
        }
        
        uiAlertController.addTextField { txtField1 in
            txtField1.placeholder = "Enter the username"
            txtField1.borderStyle = .line
            txtField1.backgroundColor = .lightGray
            txtField1.textColor = .brown
        }
        
        let okAction = UIAlertAction(title: "OK", style: .default) { action in
            print("OK")
           
            print(uiAlertController.textFields?.count)
            
            guard let textFields1 = uiAlertController.textFields else { return }
            
            let extractedUserName = textFields1[1].text
            let extractedEmail = textFields1[0].text
            
            print(extractedEmail!)
            print(extractedUserName!)
        }
        
        uiAlertController.addAction(okAction)
        self.present(uiAlertController, animated: true)
    }
    
    
    @IBAction func btnActionSheetAlertClicked(_ sender: Any) {
        let uiAlertController = UIAlertController(title: "Action Sheet Style",
                                                  message: "Do you really want to transfer the money?",
                                                  preferredStyle: .actionSheet)
        let okAction = UIAlertAction(title: "OK", style: .default) { action in
            print("OK Action Selected")
        }
        
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel) { action in
            print("Cancel Action Selected")
        }
        
        let desctructiveAction = UIAlertAction(title: "Delete", style: .destructive) { action in
            print("Destrcutive Action Selected")
        }
        
        let submitAction = UIAlertAction(title: "Submit", style: .default) { action in
            print("Submit Action Selected")
        }
        
        uiAlertController.addAction(okAction)
        uiAlertController.addAction(cancelAction)
        uiAlertController.addAction(desctructiveAction)
        uiAlertController.addAction(submitAction)
        
        self.present(uiAlertController, animated: true)
       
    }
}
