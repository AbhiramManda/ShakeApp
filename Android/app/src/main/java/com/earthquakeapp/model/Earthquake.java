package com.earthquakeapp.model;

import com.google.gson.annotations.SerializedName;
import java.io.Serializable;

public class Earthquake implements Serializable {
    private static final long serialVersionUID = 1L;
    @SerializedName("id")
    private String id;
    
    @SerializedName("properties")
    private Properties properties;
    
    @SerializedName("geometry")
    private Geometry geometry;
    
    public String getId() {
        return id;
    }
    
    public void setId(String id) {
        this.id = id;
    }
    
    public Properties getProperties() {
        return properties;
    }
    
    public void setProperties(Properties properties) {
        this.properties = properties;
    }
    
    public Geometry getGeometry() {
        return geometry;
    }
    
    public void setGeometry(Geometry geometry) {
        this.geometry = geometry;
    }
    
    public static class Properties implements Serializable {
        private static final long serialVersionUID = 1L;
        @SerializedName("mag")
        private Double magnitude;
        
        @SerializedName("place")
        private String place;
        
        @SerializedName("time")
        private Long time;
        
        @SerializedName("updated")
        private Long updated;
        
        @SerializedName("url")
        private String url;
        
        @SerializedName("detail")
        private String detail;
        
        @SerializedName("title")
        private String title;
        
        public Double getMagnitude() {
            return magnitude;
        }
        
        public void setMagnitude(Double magnitude) {
            this.magnitude = magnitude;
        }
        
        public String getPlace() {
            return place;
        }
        
        public void setPlace(String place) {
            this.place = place;
        }
        
        public Long getTime() {
            return time;
        }
        
        public void setTime(Long time) {
            this.time = time;
        }
        
        public Long getUpdated() {
            return updated;
        }
        
        public void setUpdated(Long updated) {
            this.updated = updated;
        }
        
        public String getUrl() {
            return url;
        }
        
        public void setUrl(String url) {
            this.url = url;
        }
        
        public String getDetail() {
            return detail;
        }
        
        public void setDetail(String detail) {
            this.detail = detail;
        }
        
        public String getTitle() {
            return title;
        }
        
        public void setTitle(String title) {
            this.title = title;
        }
    }
    
    public static class Geometry implements Serializable {
        private static final long serialVersionUID = 1L;
        @SerializedName("type")
        private String type;
        
        @SerializedName("coordinates")
        private double[] coordinates;
        
        public String getType() {
            return type;
        }
        
        public void setType(String type) {
            this.type = type;
        }
        
        public double[] getCoordinates() {
            return coordinates;
        }
        
        public void setCoordinates(double[] coordinates) {
            this.coordinates = coordinates;
        }
        
        public double getLongitude() {
            return coordinates != null && coordinates.length > 0 ? coordinates[0] : 0.0;
        }
        
        public double getLatitude() {
            return coordinates != null && coordinates.length > 1 ? coordinates[1] : 0.0;
        }
        
        public double getDepth() {
            return coordinates != null && coordinates.length > 2 ? coordinates[2] : 0.0;
        }
    }
}
