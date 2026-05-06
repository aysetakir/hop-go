//
//  CitySelectionViewContoller.swift
//  HopGo
//
//  Created by Ayşegül takır on 13.09.2025.
//

import UIKit

protocol CitySelectionDelegate: AnyObject {
    func didSelectCity(_ city: String, isFromLocation: Bool)
}

class CitySelectionViewController: BaseViewController {
     
    weak var delegate: CitySelectionDelegate?
    var isFromLocation: Bool = true
    
    private var allCities: [String] = []
    private var filteredCities: [String] = []
     
    private let searchTextField = UITextField()
    private let tableView = UITableView()
    private let closeButton = UIButton(type: .system)
    private let titleLabel = UILabel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupConstraints()
        setupStyling()
        loadCities()
        setupSearchTextField()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        searchTextField.becomeFirstResponder()
    }
    
    private func setupUI() {
        redTopView.addSubview(closeButton)
        redTopView.addSubview(titleLabel)
         
        contentView.addSubview(searchTextField)
        contentView.addSubview(tableView)
         
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "CityCell")
         
        [closeButton, titleLabel, searchTextField, tableView].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            closeButton.leadingAnchor.constraint(equalTo: redTopView.leadingAnchor, constant: 16),
            closeButton.centerYAnchor.constraint(equalTo: redTopView.safeAreaLayoutGuide.centerYAnchor),
            closeButton.widthAnchor.constraint(equalToConstant: 30),
            closeButton.heightAnchor.constraint(equalToConstant: 30),
            
            titleLabel.centerXAnchor.constraint(equalTo: redTopView.centerXAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: redTopView.safeAreaLayoutGuide.centerYAnchor),
             
            searchTextField.topAnchor.constraint(equalTo: contentView.safeAreaLayoutGuide.topAnchor, constant: 16),
            searchTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            searchTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            searchTextField.heightAnchor.constraint(equalToConstant: 50),
             
            tableView.topAnchor.constraint(equalTo: searchTextField.bottomAnchor, constant: 16),
            tableView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
        ])
    }
    
    private func setupStyling() {
        contentView.backgroundColor = .systemBackground
         
        titleLabel.text = isFromLocation ? "Nereden" : "Nereye"
        titleLabel.textColor = .white
        titleLabel.font = UIFont.boldSystemFont(ofSize: 18)
        
        closeButton.setTitle("✕", for: .normal)
        closeButton.setTitleColor(.white, for: .normal)
        closeButton.titleLabel?.font = UIFont.systemFont(ofSize: 18)
        closeButton.addTarget(self, action: #selector(closeButtonTapped), for: .touchUpInside)
         
        searchTextField.placeholder = "Şehir ara..."
        searchTextField.borderStyle = .roundedRect
        searchTextField.backgroundColor = .white
        searchTextField.layer.cornerRadius = 25
        searchTextField.layer.borderWidth = 1
        searchTextField.layer.borderColor = UIColor.systemGray4.cgColor
        searchTextField.font = UIFont.systemFont(ofSize: 16)
        searchTextField.clearButtonMode = .whileEditing
         
        let searchIcon = UIImageView(image: UIImage(systemName: "magnifyingglass"))
        searchIcon.tintColor = .systemGray
        searchIcon.contentMode = .scaleAspectFit
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 40, height: 30))
        searchIcon.frame = CGRect(x: 12, y: 7, width: 16, height: 16)
        paddingView.addSubview(searchIcon)
        searchTextField.leftView = paddingView
        searchTextField.leftViewMode = .always
         
        tableView.backgroundColor = .systemBackground
        tableView.separatorStyle = .singleLine
        tableView.separatorColor = .systemGray5
        tableView.keyboardDismissMode = .onDrag
    }
    
    private func setupSearchTextField() {
        searchTextField.addTarget(self, action: #selector(searchTextChanged), for: .editingChanged)
    }
    
    private func loadCities() {
        guard let path = Bundle.main.path(forResource: "cities", ofType: "json") else {
            return
        }
        
        guard let data = NSData(contentsOfFile: path) as Data? else {
            return
        }
        
        do {
            if let json = try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any],
               let cities = json["cities"] as? [String] {
                self.allCities = cities.sorted()
                self.filteredCities = self.allCities
                
                DispatchQueue.main.async {
                    self.tableView.reloadData()
                }
            }
        } catch {
            print("JSON parse error: \(error)")
        }
    }
    
    
    @objc private func closeButtonTapped() {
        dismiss(animated: true)
    }
    
    @objc private func searchTextChanged() {
        let searchText = searchTextField.text?.lowercased().trimmingCharacters(in: .whitespaces) ?? ""
        
        if searchText.isEmpty {
            filteredCities = allCities
        } else {
            filteredCities = allCities.filter { city in
                city.lowercased().contains(searchText)
            }
        }
        
        tableView.reloadData()
    }
}


extension CitySelectionViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return filteredCities.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "CityCell", for: indexPath)
        
        let city = filteredCities[indexPath.row]
        cell.textLabel?.text = city
        cell.textLabel?.font = UIFont.systemFont(ofSize: 16)
        cell.accessoryType = .disclosureIndicator
        cell.selectionStyle = .default
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        let selectedCity = filteredCities[indexPath.row]
        

        if let cell = tableView.cellForRow(at: indexPath) {
            UIView.animate(withDuration: 0.1, animations: {
                cell.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
            }) { _ in
                UIView.animate(withDuration: 0.1) {
                    cell.transform = .identity
                }
            }
        }
        

        delegate?.didSelectCity(selectedCity, isFromLocation: isFromLocation)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            self.dismiss(animated: true)
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 60
    }
}
