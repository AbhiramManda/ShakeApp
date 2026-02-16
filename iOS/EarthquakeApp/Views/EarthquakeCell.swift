import UIKit

class EarthquakeCell: UITableViewCell {
    
    private let magnitudeLabel = UILabel()
    private let placeLabel = UILabel()
    private let timeLabel = UILabel()
    private let containerView = UIView()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        selectionStyle = .none
        
        // Container View
        containerView.translatesAutoresizingMaskIntoConstraints = false
        containerView.backgroundColor = .systemBackground
        containerView.layer.cornerRadius = 8
        containerView.layer.shadowColor = UIColor.black.cgColor
        containerView.layer.shadowOffset = CGSize(width: 0, height: 2)
        containerView.layer.shadowRadius = 4
        containerView.layer.shadowOpacity = 0.1
        contentView.addSubview(containerView)
        
        // Magnitude Label
        magnitudeLabel.translatesAutoresizingMaskIntoConstraints = false
        magnitudeLabel.font = .boldSystemFont(ofSize: 20)
        magnitudeLabel.textColor = .white
        magnitudeLabel.textAlignment = .center
        magnitudeLabel.backgroundColor = .systemBlue
        magnitudeLabel.layer.cornerRadius = 30
        magnitudeLabel.clipsToBounds = true
        containerView.addSubview(magnitudeLabel)
        
        // Place Label
        placeLabel.translatesAutoresizingMaskIntoConstraints = false
        placeLabel.font = .boldSystemFont(ofSize: 16)
        placeLabel.textColor = .label
        placeLabel.numberOfLines = 2
        containerView.addSubview(placeLabel)
        
        // Time Label
        timeLabel.translatesAutoresizingMaskIntoConstraints = false
        timeLabel.font = .systemFont(ofSize: 14)
        timeLabel.textColor = .secondaryLabel
        containerView.addSubview(timeLabel)
        
        // Layout Constraints
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            
            magnitudeLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            magnitudeLabel.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            magnitudeLabel.widthAnchor.constraint(equalToConstant: 60),
            magnitudeLabel.heightAnchor.constraint(equalToConstant: 60),
            
            placeLabel.leadingAnchor.constraint(equalTo: magnitudeLabel.trailingAnchor, constant: 16),
            placeLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),
            placeLabel.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 12),
            
            timeLabel.leadingAnchor.constraint(equalTo: magnitudeLabel.trailingAnchor, constant: 16),
            timeLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),
            timeLabel.topAnchor.constraint(equalTo: placeLabel.bottomAnchor, constant: 4),
            timeLabel.bottomAnchor.constraint(lessThanOrEqualTo: containerView.bottomAnchor, constant: -12)
        ])
    }
    
    func configure(with earthquake: Earthquake) {
        let magnitude = earthquake.properties.magnitude
        magnitudeLabel.text = String(format: "%.1f", magnitude)
        
        placeLabel.text = earthquake.properties.place ?? "Unknown location"
        
        let date = Date(timeIntervalSince1970: TimeInterval(earthquake.properties.time / 1000))
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM dd, yyyy HH:mm"
        timeLabel.text = formatter.string(from: date)
    }
}
