//
//  DetailViewController.swift
//  Wallwapper-app
//
//  Created by Zohair on 04/08/2024.
//

import UIKit

class DetailViewController: UIViewController {

    // MARK: - IBOutlets
    @IBOutlet var downloadBtn: UIButton!
    @IBOutlet var shareBtn: UIButton!
    @IBOutlet var favuoriteBtn: UIButton!
    @IBOutlet var imageView: UIImageView!
    
    var recivedImage: UIImage!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        buttonSetUp()

        imageView.image = recivedImage
        imageView.contentMode = .scaleToFill
        
    }
    
    func buttonSetUp(){
        shareBtn.backgroundColor = .gray
        shareBtn.layer.cornerRadius = 25
        shareBtn.tintColor = .white
        shareBtn.setImage(UIImage(systemName: "arrowshape.turn.up.forward", withConfiguration: UIImage.SymbolConfiguration.init(weight: .bold)), for: .normal)
        
        favuoriteBtn.backgroundColor = .gray
        favuoriteBtn.layer.cornerRadius = 25
        favuoriteBtn.tintColor = .white
        favuoriteBtn.setImage(UIImage(systemName: "star", withConfiguration: UIImage.SymbolConfiguration.init(weight: .bold)), for: .normal)
        
        downloadBtn.backgroundColor = .gray
        downloadBtn.layer.cornerRadius = 30
        downloadBtn.tintColor = .white
        downloadBtn.setImage(UIImage(systemName: "square.and.arrow.down", withConfiguration: UIImage.SymbolConfiguration.init(weight: .bold)), for: .normal)
    }
    
    @objc func image(_ image: UIImage, didFinishSavingWithError error: Error?, contextInfo: UnsafeRawPointer) {
        if let error = error {
            print("Error saving image: \(error.localizedDescription)")
            
        } else {
            let ac = UIAlertController(title: "Saved!", message: "Image saved to your photo album.", preferredStyle: .alert)
            ac.addAction(UIAlertAction(title: "ok", style: .default))
            present(ac, animated: true)
            
        }
    }
    
    func saveImage(){
        
        guard let Image = imageView.image else { return }
        UIImageWriteToSavedPhotosAlbum(Image, self, #selector(image(_:didFinishSavingWithError:contextInfo:)), nil)
    }
    
    // MARK: - Button action
    
    @IBAction func addToFavTapped(_ sender: UIButton) {
        
        let favImage = imageView.image
        NotificationCenter.default.post(name: NSNotification.Name("FavTapped"), object: favImage)
    }
    
    
    @IBAction func downlooadTapped(_ sender: UIButton) {
        saveImage()
    }
    
    
    @IBAction func shareTapped(_ sender: Any) {
        
        let ac = UIActivityViewController(activityItems: [recivedImage!], applicationActivities: nil)
        present(ac, animated: true)
    }
}
