package com.earthquakeapp.model;

import com.google.gson.annotations.SerializedName;
import java.util.List;

public class EarthquakeResponse {
    @SerializedName("type")
    private String type;
    
    @SerializedName("metadata")
    private Metadata metadata;
    
    @SerializedName("features")
    private List<Earthquake> features;
    
    public String getType() {
        return type;
    }
    
    public void setType(String type) {
        this.type = type;
    }
    
    public Metadata getMetadata() {
        return metadata;
    }
    
    public void setMetadata(Metadata metadata) {
        this.metadata = metadata;
    }
    
    public List<Earthquake> getFeatures() {
        return features;
    }
    
    public void setFeatures(List<Earthquake> features) {
        this.features = features;
    }
    
    public static class Metadata {
        @SerializedName("generated")
        private Long generated;
        
        @SerializedName("url")
        private String url;
        
        @SerializedName("title")
        private String title;
        
        @SerializedName("status")
        private Integer status;
        
        @SerializedName("api")
        private String api;
        
        @SerializedName("count")
        private Integer count;
        
        public Long getGenerated() {
            return generated;
        }
        
        public void setGenerated(Long generated) {
            this.generated = generated;
        }
        
        public String getUrl() {
            return url;
        }
        
        public void setUrl(String url) {
            this.url = url;
        }
        
        public String getTitle() {
            return title;
        }
        
        public void setTitle(String title) {
            this.title = title;
        }
        
        public Integer getStatus() {
            return status;
        }
        
        public void setStatus(Integer status) {
            this.status = status;
        }
        
        public String getApi() {
            return api;
        }
        
        public void setApi(String api) {
            this.api = api;
        }
        
        public Integer getCount() {
            return count;
        }
        
        public void setCount(Integer count) {
            this.count = count;
        }
    }
}
