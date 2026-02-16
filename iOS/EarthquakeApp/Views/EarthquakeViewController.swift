import UIKit

class EarthquakeViewController: UIViewController {
    
    private let earthquake: Earthquake
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
    init(earthquake: Earthquake) {
        self.earthquake = earthquake
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        displayEarthquakeDetails()
    }
    
    private func setupUI() {
        title = "Earthquake Details"
        view.backgroundColor = .systemBackground
        
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor)
        ])
    }
    
    private func displayEarthquakeDetails() {
        var previousView: UIView = contentView
        var topAnchor = contentView.topAnchor
        
        // Magnitude Card
        let magnitudeCard = createCard(title: "Magnitude", value: String(format: "%.2f", earthquake.properties.magnitude))
        contentView.addSubview(magnitudeCard)
        NSLayoutConstraint.activate([
            magnitudeCard.topAnchor.constraint(equalTo: topAnchor, constant: 16),
            magnitudeCard.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            magnitudeCard.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16)
        ])
        previousView = magnitudeCard
        topAnchor = magnitudeCard.bottomAnchor
        
        // Place Card
        let placeCard = createCard(title: "Location", value: earthquake.properties.place ?? "Unknown location")
        contentView.addSubview(placeCard)
        NSLayoutConstraint.activate([
            placeCard.topAnchor.constraint(equalTo: topAnchor, constant: 16),
            placeCard.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            placeCard.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16)
        ])
        previousView = placeCard
        topAnchor = placeCard.bottomAnchor
        
        // Time Card
        let date = Date(timeIntervalSince1970: TimeInterval(earthquake.properties.time / 1000))
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM dd, yyyy 'at' HH:mm:ss"
        let timeCard = createCard(title: "Time", value: formatter.string(from: date))
        contentView.addSubview(timeCard)
        NSLayoutConstraint.activate([
            timeCard.topAnchor.constraint(equalTo: topAnchor, constant: 16),
            timeCard.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            timeCard.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16)
        ])
        previousView = timeCard
        topAnchor = timeCard.bottomAnchor
        
        // Coordinates Card
        let coordinates = String(format: "Lat: %.4f, Long: %.4f", earthquake.geometry.latitude, earthquake.geometry.longitude)
        let coordinatesCard = createCard(title: "Coordinates", value: coordinates)
        contentView.addSubview(coordinatesCard)
        NSLayoutConstraint.activate([
            coordinatesCard.topAnchor.constraint(equalTo: topAnchor, constant: 16),
            coordinatesCard.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            coordinatesCard.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16)
        ])
        previousView = coordinatesCard
        topAnchor = coordinatesCard.bottomAnchor
        
        // Depth Card
        let depthCard = createCard(title: "Depth", value: String(format: "%.2f km", earthquake.geometry.depth))
        contentView.addSubview(depthCard)
        NSLayoutConstraint.activate([
            depthCard.topAnchor.constraint(equalTo: topAnchor, constant: 16),
            depthCard.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            depthCard.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16)
        ])
        previousView = depthCard
        topAnchor = depthCard.bottomAnchor
        
        // URL Card
        if let url = earthquake.properties.url {
            let urlCard = createCard(title: "More Information", value: url)
            contentView.addSubview(urlCard)
            NSLayoutConstraint.activate([
                urlCard.topAnchor.constraint(equalTo: topAnchor, constant: 16),
                urlCard.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
                urlCard.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
                urlCard.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -16)
            ])
        } else {
            NSLayoutConstraint.activate([
                previousView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -16)
            ])
        }
    }
    
    private func createCard(title: String, value: String) -> UIView {
        let cardView = UIView()
        cardView.translatesAutoresizingMaskIntoConstraints = false
        cardView.backgroundColor = .systemBackground
        cardView.layer.cornerRadius = 8
        cardView.layer.shadowColor = UIColor.black.cgColor
        cardView.layer.shadowOffset = CGSize(width: 0, height: 2)
        cardView.layer.shadowRadius = 4
        cardView.layer.shadowOpacity = 0.1
        
        let titleLabel = UILabel()
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.text = title
        titleLabel.font = .systemFont(ofSize: 14)
        titleLabel.textColor = .secondaryLabel
        
        let valueLabel = UILabel()
        valueLabel.translatesAutoresizingMaskIntoConstraints = false
        valueLabel.text = value
        valueLabel.font = .systemFont(ofSize: 18)
        valueLabel.textColor = .label
        valueLabel.numberOfLines = 0
        
        if title == "Magnitude" {
            valueLabel.font = .boldSystemFont(ofSize: 32)
            valueLabel.textColor = .systemBlue
        }
        
        cardView.addSubview(titleLabel)
        cardView.addSubview(valueLabel)
        
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 16),
            titleLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),
            
            valueLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            valueLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 16),
            valueLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),
            valueLabel.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -16)
        ])
        
        return cardView
    }
}
