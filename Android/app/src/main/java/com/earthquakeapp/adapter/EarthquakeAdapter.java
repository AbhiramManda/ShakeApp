package com.earthquakeapp.adapter;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.annotation.NonNull;
import androidx.recyclerview.widget.RecyclerView;
import com.earthquakeapp.R;
import com.earthquakeapp.model.Earthquake;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Locale;

public class EarthquakeAdapter extends RecyclerView.Adapter<EarthquakeAdapter.ViewHolder> {
    private List<Earthquake> earthquakes;
    private OnItemClickListener listener;
    
    public interface OnItemClickListener {
        void onItemClick(Earthquake earthquake);
    }
    
    public EarthquakeAdapter(List<Earthquake> earthquakes, OnItemClickListener listener) {
        this.earthquakes = earthquakes;
        this.listener = listener;
    }
    
    @NonNull
    @Override
    public ViewHolder onCreateViewHolder(@NonNull ViewGroup parent, int viewType) {
        View view = LayoutInflater.from(parent.getContext())
                .inflate(R.layout.item_earthquake, parent, false);
        return new ViewHolder(view);
    }
    
    @Override
    public void onBindViewHolder(@NonNull ViewHolder holder, int position) {
        Earthquake earthquake = earthquakes.get(position);
        holder.bind(earthquake, listener);
    }
    
    @Override
    public int getItemCount() {
        return earthquakes != null ? earthquakes.size() : 0;
    }
    
    public void updateEarthquakes(List<Earthquake> newEarthquakes) {
        this.earthquakes = newEarthquakes;
        notifyDataSetChanged();
    }
    
    static class ViewHolder extends RecyclerView.ViewHolder {
        private TextView magnitudeText;
        private TextView placeText;
        private TextView timeText;
        
        ViewHolder(@NonNull View itemView) {
            super(itemView);
            magnitudeText = itemView.findViewById(R.id.magnitude_text);
            placeText = itemView.findViewById(R.id.place_text);
            timeText = itemView.findViewById(R.id.time_text);
        }
        
        void bind(final Earthquake earthquake, final OnItemClickListener listener) {
            if (earthquake.getProperties() != null) {
                Double magnitude = earthquake.getProperties().getMagnitude();
                magnitudeText.setText(magnitude != null ? String.format(Locale.getDefault(), "%.1f", magnitude) : "N/A");
                
                placeText.setText(earthquake.getProperties().getPlace() != null ? 
                        earthquake.getProperties().getPlace() : "Unknown location");
                
                if (earthquake.getProperties().getTime() != null) {
                    SimpleDateFormat sdf = new SimpleDateFormat("MMM dd, yyyy HH:mm", Locale.getDefault());
                    String dateString = sdf.format(new Date(earthquake.getProperties().getTime()));
                    timeText.setText(dateString);
                } else {
                    timeText.setText("Unknown time");
                }
            }
            
            itemView.setOnClickListener(v -> {
                if (listener != null) {
                    listener.onItemClick(earthquake);
                }
            });
        }
    }
}
