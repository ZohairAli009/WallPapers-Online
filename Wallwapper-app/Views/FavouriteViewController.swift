//
//  FavouriteCollectionViewController.swift
//  Wallwapper-app
//
//  Created by Zohair on 10/08/2024.
//

import UIKit

class FavouriteViewController: UICollectionViewController {
    
    var favouriteWallpapers: [ImageModel] = []
    var selectedImages = [IndexPath]()
    var isSelecting = false
    var selectBtn: UIBarButtonItem!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        NotificationCenter.default.addObserver(self, selector: #selector(FavouriteBtnObserver), name: NSNotification.Name("FavTapped"), object: nil)
        
        collectionView.allowsMultipleSelection = true
        title = "Favourites"
        
        selectBtn = UIBarButtonItem(title: "Select", style: .plain, target: self, action: #selector(selectTapped))
        
        navigationItem.rightBarButtonItem = selectBtn
        selectBtn.isHidden = true
        
    }
    
    func deleteItems(){
        
        let sortedArray = selectedImages.sorted(by: >)
        
        for index in sortedArray{
            favouriteWallpapers.remove(at: index.item)
        }
        
        collectionView.deleteItems(at: sortedArray)
        
        selectedImages.removeAll()
        
        print(favouriteWallpapers, selectedImages)
    }
    
    @objc func FavouriteBtnObserver(_ notification: Notification){
        
        let image = notification.object as? UIImage
        
        let imageModel = ImageModel(image: image!, isSelected: false)
        
        favouriteWallpapers.append(imageModel)
        selectBtn.isHidden = false 
        collectionView.reloadData()
        
        
    }
    
    deinit {
        // Remove observer when the view controller is deallocated
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name("FavTapped"), object: nil)
    }
    
    @objc func selectTapped(_ sender: UIBarButtonItem){
        isSelecting = true
        
        sender.isHidden = true
        
        let deleteBtn = UIBarButtonItem(image: UIImage(systemName: "trash"), style: .plain, target: self, action: #selector(deleteTapped))
        
        navigationItem.leftBarButtonItem = deleteBtn
    }
    
    @objc func deleteTapped(_ sender: UIBarButtonItem){
        deleteItems()
        
        sender.isHidden = true
        
        let selectBtn = UIBarButtonItem(title: "Select", style: .plain, target: self, action: #selector(selectTapped))
        
        navigationItem.rightBarButtonItem = selectBtn
        
    }
    
    // MARK: UICollectionViewFunc
    
    override func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return favouriteWallpapers.count
    }
    
    override func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "favCell", for: indexPath)
        let imageView = cell.viewWithTag(40) as? UIImageView
        
        imageView?.image = favouriteWallpapers[indexPath.item].image
        
        return cell
    }
    
    override func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        let cell = collectionView.cellForItem(at: indexPath)
        
        favouriteWallpapers[indexPath.item].isSelected.toggle()
        
        if favouriteWallpapers[indexPath.item].isSelected {
            selectedImages.append(indexPath)
            DispatchQueue.main.async {
                cell?.layer.borderWidth = 5
                cell?.layer.cornerRadius = 12
                cell?.layer.borderColor = UIColor.yellow.cgColor
                collectionView.reloadData()
            }
        }else{
            if let index = selectedImages.firstIndex(of: indexPath) {
                selectedImages.remove(at: index)
            }
            DispatchQueue.main.async {
                cell?.layer.borderWidth = 0
                cell?.layer.cornerRadius = 0
                collectionView.reloadData()
            }
        }
        
    }
    
}
