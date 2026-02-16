package com.earthquakeapp;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.ProgressBar;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.widget.Toolbar;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.earthquakeapp.adapter.EarthquakeAdapter;
import com.earthquakeapp.model.Earthquake;
import com.earthquakeapp.network.ApiClient;
import com.earthquakeapp.network.EarthquakeService;
import com.earthquakeapp.utils.Constants;
import retrofit2.Call;
import retrofit2.Callback;
import retrofit2.Response;
import java.util.List;

public class MainActivity extends AppCompatActivity {
    private RecyclerView recyclerView;
    private ProgressBar progressBar;
    private EarthquakeAdapter adapter;
    private EarthquakeService earthquakeService;
    
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);
        
        Toolbar toolbar = findViewById(R.id.toolbar);
        setSupportActionBar(toolbar);
        if (getSupportActionBar() != null) {
            getSupportActionBar().setTitle("Earthquakes");
        }
        
        recyclerView = findViewById(R.id.recycler_view);
        progressBar = findViewById(R.id.progress_bar);
        
        recyclerView.setLayoutManager(new LinearLayoutManager(this));
        
        earthquakeService = ApiClient.getEarthquakeService();
        
        loadEarthquakes();
    }
    
    private void loadEarthquakes() {
        progressBar.setVisibility(View.VISIBLE);
        recyclerView.setVisibility(View.GONE);
        
        Call<com.earthquakeapp.model.EarthquakeResponse> call = earthquakeService.getEarthquakes(
                Constants.QUERY_FORMAT,
                Constants.QUERY_LIMIT,
                Constants.QUERY_ORDERBY
        );
        
        call.enqueue(new Callback<com.earthquakeapp.model.EarthquakeResponse>() {
            @Override
            public void onResponse(Call<com.earthquakeapp.model.EarthquakeResponse> call, 
                                 Response<com.earthquakeapp.model.EarthquakeResponse> response) {
                progressBar.setVisibility(View.GONE);
                recyclerView.setVisibility(View.VISIBLE);
                
                if (response.isSuccessful() && response.body() != null) {
                    List<Earthquake> earthquakes = response.body().getFeatures();
                    if (earthquakes != null && !earthquakes.isEmpty()) {
                        adapter = new EarthquakeAdapter(earthquakes, earthquake -> {
                            Intent intent = new Intent(MainActivity.this, EarthquakeActivity.class);
                            intent.putExtra(Constants.EARTHQUAKE_EXTRA, earthquake);
                            startActivity(intent);
                        });
                        recyclerView.setAdapter(adapter);
                    } else {
                        showError("No earthquakes found");
                    }
                } else {
                    showError("Failed to load earthquakes");
                }
            }
            
            @Override
            public void onFailure(Call<com.earthquakeapp.model.EarthquakeResponse> call, Throwable t) {
                progressBar.setVisibility(View.GONE);
                recyclerView.setVisibility(View.VISIBLE);
                showError("Network error: " + t.getMessage());
            }
        });
    }
    
    private void showError(String message) {
        Toast.makeText(this, message, Toast.LENGTH_LONG).show();
    }
}
