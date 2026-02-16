package com.earthquakeapp.network;

import com.earthquakeapp.model.EarthquakeResponse;
import retrofit2.Call;
import retrofit2.http.GET;
import retrofit2.http.Query;

public interface EarthquakeService {
    @GET("query")
    Call<EarthquakeResponse> getEarthquakes(
            @Query("format") String format,
            @Query("limit") String limit,
            @Query("orderby") String orderby
    );
}
