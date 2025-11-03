//
//  InsertViewController.swift
//  exAula3
//
//  Created by Usuário Convidado on 03/11/25.
//

import UIKit
import CoreData
class InsertViewController: UIViewController {
    @IBOutlet weak var txtMotorista: UITextField!
    @IBOutlet weak var txtCNH: UITextField!
    

    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    

    @IBAction func save(_ sender: Any) {
        
        self.saveData(nome: txtMotorista.text!, cnh: txtCNH.text!)
        self.navigationController?.popViewController(animated: true)
    }
    
    func saveData(nome:String, cnh:String){
        guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else {return}
        
        let managedContext = appDelegate.persistentContainer.viewContext
        let entidade = NSEntityDescription.entity(forEntityName: "Pessoa", in: managedContext)!
        let pessoa = NSManagedObject(entity: entidade, insertInto: managedContext)
        
        pessoa.setValue(nome, forKey: "nome")
        pessoa.setValue(cnh, forKey: "cnh")
        
        do {
            try managedContext.save()
        } catch let error as NSError {
            print("erro")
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
