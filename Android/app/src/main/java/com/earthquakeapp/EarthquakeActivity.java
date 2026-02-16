package com.earthquakeapp;

import android.os.Bundle;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.widget.Toolbar;
import com.earthquakeapp.model.Earthquake;
import com.earthquakeapp.utils.Constants;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

public class EarthquakeActivity extends AppCompatActivity {
    private TextView magnitudeText;
    private TextView placeText;
    private TextView timeText;
    private TextView coordinatesText;
    private TextView depthText;
    private TextView urlText;
    
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_earthquake);
        
        if (getSupportActionBar() != null) {
            getSupportActionBar().setDisplayHomeAsUpEnabled(true);
            getSupportActionBar().setTitle("Earthquake Details");
        }
        
        magnitudeText = findViewById(R.id.magnitude_detail);
        placeText = findViewById(R.id.place_detail);
        timeText = findViewById(R.id.time_detail);
        coordinatesText = findViewById(R.id.coordinates_detail);
        depthText = findViewById(R.id.depth_detail);
        urlText = findViewById(R.id.url_detail);
        
        Earthquake earthquake = (Earthquake) getIntent().getSerializableExtra(Constants.EARTHQUAKE_EXTRA);
        
        if (earthquake != null) {
            displayEarthquakeDetails(earthquake);
        }
    }
    
    @Override
    public boolean onSupportNavigateUp() {
        onBackPressed();
        return true;
    }
    
    private void displayEarthquakeDetails(Earthquake earthquake) {
        if (earthquake.getProperties() != null) {
            Double magnitude = earthquake.getProperties().getMagnitude();
            magnitudeText.setText(magnitude != null ? 
                    String.format(Locale.getDefault(), "%.2f", magnitude) : "N/A");
            
            placeText.setText(earthquake.getProperties().getPlace() != null ? 
                    earthquake.getProperties().getPlace() : "Unknown location");
            
            if (earthquake.getProperties().getTime() != null) {
                SimpleDateFormat sdf = new SimpleDateFormat("MMMM dd, yyyy 'at' HH:mm:ss", Locale.getDefault());
                String dateString = sdf.format(new Date(earthquake.getProperties().getTime()));
                timeText.setText(dateString);
            } else {
                timeText.setText("Unknown time");
            }
            
            if (earthquake.getProperties().getUrl() != null) {
                urlText.setText(earthquake.getProperties().getUrl());
            } else {
                urlText.setText("N/A");
            }
        }
        
        if (earthquake.getGeometry() != null) {
            double latitude = earthquake.getGeometry().getLatitude();
            double longitude = earthquake.getGeometry().getLongitude();
            double depth = earthquake.getGeometry().getDepth();
            
            coordinatesText.setText(String.format(Locale.getDefault(), 
                    "Lat: %.4f, Long: %.4f", latitude, longitude));
            depthText.setText(String.format(Locale.getDefault(), "%.2f km", depth));
        }
    }
}
