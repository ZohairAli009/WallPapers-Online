//
//  ViewController.swift
//  Wallwapper-app
//
//  Created by Zohair on 02/08/2024.
//

import UIKit

class HomeViewController: UIViewController, UICollectionViewDelegate, UICollectionViewDataSource, UISearchBarDelegate {
    
    @IBOutlet var displayLabel: UILabel!
    @IBOutlet var searchBar: UISearchBar!
    @IBOutlet var collectionView: UICollectionView!
    
    private var loadingIndicator = UIActivityIndicatorView(style: .large)
    var imageData: ImageData?
    var searchedImages = [UIImage]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        searchBar.delegate = self
        searchBar.searchTextField.backgroundColor = .lightGray
        
        let btn2 = UIButton(frame: CGRect(origin: CGPoint(), size: CGSize(width: 60, height: 35)))
        btn2.setTitle("Wallpaper", for: .normal)
        btn2.setTitleColor(.black, for: .normal)
        btn2.titleLabel?.font = .boldSystemFont(ofSize: 30)
        
        let wallBtn = UIBarButtonItem(customView: btn2)
        
        navigationItem.leftBarButtonItem = wallBtn
        
        loadingIndicator.center = view.center
        loadingIndicator.hidesWhenStopped = true
        view.addSubview(loadingIndicator)
        
        displayLabel.text = "Search any wallpaper \nto set."
        displayLabel.textColor = .lightGray
        
    }
    
    func sendRequest(with search: String){
        
        let stringUrl = "https://pixabay.com/api/?key=45243065-6e0eaa95d602db099bdb46eb9&q=\(search)+wallpaper&image_type=photo"
        
        if let Url = URL(string: stringUrl){
            showLoadingIndicator()
            fetchData(from: Url)
        }
    }
    
    func fetchData(from url: URL){
        
        URLSession.shared.dataTask(with: url) { Data, Responce, Error in
            
            guard let data = Data else {
                print("data is not available!")
                return
            }
            
            if let error = Error {
                print("Network error: \(error.localizedDescription)")
                return
            }
            
            do {
                let jsonData = try JSONDecoder().decode(ImageData.self, from: data)
                
                let dispatchGroup = DispatchGroup()
                
                for hit in jsonData.hits{
                    dispatchGroup.enter()
                    self.getImage(url: hit.userImageURL)
                    dispatchGroup.leave()
                }
                
                dispatchGroup.notify(queue: .main) {
                    self.collectionView.reloadData()
                }
                
            }catch{
                print("Error occured: \(error.localizedDescription)")
            }
            
        }.resume()
    }
    
    func getImage(url: String){
        
        guard let Url = URL(string: url) else { return }
        
        let imgData = try? Data(contentsOf: Url)
        let image = UIImage(data: imgData!)
        
        searchedImages.insert(image!, at: 0)
        
    }
    
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return searchedImages.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "HomeCollViewCell", for: indexPath)
        
        let imageView = cell.viewWithTag(1) as? UIImageView
        
        DispatchQueue.main.async {
            self.hideLoadingIndicator()
            imageView?.image = self.searchedImages[indexPath.item]
        }
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        let cell = collectionView.cellForItem(at: indexPath)
        let previewImage = cell?.viewWithTag(1) as? UIImageView
        
        let vc = storyboard?.instantiateViewController(withIdentifier: "previewScreen") as? DetailViewController
        
        vc?.recivedImage = previewImage?.image
        navigationController?.pushViewController(vc!, animated: true)
        
    }
    
    private func showLoadingIndicator() {
        DispatchQueue.main.async {
            self.loadingIndicator.startAnimating()
        }
    }
    
    private func hideLoadingIndicator() {
        DispatchQueue.main.async {
            self.loadingIndicator.stopAnimating()
        }
    }
    
    func searchBarTextDidEndEditing(_ searchBar: UISearchBar) {
        
        searchedImages.removeAll()
        collectionView.reloadData()
        
        let userSearchedText = searchBar.searchTextField.text
        
        sendRequest(with: userSearchedText!)
        searchBar.searchTextField.text = ""
    }
    
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
        displayLabel.isHidden = true
    }
    
}
