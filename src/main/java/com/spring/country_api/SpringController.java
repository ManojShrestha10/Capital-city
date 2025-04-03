package com.spring.country_api;

import com.google.gson.Gson;
import com.google.gson.JsonArray;
import com.google.gson.JsonObject;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

@Controller
public class SpringController {
	@RequestMapping("/getCountryDetailsByCapital")
	public @ResponseBody JsonObject getCountryDetailsByCapital(String capital) throws IOException {
		// Get details from the API
		JsonObject jsonObject = getDetails(capital);
		JsonObject outputJsonObject = new JsonObject();

		// Extracting properties from the jsonObject
		capital = jsonObject.get("capital").getAsString();
		// String name = jsonObject.get("name").getAsString();
		String region = jsonObject.get("region").getAsString();
		String subRegion = jsonObject.get("subregion").getAsString();
		String area = jsonObject.get("area").getAsString();
		String population = jsonObject.get("population").getAsString();
		JsonObject languages = jsonObject.get("languages").getAsJsonObject();

		// Adding properties to the outputJsonObject
		outputJsonObject.addProperty("capital", capital);
		// outputJsonObject.addProperty("name", name);
		outputJsonObject.addProperty("region", region);
		outputJsonObject.addProperty("subRegion", subRegion);
		outputJsonObject.addProperty("area", area);
		outputJsonObject.addProperty("population", population);
		outputJsonObject.add("languages", languages);

		return outputJsonObject;
	}

	private JsonObject getDetails(String capital) throws IOException {
		StringBuilder responseData = new StringBuilder();
		JsonArray jsonArray = null;
		URL url = new URL("https://restcountries.com/v3.1/capital/" + capital);
		HttpURLConnection con = (HttpURLConnection) url.openConnection();
		con.setRequestMethod("GET");
		con.setRequestProperty("User-Agent", "Mozilla/5.0");
		int responseCode = con.getResponseCode();
		System.out.println(url);

		try (BufferedReader in = new BufferedReader(new InputStreamReader(con.getInputStream()))) {
			String line;
			while ((line = in.readLine()) != null) {
				responseData.append(line);
			}
			jsonArray = new Gson().fromJson(responseData.toString(), JsonArray.class);
			return jsonArray.get(0).getAsJsonObject();
		}
	}
}
