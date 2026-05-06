//
//  BusListViewController.swift
//  HopGo
//
//  Created by Ayşegül takır on 13.09.2025.
//

import UIKit
  
class BusListViewController: BaseViewController {
    
    private var buses: [Bus] = []
    private var fromCity: String = ""
    private var toCity: String = ""
    private var selectedDate: String = ""
    
    private let tableView = UITableView()
    private let closeButton = UIButton(type: .system)
    private let titleLabel = UILabel()
    private let routeInfoView = UIView()
    private let routeLabel = UILabel()
    private let dateLabel = UILabel()
    
    init(fromCity: String, toCity: String, date: String) {
        self.fromCity = fromCity
        self.toCity = toCity
        self.selectedDate = date
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupConstraints()
        setupStyling()
        tableView.register(BusTableViewCell.self, forCellReuseIdentifier: "BusCell")
        tableView.separatorStyle = .none
        tableView.backgroundColor = .systemGray6
        tableView.delegate = self
        tableView.dataSource = self
        loadBuses()
    }
    
    private func setupUI() {
        redTopView.addSubview(closeButton)
        redTopView.addSubview(titleLabel)
         
        contentView.addSubview(routeInfoView)
        contentView.addSubview(tableView)
         
        routeInfoView.addSubview(routeLabel)
        routeInfoView.addSubview(dateLabel)
        
        
        [closeButton, titleLabel, routeInfoView, routeLabel, dateLabel, tableView].forEach {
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
             
            routeInfoView.topAnchor.constraint(equalTo: contentView.safeAreaLayoutGuide.topAnchor, constant: 8),
            routeInfoView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            routeInfoView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            routeInfoView.heightAnchor.constraint(equalToConstant: 70),
             
            routeLabel.leadingAnchor.constraint(equalTo: routeInfoView.leadingAnchor, constant: 16),
            routeLabel.topAnchor.constraint(equalTo: routeInfoView.topAnchor, constant: 12),
            routeLabel.trailingAnchor.constraint(equalTo: routeInfoView.trailingAnchor, constant: -16),
            
            dateLabel.leadingAnchor.constraint(equalTo: routeInfoView.leadingAnchor, constant: 16),
            dateLabel.bottomAnchor.constraint(equalTo: routeInfoView.bottomAnchor, constant: -12),
            dateLabel.trailingAnchor.constraint(equalTo: routeInfoView.trailingAnchor, constant: -16),
             
            tableView.topAnchor.constraint(equalTo: routeInfoView.bottomAnchor, constant: 8),
            tableView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
        ])
    }
    
    private func setupStyling() {
        contentView.backgroundColor = .systemGray6
         
        titleLabel.text = "Otobüs Seçimi"
        titleLabel.textColor = .white
        titleLabel.font = UIFont.boldSystemFont(ofSize: 18)
        
        closeButton.setTitle("←", for: .normal)
        closeButton.setTitleColor(.white, for: .normal)
        closeButton.titleLabel?.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        closeButton.addTarget(self, action: #selector(closeButtonTapped), for: .touchUpInside)
         
        routeInfoView.backgroundColor = .white
        routeInfoView.layer.cornerRadius = 12
        routeInfoView.layer.shadowColor = UIColor.black.cgColor
        routeInfoView.layer.shadowOffset = CGSize(width: 0, height: 2)
        routeInfoView.layer.shadowRadius = 4
        routeInfoView.layer.shadowOpacity = 0.1
        
        routeLabel.text = "\(fromCity) → \(toCity)"
        routeLabel.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        routeLabel.textColor = .black
        
        dateLabel.text = selectedDate
        dateLabel.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        dateLabel.textColor = .systemGray
    }
    
    private func loadBuses() {
         
        if let bundlePath = Bundle.main.resourcePath {
            let bundleContents = try? FileManager.default.contentsOfDirectory(atPath: bundlePath)
            let jsonFiles = bundleContents?.filter { $0.contains("json") } ?? []
        }
        
        guard let path = Bundle.main.path(forResource: "buses", ofType: "json") else {
            print(" buses.json dosyası bulunamadı!")
            
            DispatchQueue.main.async {
                self.tableView.reloadData()
            }
            print("Test verileri yüklendi: \(self.buses.count) otobüs")
            return
        }
        
        print("JSON dosyası bulundu: \(path)")
        
        guard let data = NSData(contentsOfFile: path) as Data? else {
            return
        }
        
        
        do {
            if let json = try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] {
                
                if let busesArray = json["buses"] as? [[String: Any]] {
                    
                    self.buses = busesArray.compactMap { busDict in
                        guard let id = busDict["id"] as? Int,
                              let departureTime = busDict["departureTime"] as? String,
                              let arrivalTime = busDict["arrivalTime"] as? String,
                              let busName = busDict["busName"] as? String,
                              let image = busDict["image"] as? String,
                              let price = busDict["price"] as? Int,
                              let duration = busDict["duration"] as? String else {
                            return nil
                        }
                        
                        return Bus(id: id, departureTime: departureTime, arrivalTime: arrivalTime,
                                   busName: busName, image: image, price: price, duration: duration)
                    }
                    
                    DispatchQueue.main.async {
                        self.tableView.reloadData()
                    }
                    
                    print(" \(self.buses.count) otobüs yüklendi")
                } else {
                    print(" 'buses' array bulunamadı JSON'da")
                }
            } else {
                print(" JSON formatı hatalı")
            }
        } catch {
            print(" JSON parse error: \(error)")
        }
    }
    
    @objc private func closeButtonTapped() {
        dismiss(animated: true)
    }
}
extension BusListViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        print("numberOfRowsInSection: \(buses.count)")
        return buses.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        print("cellForRowAt: \(indexPath.row)")
        let cell = tableView.dequeueReusableCell(withIdentifier: "BusCell", for: indexPath) as! BusTableViewCell
        let bus = buses[indexPath.row]
        cell.configure(with: bus)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 120
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let selectedBus = buses[indexPath.row]
        print("Seçilen otobüs: \(selectedBus.busName)")
        
        let seatSelectionVC = SeatSelectionViewController(
            selectedBus: selectedBus,
            fromCity: fromCity,
            toCity: toCity,
            selectedDate: selectedDate
        )
        seatSelectionVC.modalPresentationStyle = .fullScreen
        present(seatSelectionVC, animated: true)
    }
}
